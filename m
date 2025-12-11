From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet: december 2025 updates
Date: Thu, 11 Dec 2025 13:16:02 +0000
Message-ID: <469483.c3641877792@nixpkgs.nixlore.dev>
In-Reply-To: <469483@nixpkgs.nixlore.dev>
References: <469483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469483#issuecomment-3641877792
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 469483`
Commit: `f1357b82c80c1d567c636bc719aac8c1dba52b0d`

---
### `aarch64-darwin`

  :fast_forward: 1 package marked as broken and skipped:

- pablodraw

  :x: 2 packages failed to build:

- ersatztv
- libation

  :white_check_mark: 45 packages built:

- ArchiSteamFarm
- assetripper
- autoPatchcilHook
- binary-object-scanner
- depotdownloader
- dotnet-aspnetcore_10
- dotnet-aspnetcore_10.man
- dotnet-ef
- dotnet-repl
- dotnet-runtime_10
- dotnet-runtime_10.man
- dotnet-sdk_10
- dotnet-sdk_10.man
- dotnet-sdk_9
- dotnetCorePackages.aspnetcore_10_0-bin
- dotnetCorePackages.dotnet_10.packages.Microsoft-AspNetCore-App-Ref
- dotnetCorePackages.dotnet_10.packages.Microsoft-AspNetCore-App-Runtime-osx-arm64
- dotnetCorePackages.dotnet_10.packages.Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_10.packages.Microsoft-NET-ILLink-Tasks
- dotnetCorePackages.dotnet_10.packages.Microsoft-NETCore-App-Crossgen2-osx-arm64
- dotnetCorePackages.dotnet_10.packages.Microsoft-NETCore-App-Host-osx-arm64
- dotnetCorePackages.dotnet_10.packages.Microsoft-NETCore-App-Ref
- dotnetCorePackages.dotnet_10.packages.Microsoft-NETCore-App-Runtime-osx-arm64
- dotnetCorePackages.dotnet_10.packages.Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_10.packages.runtime-osx-arm64-Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_10.packages.runtime-osx-arm64-Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_10.vmr
- dotnetCorePackages.dotnet_10.vmr.man
- dotnetCorePackages.runtime_10_0-bin
- dotnetCorePackages.sdk_10_0-bin
- dotnetCorePackages.sdk_9_0-bin
- garnet
- jellyfin
- msbuild
- n-m3u8dl-re
- nixpkgs-manual
- patchcil
- recyclarr
- roslyn
- roslyn-ls
- ryubing
- rzls
- sourcegit
- spotlight-downloader
- tkmm

---

Error logs: `aarch64-darwin`

ersatztv
<pre>Processing post-creation actions...
=

Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Executing dotnetConfigureHook
=  Determining projects to restore...
/nix/var/nix/builds/nix-13186-2748310066/source/ErsatzTV/ErsatzTV.csproj : error NU1102: Unable to find package Microsoft.AspNetCore.App.Internal.Assets with version (&gt;= 10.0.1)
/nix/var/nix/builds/nix-13186-2748310066/source/ErsatzTV/ErsatzTV.csproj : error NU1102:   - Found 1 version(s) in _nix [ Nearest version: 10.0.0 ]
/nix/var/nix/builds/nix-13186-2748310066/source/ErsatzTV/ErsatzTV.csproj : error NU1102:   - Found 0 version(s) in /nix/store/mwn038qh63mqv8bs4v1fbhg7vz0ils3g-dotnet-sdk-10.0.101/share/dotnet/library-packs
  Restored /nix/var/nix/builds/nix-13186-2748310066/source/ErsatzTV.FFmpeg/ErsatzTV.FFmpeg.csproj (in 228 ms).
  Restored /nix/var/nix/builds/nix-13186-2748310066/source/ErsatzTV.Core/ErsatzTV.Core.csproj (in 250 ms).
  Restored /nix/var/nix/builds/nix-13186-2748310066/source/ErsatzTV.Application/ErsatzTV.Application.csproj (in 344 ms).
  Restored /nix/var/nix/builds/nix-13186-2748310066/source/ErsatzTV.Infrastructure.Sqlite/ErsatzTV.Infrastructure.Sqlite.csproj (in 344 ms).
  Restored /nix/var/nix/builds/nix-13186-2748310066/source/ErsatzTV.Scanner/ErsatzTV.Scanner.csproj (in 347 ms).
  Restored /nix/var/nix/builds/nix-13186-2748310066/source/ErsatzTV.Infrastructure.MySql/ErsatzTV.Infrastructure.MySql.csproj (in 350 ms).
  Restored /nix/var/nix/builds/nix-13186-2748310066/source/ErsatzTV.Infrastructure/ErsatzTV.Infrastructure.csproj (in 359 ms).
  Failed to restore /nix/var/nix/builds/nix-13186-2748310066/source/ErsatzTV/ErsatzTV.csproj (in 364 ms).</pre>

libation
<pre>/nix/var/nix/builds/nix-13186-2748310067/nuget.E4mySd/fallback/microsoft.build.tasks.git/8.0.0/build/Microsoft.Build.Tasks.Git.targets(25,5): warning : Unable to locate repository with working directory that contains directory &#x27;/nix/var/nix/builds/nix-13186-2748310067/source/Source/AaxDecrypter&#x27;. [/nix/var/nix/builds/nix-13186-2748310067/source/Source/AaxDecrypter/AaxDecrypter.csproj]
/nix/var/nix/builds/nix-13186-2748310067/nuget.E4mySd/fallback/microsoft.sourcelink.common/8.0.0/build/Microsoft.SourceLink.Common.targets(53,5): warning : Source control information is not available - the generated source link is empty. [/nix/var/nix/builds/nix-13186-2748310067/source/Source/AaxDecrypter/AaxDecrypter.csproj]
/nix/var/nix/builds/nix-13186-2748310067/nuget.E4mySd/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018: The &quot;AvaloniaStatsTask&quot; task failed unexpectedly. [/nix/var/nix/builds/nix-13186-2748310067/source/Source/LibationAvalonia/LibationAvalonia.csproj]
/nix/var/nix/builds/nix-13186-2748310067/nuget.E4mySd/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018: System.UnauthorizedAccessException: Access to the path &#x27;/var/empty/Library&#x27; is denied. [/nix/var/nix/builds/nix-13186-2748310067/source/Source/LibationAvalonia/LibationAvalonia.csproj]
/nix/var/nix/builds/nix-13186-2748310067/nuget.E4mySd/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:  ---&gt; System.IO.IOException: Operation not permitted [/nix/var/nix/builds/nix-13186-2748310067/source/Source/LibationAvalonia/LibationAvalonia.csproj]
/nix/var/nix/builds/nix-13186-2748310067/nuget.E4mySd/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    --- End of inner exception stack trace --- [/nix/var/nix/builds/nix-13186-2748310067/source/Source/LibationAvalonia/LibationAvalonia.csproj]
/nix/var/nix/builds/nix-13186-2748310067/nuget.E4mySd/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at System.IO.FileSystem.CreateParentsAndDirectory(String fullPath, UnixFileMode unixCreateMode) [/nix/var/nix/builds/nix-13186-2748310067/source/Source/LibationAvalonia/LibationAvalonia.csproj]
/nix/var/nix/builds/nix-13186-2748310067/nuget.E4mySd/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at System.IO.FileSystem.CreateDirectory(String fullPath, UnixFileMode unixCreateMode) [/nix/var/nix/builds/nix-13186-2748310067/source/Source/LibationAvalonia/LibationAvalonia.csproj]
/nix/var/nix/builds/nix-13186-2748310067/nuget.E4mySd/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at System.IO.Directory.CreateDirectory(String path) [/nix/var/nix/builds/nix-13186-2748310067/source/Source/LibationAvalonia/LibationAvalonia.csproj]
/nix/var/nix/builds/nix-13186-2748310067/nuget.E4mySd/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at System.Environment.GetFolderPathCore(SpecialFolder folder, SpecialFolderOption option) [/nix/var/nix/builds/nix-13186-2748310067/source/Source/LibationAvalonia/LibationAvalonia.csproj]
/nix/var/nix/builds/nix-13186-2748310067/nuget.E4mySd/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at Avalonia.Telemetry.Common.get_AppDataFolder() [/nix/var/nix/builds/nix-13186-2748310067/source/Source/LibationAvalonia/LibationAvalonia.csproj]
/nix/var/nix/builds/nix-13186-2748310067/nuget.E4mySd/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at Avalonia.Telemetry.Common.get_ExceptionsLogPath() [/nix/var/nix/builds/nix-13186-2748310067/source/Source/LibationAvalonia/LibationAvalonia.csproj]
/nix/var/nix/builds/nix-13186-2748310067/nuget.E4mySd/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at Avalonia.Telemetry.Logger.LogException(Exception exception, String message) [/nix/var/nix/builds/nix-13186-2748310067/source/Source/LibationAvalonia/LibationAvalonia.csproj]
/nix/var/nix/builds/nix-13186-2748310067/nuget.E4mySd/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at Avalonia.Telemetry.AvaloniaStatsTask.Execute() [/nix/var/nix/builds/nix-13186-2748310067/source/Source/LibationAvalonia/LibationAvalonia.csproj]
/nix/var/nix/builds/nix-13186-2748310067/nuget.E4mySd/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at Microsoft.Build.BackEnd.TaskExecutionHost.Execute() [/nix/var/nix/builds/nix-13186-2748310067/source/Source/LibationAvalonia/LibationAvalonia.csproj]
/nix/var/nix/builds/nix-13186-2748310067/nuget.E4mySd/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at Microsoft.Build.BackEnd.TaskBuilder.ExecuteInstantiatedTask(TaskExecutionHost taskExecutionHost, TaskLoggingContext taskLoggingContext, TaskHost taskHost, ItemBucket bucket, TaskExecutionMode howToExecuteTask) [/nix/var/nix/builds/nix-13186-2748310067/source/Source/LibationAvalonia/LibationAvalonia.csproj]
    2 Warning(s)
    1 Error(s)

Time Elapsed 00:00:06.31</pre>
