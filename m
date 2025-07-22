From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omnisharp-roslyn: 1.39.13 -> 1.39.14
Date: Tue, 22 Jul 2025 22:13:16 +0000
Message-ID: <427578.c3104979294@nixpkgs.nixlore.dev>
In-Reply-To: <427578@nixpkgs.nixlore.dev>
References: <427578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427578#issuecomment-3104979294
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 427578`

Logs: https://github.com/GaetanLepage/nixpkgs-review-gha/actions/runs/16456553971

---
### `x86_64-linux`

  :x: 1 package failed to build:

- omnisharp-roslyn

---

Error logs: `x86_64-linux`

omnisharp-roslyn
<pre>/build/source/src/OmniSharp.Script/OmniSharp.Script.csproj : error NU1102: Unable to find package Microsoft.Extensions.FileProviders.Physical with version (>= 9.0.0) [/build/source/src/OmniSharp.Stdio.Driver/OmniSharp.Stdio.Driver.csproj]
/build/source/src/OmniSharp.Script/OmniSharp.Script.csproj : error NU1102:   - Found 1 version(s) in _nix [ Nearest version: 8.0.0 ] [/build/source/src/OmniSharp.Stdio.Driver/OmniSharp.Stdio.Driver.csproj]
/build/source/src/OmniSharp.Script/OmniSharp.Script.csproj : error NU1102: Unable to find package Microsoft.Extensions.FileSystemGlobbing with version (>= 9.0.0) [/build/source/src/OmniSharp.Stdio.Driver/OmniSharp.Stdio.Driver.csproj]
/build/source/src/OmniSharp.Script/OmniSharp.Script.csproj : error NU1102:   - Found 1 version(s) in _nix [ Nearest version: 8.0.0 ] [/build/source/src/OmniSharp.Stdio.Driver/OmniSharp.Stdio.Driver.csproj]
/nix/store/xd9xy9mf4wmmlcdk51kzvsrnazqsajfz-dotnet-sdk-8.0.412/share/dotnet/sdk/8.0.412/NuGet.RestoreEx.targets(19,5): error : The given key 'Microsoft.Extensions.Configuration' was not present in the dictionary. [/build/source/src/OmniSharp.Stdio.Driver/OmniSharp.Stdio.Driver.csproj]
/nix/store/xd9xy9mf4wmmlcdk51kzvsrnazqsajfz-dotnet-sdk-8.0.412/share/dotnet/sdk/8.0.412/NuGet.RestoreEx.targets(19,5): error :    at System.Collections.Generic.Dictionary`2.get_Item(TKey key) [/build/source/src/OmniSharp.Stdio.Driver/OmniSharp.Stdio.Driver.csproj]
/nix/store/xd9xy9mf4wmmlcdk51kzvsrnazqsajfz-dotnet-sdk-8.0.412/share/dotnet/sdk/8.0.412/NuGet.RestoreEx.targets(19,5): error :    at NuGet.Commands.LockFileBuilder.GetLibraryDependenciesForCentralTransitiveDependencies(RestoreTargetGraph targetGraph, TargetFrameworkInformation targetFrameworkInformation)+MoveNext() [/build/source/src/OmniSharp.Stdio.Driver/OmniSharp.Stdio.Driver.csproj]
/nix/store/xd9xy9mf4wmmlcdk51kzvsrnazqsajfz-dotnet-sdk-8.0.412/share/dotnet/sdk/8.0.412/NuGet.RestoreEx.targets(19,5): error :    at System.Collections.Generic.List`1..ctor(IEnumerable`1 collection) [/build/source/src/OmniSharp.Stdio.Driver/OmniSharp.Stdio.Driver.csproj]
/nix/store/xd9xy9mf4wmmlcdk51kzvsrnazqsajfz-dotnet-sdk-8.0.412/share/dotnet/sdk/8.0.412/NuGet.RestoreEx.targets(19,5): error :    at System.Linq.Enumerable.ToList[TSource](IEnumerable`1 source) [/build/source/src/OmniSharp.Stdio.Driver/OmniSharp.Stdio.Driver.csproj]
/nix/store/xd9xy9mf4wmmlcdk51kzvsrnazqsajfz-dotnet-sdk-8.0.412/share/dotnet/sdk/8.0.412/NuGet.RestoreEx.targets(19,5): error :    at NuGet.Commands.LockFileBuilder.AddCentralTransitiveDependencyGroupsForPackageReference(PackageSpec project, LockFile lockFile, IEnumerable`1 targetGraphs) [/build/source/src/OmniSharp.Stdio.Driver/OmniSharp.Stdio.Driver.csproj]
/nix/store/xd9xy9mf4wmmlcdk51kzvsrnazqsajfz-dotnet-sdk-8.0.412/share/dotnet/sdk/8.0.412/NuGet.RestoreEx.targets(19,5): error :    at NuGet.Commands.LockFileBuilder.CreateLockFile(LockFile previousLockFile, PackageSpec project, IEnumerable`1 targetGraphs, IReadOnlyList`1 localRepositories, RemoteWalkContext context, LockFileBuilderCache lockFileBuilderCache) [/build/source/src/OmniSharp.Stdio.Driver/OmniSharp.Stdio.Driver.csproj]
/nix/store/xd9xy9mf4wmmlcdk51kzvsrnazqsajfz-dotnet-sdk-8.0.412/share/dotnet/sdk/8.0.412/NuGet.RestoreEx.targets(19,5): error :    at NuGet.Commands.RestoreCommand.BuildAssetsFile(LockFile existingLockFile, PackageSpec project, IEnumerable`1 graphs, IReadOnlyList`1 localRepositories, RemoteWalkContext contextForProject) [/build/source/src/OmniSharp.Stdio.Driver/OmniSharp.Stdio.Driver.csproj]
/nix/store/xd9xy9mf4wmmlcdk51kzvsrnazqsajfz-dotnet-sdk-8.0.412/share/dotnet/sdk/8.0.412/NuGet.RestoreEx.targets(19,5): error :    at NuGet.Commands.RestoreCommand.ExecuteAsync(CancellationToken token) [/build/source/src/OmniSharp.Stdio.Driver/OmniSharp.Stdio.Driver.csproj]
/nix/store/xd9xy9mf4wmmlcdk51kzvsrnazqsajfz-dotnet-sdk-8.0.412/share/dotnet/sdk/8.0.412/NuGet.RestoreEx.targets(19,5): error :    at NuGet.Commands.RestoreRunner.ExecuteAsync(RestoreSummaryRequest summaryRequest, CancellationToken token) [/build/source/src/OmniSharp.Stdio.Driver/OmniSharp.Stdio.Driver.csproj]
/nix/store/xd9xy9mf4wmmlcdk51kzvsrnazqsajfz-dotnet-sdk-8.0.412/share/dotnet/sdk/8.0.412/NuGet.RestoreEx.targets(19,5): error :    at NuGet.Commands.RestoreRunner.ExecuteAndCommitAsync(RestoreSummaryRequest summaryRequest, IRestoreProgressReporter progressReporter, CancellationToken token) [/build/source/src/OmniSharp.Stdio.Driver/OmniSharp.Stdio.Driver.csproj]
/nix/store/xd9xy9mf4wmmlcdk51kzvsrnazqsajfz-dotnet-sdk-8.0.412/share/dotnet/sdk/8.0.412/NuGet.RestoreEx.targets(19,5): error :    at NuGet.Commands.RestoreRunner.CompleteTaskAsync(List`1 restoreTasks) [/build/source/src/OmniSharp.Stdio.Driver/OmniSharp.Stdio.Driver.csproj]
/nix/store/xd9xy9mf4wmmlcdk51kzvsrnazqsajfz-dotnet-sdk-8.0.412/share/dotnet/sdk/8.0.412/NuGet.RestoreEx.targets(19,5): error :    at NuGet.Commands.RestoreRunner.RunAsync(IEnumerable`1 restoreRequests, RestoreArgs restoreArgs, CancellationToken token) [/build/source/src/OmniSharp.Stdio.Driver/OmniSharp.Stdio.Driver.csproj]
/nix/store/xd9xy9mf4wmmlcdk51kzvsrnazqsajfz-dotnet-sdk-8.0.412/share/dotnet/sdk/8.0.412/NuGet.RestoreEx.targets(19,5): error :    at NuGet.Commands.RestoreRunner.RunAsync(RestoreArgs restoreContext, CancellationToken token) [/build/source/src/OmniSharp.Stdio.Driver/OmniSharp.Stdio.Driver.csproj]
/nix/store/xd9xy9mf4wmmlcdk51kzvsrnazqsajfz-dotnet-sdk-8.0.412/share/dotnet/sdk/8.0.412/NuGet.RestoreEx.targets(19,5): error :    at NuGet.Build.Tasks.BuildTasksUtility.RestoreAsync(DependencyGraphSpec dependencyGraphSpec, Boolean interactive, Boolean recursive, Boolean noCache, Boolean ignoreFailedSources, Boolean disableParallel, Boolean force, Boolean forceEvaluate, Boolean hideWarningsAndErrors, Boolean restorePC, Boolean cleanupAssetsForUnsupportedProjects, ILogger log, CancellationToken cancellationToken) [/build/source/src/OmniSharp.Stdio.Driver/OmniSharp.Stdio.Driver.csproj]
/nix/store/xd9xy9mf4wmmlcdk51kzvsrnazqsajfz-dotnet-sdk-8.0.412/share/dotnet/sdk/8.0.412/NuGet.RestoreEx.targets(19,5): error :    at NuGet.Build.Tasks.Console.MSBuildStaticGraphRestore.RestoreAsync(String entryProjectFilePath, IDictionary`2 globalProperties, IReadOnlyDictionary`2 options) [/build/source/src/OmniSharp.Stdio.Driver/OmniSharp.Stdio.Driver.csproj]</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- omnisharp-roslyn

---

Error logs: `aarch64-linux`

omnisharp-roslyn
<pre>/build/source/src/OmniSharp.Script/OmniSharp.Script.csproj : error NU1102:   - Found 1 version(s) in _nix [ Nearest version: 8.0.0 ] [/build/source/src/OmniSharp.Stdio.Driver/OmniSharp.Stdio.Driver.csproj]
/build/source/src/OmniSharp.Script/OmniSharp.Script.csproj : error NU1102: Unable to find package Microsoft.Extensions.FileProviders.Physical with version (>= 9.0.0) [/build/source/src/OmniSharp.Stdio.Driver/OmniSharp.Stdio.Driver.csproj]
/build/source/src/OmniSharp.Script/OmniSharp.Script.csproj : error NU1102:   - Found 1 version(s) in _nix [ Nearest version: 8.0.0 ] [/build/source/src/OmniSharp.Stdio.Driver/OmniSharp.Stdio.Driver.csproj]
/build/source/src/OmniSharp.Script/OmniSharp.Script.csproj : error NU1102: Unable to find package Microsoft.Extensions.FileSystemGlobbing with version (>= 9.0.0) [/build/source/src/OmniSharp.Stdio.Driver/OmniSharp.Stdio.Driver.csproj]
/build/source/src/OmniSharp.Script/OmniSharp.Script.csproj : error NU1102:   - Found 1 version(s) in _nix [ Nearest version: 8.0.0 ] [/build/source/src/OmniSharp.Stdio.Driver/OmniSharp.Stdio.Driver.csproj]
/nix/store/h9if4bg6jy874piwzkclzxfrw1wip20b-dotnet-sdk-8.0.412/share/dotnet/sdk/8.0.412/NuGet.RestoreEx.targets(19,5): error : The given key 'NuGet.ProjectModel' was not present in the dictionary. [/build/source/src/OmniSharp.Stdio.Driver/OmniSharp.Stdio.Driver.csproj]
/nix/store/h9if4bg6jy874piwzkclzxfrw1wip20b-dotnet-sdk-8.0.412/share/dotnet/sdk/8.0.412/NuGet.RestoreEx.targets(19,5): error :    at System.Collections.Generic.Dictionary`2.get_Item(TKey key) [/build/source/src/OmniSharp.Stdio.Driver/OmniSharp.Stdio.Driver.csproj]
/nix/store/h9if4bg6jy874piwzkclzxfrw1wip20b-dotnet-sdk-8.0.412/share/dotnet/sdk/8.0.412/NuGet.RestoreEx.targets(19,5): error :    at NuGet.Commands.LockFileBuilder.GetLibraryDependenciesForCentralTransitiveDependencies(RestoreTargetGraph targetGraph, TargetFrameworkInformation targetFrameworkInformation)+MoveNext() [/build/source/src/OmniSharp.Stdio.Driver/OmniSharp.Stdio.Driver.csproj]
/nix/store/h9if4bg6jy874piwzkclzxfrw1wip20b-dotnet-sdk-8.0.412/share/dotnet/sdk/8.0.412/NuGet.RestoreEx.targets(19,5): error :    at System.Collections.Generic.List`1..ctor(IEnumerable`1 collection) [/build/source/src/OmniSharp.Stdio.Driver/OmniSharp.Stdio.Driver.csproj]
/nix/store/h9if4bg6jy874piwzkclzxfrw1wip20b-dotnet-sdk-8.0.412/share/dotnet/sdk/8.0.412/NuGet.RestoreEx.targets(19,5): error :    at System.Linq.Enumerable.ToList[TSource](IEnumerable`1 source) [/build/source/src/OmniSharp.Stdio.Driver/OmniSharp.Stdio.Driver.csproj]
/nix/store/h9if4bg6jy874piwzkclzxfrw1wip20b-dotnet-sdk-8.0.412/share/dotnet/sdk/8.0.412/NuGet.RestoreEx.targets(19,5): error :    at NuGet.Commands.LockFileBuilder.AddCentralTransitiveDependencyGroupsForPackageReference(PackageSpec project, LockFile lockFile, IEnumerable`1 targetGraphs) [/build/source/src/OmniSharp.Stdio.Driver/OmniSharp.Stdio.Driver.csproj]
/nix/store/h9if4bg6jy874piwzkclzxfrw1wip20b-dotnet-sdk-8.0.412/share/dotnet/sdk/8.0.412/NuGet.RestoreEx.targets(19,5): error :    at NuGet.Commands.LockFileBuilder.CreateLockFile(LockFile previousLockFile, PackageSpec project, IEnumerable`1 targetGraphs, IReadOnlyList`1 localRepositories, RemoteWalkContext context, LockFileBuilderCache lockFileBuilderCache) [/build/source/src/OmniSharp.Stdio.Driver/OmniSharp.Stdio.Driver.csproj]
/nix/store/h9if4bg6jy874piwzkclzxfrw1wip20b-dotnet-sdk-8.0.412/share/dotnet/sdk/8.0.412/NuGet.RestoreEx.targets(19,5): error :    at NuGet.Commands.RestoreCommand.ExecuteAsync(CancellationToken token) [/build/source/src/OmniSharp.Stdio.Driver/OmniSharp.Stdio.Driver.csproj]
/nix/store/h9if4bg6jy874piwzkclzxfrw1wip20b-dotnet-sdk-8.0.412/share/dotnet/sdk/8.0.412/NuGet.RestoreEx.targets(19,5): error :    at NuGet.Commands.RestoreRunner.ExecuteAsync(RestoreSummaryRequest summaryRequest, CancellationToken token) [/build/source/src/OmniSharp.Stdio.Driver/OmniSharp.Stdio.Driver.csproj]
/nix/store/h9if4bg6jy874piwzkclzxfrw1wip20b-dotnet-sdk-8.0.412/share/dotnet/sdk/8.0.412/NuGet.RestoreEx.targets(19,5): error :    at NuGet.Commands.RestoreRunner.ExecuteAndCommitAsync(RestoreSummaryRequest summaryRequest, IRestoreProgressReporter progressReporter, CancellationToken token) [/build/source/src/OmniSharp.Stdio.Driver/OmniSharp.Stdio.Driver.csproj]
/nix/store/h9if4bg6jy874piwzkclzxfrw1wip20b-dotnet-sdk-8.0.412/share/dotnet/sdk/8.0.412/NuGet.RestoreEx.targets(19,5): error :    at NuGet.Commands.RestoreRunner.CompleteTaskAsync(List`1 restoreTasks) [/build/source/src/OmniSharp.Stdio.Driver/OmniSharp.Stdio.Driver.csproj]
/nix/store/h9if4bg6jy874piwzkclzxfrw1wip20b-dotnet-sdk-8.0.412/share/dotnet/sdk/8.0.412/NuGet.RestoreEx.targets(19,5): error :    at NuGet.Commands.RestoreRunner.RunAsync(IEnumerable`1 restoreRequests, RestoreArgs restoreArgs, CancellationToken token) [/build/source/src/OmniSharp.Stdio.Driver/OmniSharp.Stdio.Driver.csproj]
/nix/store/h9if4bg6jy874piwzkclzxfrw1wip20b-dotnet-sdk-8.0.412/share/dotnet/sdk/8.0.412/NuGet.RestoreEx.targets(19,5): error :    at NuGet.Commands.RestoreRunner.RunAsync(RestoreArgs restoreContext, CancellationToken token) [/build/source/src/OmniSharp.Stdio.Driver/OmniSharp.Stdio.Driver.csproj]
/nix/store/h9if4bg6jy874piwzkclzxfrw1wip20b-dotnet-sdk-8.0.412/share/dotnet/sdk/8.0.412/NuGet.RestoreEx.targets(19,5): error :    at NuGet.Build.Tasks.BuildTasksUtility.RestoreAsync(DependencyGraphSpec dependencyGraphSpec, Boolean interactive, Boolean recursive, Boolean noCache, Boolean ignoreFailedSources, Boolean disableParallel, Boolean force, Boolean forceEvaluate, Boolean hideWarningsAndErrors, Boolean restorePC, Boolean cleanupAssetsForUnsupportedProjects, ILogger log, CancellationToken cancellationToken) [/build/source/src/OmniSharp.Stdio.Driver/OmniSharp.Stdio.Driver.csproj]
/nix/store/h9if4bg6jy874piwzkclzxfrw1wip20b-dotnet-sdk-8.0.412/share/dotnet/sdk/8.0.412/NuGet.RestoreEx.targets(19,5): error :    at NuGet.Build.Tasks.Console.MSBuildStaticGraphRestore.RestoreAsync(String entryProjectFilePath, IDictionary`2 globalProperties, IReadOnlyDictionary`2 options) [/build/source/src/OmniSharp.Stdio.Driver/OmniSharp.Stdio.Driver.csproj]</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- omnisharp-roslyn

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- omnisharp-roslyn
