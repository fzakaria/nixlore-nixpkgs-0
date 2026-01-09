From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sourcegit: 2025.34 -> 2025.41
Date: Fri, 09 Jan 2026 21:50:41 +0000
Message-ID: <477203.c3730683877@nixpkgs.nixlore.dev>
In-Reply-To: <477203@nixpkgs.nixlore.dev>
References: <477203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477203#issuecomment-3730683877
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 477203`
Commit: `7fc20ff094b436f748052e7405febd5b71b08691`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sourcegit

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sourcegit

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- sourcegit

---

Error logs: `aarch64-darwin`

sourcegit
<pre>Build FAILED.

/nix/var/nix/builds/nix-build-sourcegit-2025.41.drv-0/b/nuget.bqFE0u/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018: The &quot;AvaloniaStatsTask&quot; task failed unexpectedly. [/nix/var/nix/builds/nix-build-sourcegit-2025.41.drv-0/b/source/src/SourceGit.csproj]
/nix/var/nix/builds/nix-build-sourcegit-2025.41.drv-0/b/nuget.bqFE0u/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018: System.UnauthorizedAccessException: Access to the path &#x27;/var/empty/Library&#x27; is denied. [/nix/var/nix/builds/nix-build-sourcegit-2025.41.drv-0/b/source/src/SourceGit.csproj]
/nix/var/nix/builds/nix-build-sourcegit-2025.41.drv-0/b/nuget.bqFE0u/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:  ---&gt; System.IO.IOException: Permission denied [/nix/var/nix/builds/nix-build-sourcegit-2025.41.drv-0/b/source/src/SourceGit.csproj]
/nix/var/nix/builds/nix-build-sourcegit-2025.41.drv-0/b/nuget.bqFE0u/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    --- End of inner exception stack trace --- [/nix/var/nix/builds/nix-build-sourcegit-2025.41.drv-0/b/source/src/SourceGit.csproj]
/nix/var/nix/builds/nix-build-sourcegit-2025.41.drv-0/b/nuget.bqFE0u/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at System.IO.FileSystem.CreateParentsAndDirectory(String fullPath, UnixFileMode unixCreateMode) [/nix/var/nix/builds/nix-build-sourcegit-2025.41.drv-0/b/source/src/SourceGit.csproj]
/nix/var/nix/builds/nix-build-sourcegit-2025.41.drv-0/b/nuget.bqFE0u/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at System.IO.FileSystem.CreateDirectory(String fullPath, UnixFileMode unixCreateMode) [/nix/var/nix/builds/nix-build-sourcegit-2025.41.drv-0/b/source/src/SourceGit.csproj]
/nix/var/nix/builds/nix-build-sourcegit-2025.41.drv-0/b/nuget.bqFE0u/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at System.IO.Directory.CreateDirectory(String path) [/nix/var/nix/builds/nix-build-sourcegit-2025.41.drv-0/b/source/src/SourceGit.csproj]
/nix/var/nix/builds/nix-build-sourcegit-2025.41.drv-0/b/nuget.bqFE0u/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at System.Environment.GetFolderPathCore(SpecialFolder folder, SpecialFolderOption option) [/nix/var/nix/builds/nix-build-sourcegit-2025.41.drv-0/b/source/src/SourceGit.csproj]
/nix/var/nix/builds/nix-build-sourcegit-2025.41.drv-0/b/nuget.bqFE0u/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at Avalonia.Telemetry.Common.get_AppDataFolder() [/nix/var/nix/builds/nix-build-sourcegit-2025.41.drv-0/b/source/src/SourceGit.csproj]
/nix/var/nix/builds/nix-build-sourcegit-2025.41.drv-0/b/nuget.bqFE0u/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at Avalonia.Telemetry.Common.get_ExceptionsLogPath() [/nix/var/nix/builds/nix-build-sourcegit-2025.41.drv-0/b/source/src/SourceGit.csproj]
/nix/var/nix/builds/nix-build-sourcegit-2025.41.drv-0/b/nuget.bqFE0u/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at Avalonia.Telemetry.Logger.LogException(Exception exception, String message) [/nix/var/nix/builds/nix-build-sourcegit-2025.41.drv-0/b/source/src/SourceGit.csproj]
/nix/var/nix/builds/nix-build-sourcegit-2025.41.drv-0/b/nuget.bqFE0u/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at Avalonia.Telemetry.AvaloniaStatsTask.Execute() [/nix/var/nix/builds/nix-build-sourcegit-2025.41.drv-0/b/source/src/SourceGit.csproj]
/nix/var/nix/builds/nix-build-sourcegit-2025.41.drv-0/b/nuget.bqFE0u/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at Microsoft.Build.BackEnd.TaskExecutionHost.Execute() [/nix/var/nix/builds/nix-build-sourcegit-2025.41.drv-0/b/source/src/SourceGit.csproj]
/nix/var/nix/builds/nix-build-sourcegit-2025.41.drv-0/b/nuget.bqFE0u/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at Microsoft.Build.BackEnd.TaskBuilder.ExecuteInstantiatedTask(TaskExecutionHost taskExecutionHost, TaskLoggingContext taskLoggingContext, TaskHost taskHost, ItemBucket bucket, TaskExecutionMode howToExecuteTask) [/nix/var/nix/builds/nix-build-sourcegit-2025.41.drv-0/b/source/src/SourceGit.csproj]
    0 Warning(s)
    1 Error(s)

Time Elapsed 00:00:00.30</pre>
