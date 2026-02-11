From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] knossosnet: 1.3.1 -> 1.3.2, modernize
Date: Wed, 11 Feb 2026 23:57:00 +0000
Message-ID: <489579.c3887876730@nixpkgs.nixlore.dev>
In-Reply-To: <489579@nixpkgs.nixlore.dev>
References: <489579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489579#issuecomment-3887876730
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unsure on Darwin failures. Marking as broken.

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 489579`
Commit: [`c6c37a222a0236f1c95741df63cb5589560428f1`](https://github.com/NixOS/nixpkgs/commit/c6c37a222a0236f1c95741df63cb5589560428f1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c6c37a222a0236f1c95741df63cb5589560428f1..pull/489579/head))
Merge: [`9b23b33b906668e861f4e6fc593ee9cd8973dd1f`](https://github.com/NixOS/nixpkgs/commit/9b23b33b906668e861f4e6fc593ee9cd8973dd1f)

Logs: https://github.com/keenanweaver/nixpkgs-review-gha/actions/runs/21927688580

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- knossosnet

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- knossosnet

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- knossosnet

---

Error logs: `x86_64-darwin`

knossosnet
<pre>
/nix/build/nix-8263-424560314/nuget.yxzfYL/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018: The &quot;AvaloniaStatsTask&quot; task failed unexpectedly. [/nix/build/nix-8263-424560314/source/Knossos.NET/Knossos.NET.csproj]
/nix/build/nix-8263-424560314/nuget.yxzfYL/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018: System.UnauthorizedAccessException: Access to the path &#x27;/var/empty/Library&#x27; is denied. [/nix/build/nix-8263-424560314/source/Knossos.NET/Knossos.NET.csproj]
/nix/build/nix-8263-424560314/nuget.yxzfYL/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:  ---&gt; System.IO.IOException: Operation not permitted [/nix/build/nix-8263-424560314/source/Knossos.NET/Knossos.NET.csproj]
/nix/build/nix-8263-424560314/nuget.yxzfYL/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    --- End of inner exception stack trace --- [/nix/build/nix-8263-424560314/source/Knossos.NET/Knossos.NET.csproj]
/nix/build/nix-8263-424560314/nuget.yxzfYL/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at System.IO.FileSystem.CreateParentsAndDirectory(String fullPath, UnixFileMode unixCreateMode) [/nix/build/nix-8263-424560314/source/Knossos.NET/Knossos.NET.csproj]
/nix/build/nix-8263-424560314/nuget.yxzfYL/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at System.IO.FileSystem.CreateDirectory(String fullPath, UnixFileMode unixCreateMode) [/nix/build/nix-8263-424560314/source/Knossos.NET/Knossos.NET.csproj]
/nix/build/nix-8263-424560314/nuget.yxzfYL/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at System.IO.Directory.CreateDirectory(String path) [/nix/build/nix-8263-424560314/source/Knossos.NET/Knossos.NET.csproj]
/nix/build/nix-8263-424560314/nuget.yxzfYL/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at System.Environment.GetFolderPathCore(SpecialFolder folder, SpecialFolderOption option) [/nix/build/nix-8263-424560314/source/Knossos.NET/Knossos.NET.csproj]
/nix/build/nix-8263-424560314/nuget.yxzfYL/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at System.Environment.GetFolderPath(SpecialFolder folder, SpecialFolderOption option) [/nix/build/nix-8263-424560314/source/Knossos.NET/Knossos.NET.csproj]
/nix/build/nix-8263-424560314/nuget.yxzfYL/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at Avalonia.Telemetry.Common.get_AppDataFolder() [/nix/build/nix-8263-424560314/source/Knossos.NET/Knossos.NET.csproj]
/nix/build/nix-8263-424560314/nuget.yxzfYL/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at Avalonia.Telemetry.Common.get_ExceptionsLogPath() [/nix/build/nix-8263-424560314/source/Knossos.NET/Knossos.NET.csproj]
/nix/build/nix-8263-424560314/nuget.yxzfYL/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at Avalonia.Telemetry.Logger.LogException(Exception exception, String message) [/nix/build/nix-8263-424560314/source/Knossos.NET/Knossos.NET.csproj]
/nix/build/nix-8263-424560314/nuget.yxzfYL/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at Avalonia.Telemetry.AvaloniaStatsTask.Execute() [/nix/build/nix-8263-424560314/source/Knossos.NET/Knossos.NET.csproj]
/nix/build/nix-8263-424560314/nuget.yxzfYL/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at Microsoft.Build.BackEnd.TaskExecutionHost.Execute() [/nix/build/nix-8263-424560314/source/Knossos.NET/Knossos.NET.csproj]
/nix/build/nix-8263-424560314/nuget.yxzfYL/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at Microsoft.Build.BackEnd.TaskBuilder.ExecuteInstantiatedTask(TaskExecutionHost taskExecutionHost, TaskLoggingContext taskLoggingContext, TaskHost taskHost, ItemBucket bucket, TaskExecutionMode howToExecuteTask) [/nix/build/nix-8263-424560314/source/Knossos.NET/Knossos.NET.csproj]
    0 Warning(s)
    1 Error(s)

Time Elapsed 00:00:28.62</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- knossosnet

---

Error logs: `aarch64-darwin`

knossosnet
<pre>
/nix/build/nix-6495-2039849679/nuget.7lz9N6/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018: The &quot;AvaloniaStatsTask&quot; task failed unexpectedly. [/nix/build/nix-6495-2039849679/source/Knossos.NET/Knossos.NET.csproj]
/nix/build/nix-6495-2039849679/nuget.7lz9N6/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018: System.UnauthorizedAccessException: Access to the path &#x27;/var/empty/Library&#x27; is denied. [/nix/build/nix-6495-2039849679/source/Knossos.NET/Knossos.NET.csproj]
/nix/build/nix-6495-2039849679/nuget.7lz9N6/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:  ---&gt; System.IO.IOException: Operation not permitted [/nix/build/nix-6495-2039849679/source/Knossos.NET/Knossos.NET.csproj]
/nix/build/nix-6495-2039849679/nuget.7lz9N6/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    --- End of inner exception stack trace --- [/nix/build/nix-6495-2039849679/source/Knossos.NET/Knossos.NET.csproj]
/nix/build/nix-6495-2039849679/nuget.7lz9N6/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at System.IO.FileSystem.CreateParentsAndDirectory(String fullPath, UnixFileMode unixCreateMode) [/nix/build/nix-6495-2039849679/source/Knossos.NET/Knossos.NET.csproj]
/nix/build/nix-6495-2039849679/nuget.7lz9N6/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at System.IO.FileSystem.CreateDirectory(String fullPath, UnixFileMode unixCreateMode) [/nix/build/nix-6495-2039849679/source/Knossos.NET/Knossos.NET.csproj]
/nix/build/nix-6495-2039849679/nuget.7lz9N6/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at System.IO.Directory.CreateDirectory(String path) [/nix/build/nix-6495-2039849679/source/Knossos.NET/Knossos.NET.csproj]
/nix/build/nix-6495-2039849679/nuget.7lz9N6/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at System.Environment.GetFolderPathCore(SpecialFolder folder, SpecialFolderOption option) [/nix/build/nix-6495-2039849679/source/Knossos.NET/Knossos.NET.csproj]
/nix/build/nix-6495-2039849679/nuget.7lz9N6/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at System.Environment.GetFolderPath(SpecialFolder folder, SpecialFolderOption option) [/nix/build/nix-6495-2039849679/source/Knossos.NET/Knossos.NET.csproj]
/nix/build/nix-6495-2039849679/nuget.7lz9N6/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at Avalonia.Telemetry.Common.get_AppDataFolder() [/nix/build/nix-6495-2039849679/source/Knossos.NET/Knossos.NET.csproj]
/nix/build/nix-6495-2039849679/nuget.7lz9N6/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at Avalonia.Telemetry.Common.get_ExceptionsLogPath() [/nix/build/nix-6495-2039849679/source/Knossos.NET/Knossos.NET.csproj]
/nix/build/nix-6495-2039849679/nuget.7lz9N6/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at Avalonia.Telemetry.Logger.LogException(Exception exception, String message) [/nix/build/nix-6495-2039849679/source/Knossos.NET/Knossos.NET.csproj]
/nix/build/nix-6495-2039849679/nuget.7lz9N6/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at Avalonia.Telemetry.AvaloniaStatsTask.Execute() [/nix/build/nix-6495-2039849679/source/Knossos.NET/Knossos.NET.csproj]
/nix/build/nix-6495-2039849679/nuget.7lz9N6/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at Microsoft.Build.BackEnd.TaskExecutionHost.Execute() [/nix/build/nix-6495-2039849679/source/Knossos.NET/Knossos.NET.csproj]
/nix/build/nix-6495-2039849679/nuget.7lz9N6/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at Microsoft.Build.BackEnd.TaskBuilder.ExecuteInstantiatedTask(TaskExecutionHost taskExecutionHost, TaskLoggingContext taskLoggingContext, TaskHost taskHost, ItemBucket bucket, TaskExecutionMode howToExecuteTask) [/nix/build/nix-6495-2039849679/source/Knossos.NET/Knossos.NET.csproj]
    0 Warning(s)
    1 Error(s)

Time Elapsed 00:00:08.77</pre>
