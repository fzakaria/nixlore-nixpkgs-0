From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sourcegit: 2025.34 -> 2025.38
Date: Thu, 23 Oct 2025 19:15:30 +0000
Message-ID: <445417.c3438717317@nixpkgs.nixlore.dev>
In-Reply-To: <445417@nixpkgs.nixlore.dev>
References: <445417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445417#issuecomment-3438717317
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 445417`
Commit: `970188ec09500ee5b7f8219decc4bce7ea5067f6`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- sourcegit

---

Error logs: `aarch64-darwin`

sourcegit
<pre>
/nix/var/nix/builds/nix-59835-2305182006/nuget.4EcNlC/fallback/avalonia.buildservices/11.3.1/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018: Échec inattendu de la tâche &quot;AvaloniaStatsTask&quot;. [/nix/var/nix/builds/nix-59835-2305182006/source/src/SourceGit.csproj]
/nix/var/nix/builds/nix-59835-2305182006/nuget.4EcNlC/fallback/avalonia.buildservices/11.3.1/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018: System.UnauthorizedAccessException: Access to the path &#x27;/var/empty/Library&#x27; is denied. [/nix/var/nix/builds/nix-59835-2305182006/source/src/SourceGit.csproj]
/nix/var/nix/builds/nix-59835-2305182006/nuget.4EcNlC/fallback/avalonia.buildservices/11.3.1/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:  ---&gt; System.IO.IOException: Operation not permitted [/nix/var/nix/builds/nix-59835-2305182006/source/src/SourceGit.csproj]
/nix/var/nix/builds/nix-59835-2305182006/nuget.4EcNlC/fallback/avalonia.buildservices/11.3.1/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    --- End of inner exception stack trace --- [/nix/var/nix/builds/nix-59835-2305182006/source/src/SourceGit.csproj]
/nix/var/nix/builds/nix-59835-2305182006/nuget.4EcNlC/fallback/avalonia.buildservices/11.3.1/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at System.IO.FileSystem.CreateParentsAndDirectory(String fullPath, UnixFileMode unixCreateMode) [/nix/var/nix/builds/nix-59835-2305182006/source/src/SourceGit.csproj]
/nix/var/nix/builds/nix-59835-2305182006/nuget.4EcNlC/fallback/avalonia.buildservices/11.3.1/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at System.IO.FileSystem.CreateDirectory(String fullPath, UnixFileMode unixCreateMode) [/nix/var/nix/builds/nix-59835-2305182006/source/src/SourceGit.csproj]
/nix/var/nix/builds/nix-59835-2305182006/nuget.4EcNlC/fallback/avalonia.buildservices/11.3.1/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at System.IO.Directory.CreateDirectory(String path) [/nix/var/nix/builds/nix-59835-2305182006/source/src/SourceGit.csproj]
/nix/var/nix/builds/nix-59835-2305182006/nuget.4EcNlC/fallback/avalonia.buildservices/11.3.1/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at System.Environment.GetFolderPathCore(SpecialFolder folder, SpecialFolderOption option) [/nix/var/nix/builds/nix-59835-2305182006/source/src/SourceGit.csproj]
/nix/var/nix/builds/nix-59835-2305182006/nuget.4EcNlC/fallback/avalonia.buildservices/11.3.1/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at System.Environment.GetFolderPath(SpecialFolder folder, SpecialFolderOption option) [/nix/var/nix/builds/nix-59835-2305182006/source/src/SourceGit.csproj]
/nix/var/nix/builds/nix-59835-2305182006/nuget.4EcNlC/fallback/avalonia.buildservices/11.3.1/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at Avalonia.Telemetry.Common.get_AppDataFolder() [/nix/var/nix/builds/nix-59835-2305182006/source/src/SourceGit.csproj]
/nix/var/nix/builds/nix-59835-2305182006/nuget.4EcNlC/fallback/avalonia.buildservices/11.3.1/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at Avalonia.Telemetry.Common.get_ExceptionsLogPath() [/nix/var/nix/builds/nix-59835-2305182006/source/src/SourceGit.csproj]
/nix/var/nix/builds/nix-59835-2305182006/nuget.4EcNlC/fallback/avalonia.buildservices/11.3.1/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at Avalonia.Telemetry.Logger.LogException(Exception exception, String message) [/nix/var/nix/builds/nix-59835-2305182006/source/src/SourceGit.csproj]
/nix/var/nix/builds/nix-59835-2305182006/nuget.4EcNlC/fallback/avalonia.buildservices/11.3.1/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at Avalonia.Telemetry.AvaloniaStatsTask.Execute() [/nix/var/nix/builds/nix-59835-2305182006/source/src/SourceGit.csproj]
/nix/var/nix/builds/nix-59835-2305182006/nuget.4EcNlC/fallback/avalonia.buildservices/11.3.1/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at Microsoft.Build.BackEnd.TaskExecutionHost.Execute() [/nix/var/nix/builds/nix-59835-2305182006/source/src/SourceGit.csproj]
/nix/var/nix/builds/nix-59835-2305182006/nuget.4EcNlC/fallback/avalonia.buildservices/11.3.1/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at Microsoft.Build.BackEnd.TaskBuilder.ExecuteInstantiatedTask(TaskExecutionHost taskExecutionHost, TaskLoggingContext taskLoggingContext, TaskHost taskHost, ItemBucket bucket, TaskExecutionMode howToExecuteTask) [/nix/var/nix/builds/nix-59835-2305182006/source/src/SourceGit.csproj]
    0 Avertissement(s)
    1 Erreur(s)

Temps écoulé 00:00:00.70</pre>
