From: "corngood-bot" <corngood-bot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnetCorePackages.sdk_9_0-bin: 9.0.307 -> 9.0.308
Date: Thu, 11 Dec 2025 16:07:21 +0000
Message-ID: <463584.c3642646674@nixpkgs.nixlore.dev>
In-Reply-To: <463584@nixpkgs.nixlore.dev>
References: <463584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463584#issuecomment-3642646674
X-GitHub-Login: corngood-bot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 463584`
Commit: [`2c7cec8adbf4c2b153239ac888e6884054531a1f`](https://github.com/NixOS/nixpkgs/commit/2c7cec8adbf4c2b153239ac888e6884054531a1f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2c7cec8adbf4c2b153239ac888e6884054531a1f..pull/463584/head))
Merge: [`e0da8d6c40d34ce94b724338aa69650df7878955`](https://github.com/NixOS/nixpkgs/commit/e0da8d6c40d34ce94b724338aa69650df7878955)

Logs: https://github.com/corngood/nixpkgs-review-gha/actions/runs/20135175750

---
### `x86_64-linux`

  :white_check_mark: 41 packages built:

- ArchiSteamFarm
- assetripper
- autoPatchcilHook (dotnetCorePackages.autoPatchcilHook)
- binary-object-scanner
- csharp-ls
- depotdownloader
- discordchatexporter-desktop
- dotnet-repl
- dotnet-sdk_9 (dotnetCorePackages.sdk_9_0, dotnetCorePackages.sdk_9_0_3xx)
- dotnetCorePackages.sdk_9_0-bin (dotnetCorePackages.sdk_9_0_3xx-bin)
- eddie
- empire-compiler
- ersatztv
- everest
- garnet
- grayjay
- jellyfin
- kavita
- libation
- lumafly
- msbuild
- n-m3u8dl-re
- naps2
- networkminer
- nexusmods-app
- nexusmods-app-unfree
- pablodraw
- patchcil
- ps3-disc-dumper
- recyclarr
- roslyn
- ryubing
- rzls
- sourcegit
- space-station-14-launcher
- spotlight-downloader
- technitium-dns-server
- technitium-dns-server-library
- tkmm
- undercut-f1
- windmill

---
### `aarch64-linux`

  :white_check_mark: 36 packages built:

- ArchiSteamFarm
- assetripper
- autoPatchcilHook (dotnetCorePackages.autoPatchcilHook)
- binary-object-scanner
- csharp-ls
- depotdownloader
- dotnet-repl
- dotnet-sdk_9 (dotnetCorePackages.sdk_9_0, dotnetCorePackages.sdk_9_0_3xx)
- dotnetCorePackages.sdk_9_0-bin (dotnetCorePackages.sdk_9_0_3xx-bin)
- eddie
- empire-compiler
- ersatztv
- garnet
- jellyfin
- kavita
- libation
- lumafly
- msbuild
- n-m3u8dl-re
- naps2
- networkminer
- nexusmods-app
- nexusmods-app-unfree
- pablodraw
- patchcil
- recyclarr
- roslyn
- ryubing
- rzls
- sourcegit
- spotlight-downloader
- technitium-dns-server
- technitium-dns-server-library
- tkmm
- undercut-f1
- windmill

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- libation

  :white_check_mark: 21 packages built:

- ArchiSteamFarm
- assetripper
- autoPatchcilHook (dotnetCorePackages.autoPatchcilHook)
- binary-object-scanner
- csharp-ls
- depotdownloader
- dotnet-repl
- dotnet-sdk_9 (dotnetCorePackages.sdk_9_0, dotnetCorePackages.sdk_9_0_3xx)
- dotnetCorePackages.sdk_9_0-bin (dotnetCorePackages.sdk_9_0_3xx-bin)
- ersatztv
- garnet
- jellyfin
- msbuild
- n-m3u8dl-re
- patchcil
- recyclarr
- roslyn
- rzls
- sourcegit
- spotlight-downloader
- tkmm

---

Error logs: `x86_64-darwin`

libation
<pre>
/nix/build/nix-8574-1101526100/nuget.AK84Ze/fallback/microsoft.build.tasks.git/8.0.0/build/Microsoft.Build.Tasks.Git.targets(25,5): warning : Unable to locate repository with working directory that contains directory &#x27;/nix/build/nix-8574-1101526100/source/Source/AaxDecrypter&#x27;. [/nix/build/nix-8574-1101526100/source/Source/AaxDecrypter/AaxDecrypter.csproj]
/nix/build/nix-8574-1101526100/nuget.AK84Ze/fallback/microsoft.sourcelink.common/8.0.0/build/Microsoft.SourceLink.Common.targets(53,5): warning : Source control information is not available - the generated source link is empty. [/nix/build/nix-8574-1101526100/source/Source/AaxDecrypter/AaxDecrypter.csproj]
/nix/build/nix-8574-1101526100/nuget.AK84Ze/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018: The &quot;AvaloniaStatsTask&quot; task failed unexpectedly. [/nix/build/nix-8574-1101526100/source/Source/LibationAvalonia/LibationAvalonia.csproj]
/nix/build/nix-8574-1101526100/nuget.AK84Ze/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018: System.UnauthorizedAccessException: Access to the path &#x27;/var/empty/Library&#x27; is denied. [/nix/build/nix-8574-1101526100/source/Source/LibationAvalonia/LibationAvalonia.csproj]
/nix/build/nix-8574-1101526100/nuget.AK84Ze/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:  ---&gt; System.IO.IOException: Permission denied [/nix/build/nix-8574-1101526100/source/Source/LibationAvalonia/LibationAvalonia.csproj]
/nix/build/nix-8574-1101526100/nuget.AK84Ze/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    --- End of inner exception stack trace --- [/nix/build/nix-8574-1101526100/source/Source/LibationAvalonia/LibationAvalonia.csproj]
/nix/build/nix-8574-1101526100/nuget.AK84Ze/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at System.IO.FileSystem.CreateParentsAndDirectory(String fullPath, UnixFileMode unixCreateMode) [/nix/build/nix-8574-1101526100/source/Source/LibationAvalonia/LibationAvalonia.csproj]
/nix/build/nix-8574-1101526100/nuget.AK84Ze/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at System.IO.FileSystem.CreateDirectory(String fullPath, UnixFileMode unixCreateMode) [/nix/build/nix-8574-1101526100/source/Source/LibationAvalonia/LibationAvalonia.csproj]
/nix/build/nix-8574-1101526100/nuget.AK84Ze/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at System.IO.Directory.CreateDirectory(String path) [/nix/build/nix-8574-1101526100/source/Source/LibationAvalonia/LibationAvalonia.csproj]
/nix/build/nix-8574-1101526100/nuget.AK84Ze/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at System.Environment.GetFolderPathCore(SpecialFolder folder, SpecialFolderOption option) [/nix/build/nix-8574-1101526100/source/Source/LibationAvalonia/LibationAvalonia.csproj]
/nix/build/nix-8574-1101526100/nuget.AK84Ze/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at Avalonia.Telemetry.Common.get_AppDataFolder() [/nix/build/nix-8574-1101526100/source/Source/LibationAvalonia/LibationAvalonia.csproj]
/nix/build/nix-8574-1101526100/nuget.AK84Ze/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at Avalonia.Telemetry.Common.get_ExceptionsLogPath() [/nix/build/nix-8574-1101526100/source/Source/LibationAvalonia/LibationAvalonia.csproj]
/nix/build/nix-8574-1101526100/nuget.AK84Ze/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at Avalonia.Telemetry.Logger.LogException(Exception exception, String message) [/nix/build/nix-8574-1101526100/source/Source/LibationAvalonia/LibationAvalonia.csproj]
/nix/build/nix-8574-1101526100/nuget.AK84Ze/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at Avalonia.Telemetry.AvaloniaStatsTask.Execute() [/nix/build/nix-8574-1101526100/source/Source/LibationAvalonia/LibationAvalonia.csproj]
/nix/build/nix-8574-1101526100/nuget.AK84Ze/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at Microsoft.Build.BackEnd.TaskBuilder.ExecuteInstantiatedTask(TaskExecutionHost taskExecutionHost, TaskLoggingContext taskLoggingContext, TaskHost taskHost, ItemBucket bucket, TaskExecutionMode howToExecuteTask) [/nix/build/nix-8574-1101526100/source/Source/LibationAvalonia/LibationAvalonia.csproj]
    2 Warning(s)
    1 Error(s)

Time Elapsed 00:01:25.52</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- libation

  :white_check_mark: 21 packages built:

- ArchiSteamFarm
- assetripper
- autoPatchcilHook (dotnetCorePackages.autoPatchcilHook)
- binary-object-scanner
- depotdownloader
- dotnet-repl
- dotnet-sdk_9 (dotnetCorePackages.sdk_9_0, dotnetCorePackages.sdk_9_0_3xx)
- dotnetCorePackages.sdk_9_0-bin (dotnetCorePackages.sdk_9_0_3xx-bin)
- ersatztv
- garnet
- jellyfin
- msbuild
- n-m3u8dl-re
- patchcil
- recyclarr
- roslyn
- ryubing
- rzls
- sourcegit
- spotlight-downloader
- tkmm

---

Error logs: `aarch64-darwin`

libation
<pre>/nix/build/nix-6209-509423487/nuget.CQuazk/fallback/microsoft.build.tasks.git/8.0.0/build/Microsoft.Build.Tasks.Git.targets(25,5): warning : Unable to locate repository with working directory that contains directory &#x27;/nix/build/nix-6209-509423487/source/Source/AaxDecrypter&#x27;. [/nix/build/nix-6209-509423487/source/Source/AaxDecrypter/AaxDecrypter.csproj]
/nix/build/nix-6209-509423487/nuget.CQuazk/fallback/microsoft.sourcelink.common/8.0.0/build/Microsoft.SourceLink.Common.targets(53,5): warning : Source control information is not available - the generated source link is empty. [/nix/build/nix-6209-509423487/source/Source/AaxDecrypter/AaxDecrypter.csproj]
/nix/build/nix-6209-509423487/nuget.CQuazk/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018: The &quot;AvaloniaStatsTask&quot; task failed unexpectedly. [/nix/build/nix-6209-509423487/source/Source/LibationAvalonia/LibationAvalonia.csproj]
/nix/build/nix-6209-509423487/nuget.CQuazk/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018: System.UnauthorizedAccessException: Access to the path &#x27;/var/empty/Library&#x27; is denied. [/nix/build/nix-6209-509423487/source/Source/LibationAvalonia/LibationAvalonia.csproj]
/nix/build/nix-6209-509423487/nuget.CQuazk/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:  ---&gt; System.IO.IOException: Permission denied [/nix/build/nix-6209-509423487/source/Source/LibationAvalonia/LibationAvalonia.csproj]
/nix/build/nix-6209-509423487/nuget.CQuazk/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    --- End of inner exception stack trace --- [/nix/build/nix-6209-509423487/source/Source/LibationAvalonia/LibationAvalonia.csproj]
/nix/build/nix-6209-509423487/nuget.CQuazk/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at System.IO.FileSystem.CreateParentsAndDirectory(String fullPath, UnixFileMode unixCreateMode) [/nix/build/nix-6209-509423487/source/Source/LibationAvalonia/LibationAvalonia.csproj]
/nix/build/nix-6209-509423487/nuget.CQuazk/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at System.IO.FileSystem.CreateDirectory(String fullPath, UnixFileMode unixCreateMode) [/nix/build/nix-6209-509423487/source/Source/LibationAvalonia/LibationAvalonia.csproj]
/nix/build/nix-6209-509423487/nuget.CQuazk/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at System.IO.Directory.CreateDirectory(String path) [/nix/build/nix-6209-509423487/source/Source/LibationAvalonia/LibationAvalonia.csproj]
/nix/build/nix-6209-509423487/nuget.CQuazk/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at System.Environment.GetFolderPathCore(SpecialFolder folder, SpecialFolderOption option) [/nix/build/nix-6209-509423487/source/Source/LibationAvalonia/LibationAvalonia.csproj]
/nix/build/nix-6209-509423487/nuget.CQuazk/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at Avalonia.Telemetry.Common.get_AppDataFolder() [/nix/build/nix-6209-509423487/source/Source/LibationAvalonia/LibationAvalonia.csproj]
/nix/build/nix-6209-509423487/nuget.CQuazk/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at Avalonia.Telemetry.Common.get_ExceptionsLogPath() [/nix/build/nix-6209-509423487/source/Source/LibationAvalonia/LibationAvalonia.csproj]
/nix/build/nix-6209-509423487/nuget.CQuazk/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at Avalonia.Telemetry.Logger.LogException(Exception exception, String message) [/nix/build/nix-6209-509423487/source/Source/LibationAvalonia/LibationAvalonia.csproj]
/nix/build/nix-6209-509423487/nuget.CQuazk/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at Avalonia.Telemetry.AvaloniaStatsTask.Execute() [/nix/build/nix-6209-509423487/source/Source/LibationAvalonia/LibationAvalonia.csproj]
/nix/build/nix-6209-509423487/nuget.CQuazk/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at Microsoft.Build.BackEnd.TaskExecutionHost.Execute() [/nix/build/nix-6209-509423487/source/Source/LibationAvalonia/LibationAvalonia.csproj]
/nix/build/nix-6209-509423487/nuget.CQuazk/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at Microsoft.Build.BackEnd.TaskBuilder.ExecuteInstantiatedTask(TaskExecutionHost taskExecutionHost, TaskLoggingContext taskLoggingContext, TaskHost taskHost, ItemBucket bucket, TaskExecutionMode howToExecuteTask) [/nix/build/nix-6209-509423487/source/Source/LibationAvalonia/LibationAvalonia.csproj]
    2 Warning(s)
    1 Error(s)

Time Elapsed 00:00:21.87</pre>
