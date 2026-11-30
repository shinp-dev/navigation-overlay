param([string]$Tiles='E135_N35',[string]$Serial='')
$ErrorActionPreference='Stop'
Set-Location $PSScriptRoot
& .\gradlew.bat ':app:assembleDebug' "-PbrouterTiles=$Tiles"
if ($LASTEXITCODE -ne 0) { throw 'Build failed' }
$adbArgs=@()
if ($Serial) { $adbArgs += @('-s',$Serial) }
& adb @adbArgs install -r '.\app\build\outputs\apk\debug\app-debug.apk'
if ($LASTEXITCODE -ne 0) { throw 'Install failed' }
