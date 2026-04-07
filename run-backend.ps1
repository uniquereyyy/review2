$ErrorActionPreference = 'Stop'
$backend = Split-Path -Parent $MyInvocation.MyCommand.Path
Get-Content (Join-Path $backend '.env.example') | ForEach-Object {
  if ($_ -match '^(?!\s*#)([^=]+)=(.*)$') {
    [Environment]::SetEnvironmentVariable($matches[1], $matches[2], 'Process')
  }
}
Set-Location $backend
mvn spring-boot:run
