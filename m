From: "blackxored" <blackxored@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Darwin build failure: dotnet-sdk
Date: Thu, 09 Oct 2025 00:16:42 +0000
Message-ID: <450126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450126
X-GitHub-Login: blackxored
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

nix build dotnetPackages.dotnet-sdk


### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: builder for '/nix/store/n6azv6a3ih408illpw6b04vw792ha6k7-dotnet-stage0-vmr-8.0.20.drv' failed with exit code 1;
       last 30 log lines:
       >     /nix/var/nix/builds/nix-build-dotnet-stage0-vmr-8.0.20.drv-0/b/dotnet-8.0.120/.dotnet/sdk/8.0.119/Microsoft.Common.CurrentVersion.targets(2382,5): warning MSB3277:     "NuGet.Packaging, Version=6.2.4.1, Culture=neutral, PublicKeyToken=31bf3856ad364e35" was chosen because it was primary and "NuGet.Packaging, Version=6.8.1.32767, Culture=neutral, PublicKeyToken=31bf3856ad364e35" was not. [/nix/var/nix/builds/nix-build-dotnet-stage0-vmr-8.0.20.drv-0/b/dotnet-8.0.120/src/runtime/artifacts/source-build/self/src/src/tasks/Crossgen2Tasks/Crossgen2Tasks.csproj]
       >     /nix/var/nix/builds/nix-build-dotnet-stage0-vmr-8.0.20.drv-0/b/dotnet-8.0.120/.dotnet/sdk/8.0.119/Microsoft.Common.CurrentVersion.targets(2382,5): warning MSB3277:     References which depend on "NuGet.Packaging, Version=6.2.4.1, Culture=neutral, PublicKeyToken=31bf3856ad364e35" [/nix/var/nix/builds/nix-build-dotnet-stage0-vmr-8.0.20.drv-0/b/dotnet-8.0.120/src/runtime/artifacts/source-build/self/package-cache/nuget.packaging/6.2.4/lib/netstandard2.0/NuGet.Packaging.dll]. [/nix/var/nix/builds/nix-build-dotnet-stage0-vmr-8.0.20.drv-0/b/dotnet-8.0.120/src/runtime/artifacts/source-build/self/src/src/tasks/Crossgen2Tasks/Crossgen2Tasks.csproj]
       >     /nix/var/nix/builds/nix-build-dotnet-stage0-vmr-8.0.20.drv-0/b/dotnet-8.0.120/.dotnet/sdk/8.0.119/Microsoft.Common.CurrentVersion.targets(2382,5): warning MSB3277:         /nix/var/nix/builds/nix-build-dotnet-stage0-vmr-8.0.20.drv-0/b/dotnet-8.0.120/src/runtime/artifacts/source-build/self/package-cache/nuget.packaging/6.2.4/lib/netstandard2.0/NuGet.Packaging.dll [/nix/var/nix/builds/nix-build-dotnet-stage0-vmr-8.0.20.drv-0/b/dotnet-8.0.120/src/runtime/artifacts/source-build/self/src/src/tasks/Crossgen2Tasks/Crossgen2Tasks.csproj]
       >     /nix/var/nix/builds/nix-build-dotnet-stage0-vmr-8.0.20.drv-0/b/dotnet-8.0.120/.dotnet/sdk/8.0.119/Microsoft.Common.CurrentVersion.targets(2382,5): warning MSB3277:           Project file item includes which caused reference "/nix/var/nix/builds/nix-build-dotnet-stage0-vmr-8.0.20.drv-0/b/dotnet-8.0.120/src/runtime/artifacts/source-build/self/package-cache/nuget.packaging/6.2.4/lib/netstandard2.0/NuGet.Packaging.dll". [/nix/var/nix/builds/nix-build-dotnet-stage0-vmr-8.0.20.drv-0/b/dotnet-8.0.120/src/runtime/artifacts/source-build/self/src/src/tasks/Crossgen2Tasks/Crossgen2Tasks.csproj]
       >     /nix/var/nix/builds/nix-build-dotnet-stage0-vmr-8.0.20.drv-0/b/dotnet-8.0.120/.dotnet/sdk/8.0.119/Microsoft.Common.CurrentVersion.targets(2382,5): warning MSB3277:             /nix/var/nix/builds/nix-build-dotnet-stage0-vmr-8.0.20.drv-0/b/dotnet-8.0.120/src/runtime/artifacts/source-build/self/package-cache/nuget.packaging/6.2.4/lib/netstandard2.0/NuGet.Packaging.dll [/nix/var/nix/builds/nix-build-dotnet-stage0-vmr-8.0.20.drv-0/b/dotnet-8.0.120/src/runtime/artifacts/source-build/self/src/src/tasks/Crossgen2Tasks/Crossgen2Tasks.csproj]
       >     /nix/var/nix/builds/nix-build-dotnet-stage0-vmr-8.0.20.drv-0/b/dotnet-8.0.120/.dotnet/sdk/8.0.119/Microsoft.Common.CurrentVersion.targets(2382,5): warning MSB3277:     References which depend on "NuGet.Packaging, Version=6.8.1.32767, Culture=neutral, PublicKeyToken=31bf3856ad364e35" []. [/nix/var/nix/builds/nix-build-dotnet-stage0-vmr-8.0.20.drv-0/b/dotnet-8.0.120/src/runtime/artifacts/source-build/self/src/src/tasks/Crossgen2Tasks/Crossgen2Tasks.csproj]
       >     /nix/var/nix/builds/nix-build-dotnet-stage0-vmr-8.0.20.drv-0/b/dotnet-8.0.120/.dotnet/sdk/8.0.119/Microsoft.Common.CurrentVersion.targets(2382,5): warning MSB3277:         /nix/var/nix/builds/nix-build-dotnet-stage0-vmr-8.0.20.drv-0/b/dotnet-8.0.120/src/runtime/artifacts/source-build/self/package-cache/nuget.projectmodel/6.8.1-rc.32767/lib/netstandard2.0/NuGet.ProjectModel.dll [/nix/var/nix/builds/nix-build-dotnet-stage0-vmr-8.0.20.drv-0/b/dotnet-8.0.120/src/runtime/artifacts/source-build/self/src/src/tasks/Crossgen2Tasks/Crossgen2Tasks.csproj]
       >     /nix/var/nix/builds/nix-build-dotnet-stage0-vmr-8.0.20.drv-0/b/dotnet-8.0.120/.dotnet/sdk/8.0.119/Microsoft.Common.CurrentVersion.targets(2382,5): warning MSB3277:           Project file item includes which caused reference "/nix/var/nix/builds/nix-build-dotnet-stage0-vmr-8.0.20.drv-0/b/dotnet-8.0.120/src/runtime/artifacts/source-build/self/package-cache/nuget.projectmodel/6.8.1-rc.32767/lib/netstandard2.0/NuGet.ProjectModel.dll". [/nix/var/nix/builds/nix-build-dotnet-stage0-vmr-8.0.20.drv-0/b/dotnet-8.0.120/src/runtime/artifacts/source-build/self/src/src/tasks/Crossgen2Tasks/Crossgen2Tasks.csproj]
       >     /nix/var/nix/builds/nix-build-dotnet-stage0-vmr-8.0.20.drv-0/b/dotnet-8.0.120/.dotnet/sdk/8.0.119/Microsoft.Common.CurrentVersion.targets(2382,5): warning MSB3277:             /nix/var/nix/builds/nix-build-dotnet-stage0-vmr-8.0.20.drv-0/b/dotnet-8.0.120/src/runtime/artifacts/source-build/self/package-cache/nuget.projectmodel/6.8.1-rc.32767/lib/netstandard2.0/NuGet.ProjectModel.dll [/nix/var/nix/builds/nix-build-dotnet-stage0-vmr-8.0.20.drv-0/b/dotnet-8.0.120/src/runtime/artifacts/source-build/self/src/src/tasks/Crossgen2Tasks/Crossgen2Tasks.csproj]
       >     /nix/var/nix/builds/nix-build-dotnet-stage0-vmr-8.0.20.drv-0/b/dotnet-8.0.120/src/runtime/artifacts/source-build/self/src/src/coreclr/runtime.proj(94,5): error MSB3073: The command ""/nix/var/nix/builds/nix-build-dotnet-stage0-vmr-8.0.20.drv-0/b/dotnet-8.0.120/src/runtime/artifacts/source-build/self/src/src/coreclr/build-runtime.sh" -arm64 -release -ci -portablebuild=false -keepnativesymbols -os osx -outputrid osx-arm64" exited with code 2.
       >         3 Warning(s)
       >         1 Error(s)
       >
       >     Time Elapsed 00:03:43.86
       >     Build failed with exit code 1. Check errors above.
       >   /nix/var/nix/builds/nix-build-dotnet-stage0-vmr-8.0.20.drv-0/b/dotnet-8.0.120/artifacts/source-built-sdks/Microsoft.DotNet.Arcade.Sdk/tools/SourceBuild/SourceBuildArcadeBuild.targets(207,5): error MSB3073: The command "./build.sh  --arch arm64 --configuration Release --allconfigurations --verbosity minimal --nodereuse false --warnAsError false --outputrid osx-arm64 /p:PackageOS=osx /p:ToolsOS=osx /p:AdditionalRuntimeIdentifierParent=osx /p:ArcadeBuildFromSource=true /p:OfficialBuildId=20250819.14 /p:ContinuousIntegrationBuild=true /p:ArcadeInnerBuildFromSource=true /p:DotNetBuildFromSource=true /p:RepoRoot=/nix/var/nix/builds/nix-build-dotnet-stage0-vmr-8.0.20.drv-0/b/dotnet-8.0.120/src/runtime/artifacts/source-build/self/src/ /p:ArtifactsDir=/nix/var/nix/builds/nix-build-dotnet-stage0-vmr-8.0.20.drv-0/b/dotnet-8.0.120/src/runtime/artifacts/source-build/self/src/artifacts/ /bl:/nix/var/nix/builds/nix-build-dotnet-stage0-vmr-8.0.20.drv-0/b/dotnet-8.0.120/src/runtime/artifacts/source-build/self/src/artifacts/sourcebuild.binlog /p:ContinuousIntegrationBuild=true /p:SourceBuildOutputDir=/nix/var/nix/builds/nix-build-dotnet-stage0-vmr-8.0.20.drv-0/b/dotnet-8.0.120/src/runtime/artifacts/source-build/ /p:SourceBuiltBlobFeedDir= /p:DotNetBuildOffline=true /p:DotNetPackageVersionPropsPath=/nix/var/nix/builds/nix-build-dotnet-stage0-vmr-8.0.20.drv-0/b/dotnet-8.0.120/artifacts/obj/arm64/Release/PackageVersions.runtime.props /p:FullAssemblySigningSupported=false" exited with code 1. [/nix/var/nix/builds/nix-build-dotnet-stage0-vmr-8.0.20.drv-0/b/dotnet-8.0.120/artifacts/source-built-sdks/Microsoft.DotNet.Arcade.Sdk/tools/Build.proj]
       >   ##vso[task.logissue type=error;sourcepath=/nix/var/nix/builds/nix-build-dotnet-stage0-vmr-8.0.20.drv-0/b/dotnet-8.0.120/artifacts/source-built-sdks/Microsoft.DotNet.Arcade.Sdk/tools/SourceBuild/SourceBuildArcadeBuild.targets;linenumber=207;columnnumber=5;code=MSB3073;]The command "./build.sh  --arch arm64 --configuration Release --allconfigurations --verbosity minimal --nodereuse false --warnAsError false --outputrid osx-arm64 /p:PackageOS=osx /p:ToolsOS=osx /p:AdditionalRuntimeIdentifierParent=osx /p:ArcadeBuildFromSource=true /p:OfficialBuildId=20250819.14 /p:ContinuousIntegrationBuild=true /p:ArcadeInnerBuildFromSource=true /p:DotNetBuildFromSource=true /p:RepoRoot=/nix/var/nix/builds/nix-build-dotnet-stage0-vmr-8.0.20.drv-0/b/dotnet-8.0.120/src/runtime/artifacts/source-build/self/src/ /p:ArtifactsDir=/nix/var/nix/builds/nix-build-dotnet-stage0-vmr-8.0.20.drv-0/b/dotnet-8.0.120/src/runtime/artifacts/source-build/self/src/artifacts/ /bl:/nix/var/nix/builds/nix-build-dotnet-stage0-vmr-8.0.20.drv-0/b/dotnet-8.0.120/src/runtime/artifacts/source-build/self/src/artifacts/sourcebuild.binlog /p:ContinuousIntegrationBuild=true /p:SourceBuildOutputDir=/nix/var/nix/builds/nix-build-dotnet-stage0-vmr-8.0.20.drv-0/b/dotnet-8.0.120/src/runtime/artifacts/source-build/ /p:SourceBuiltBlobFeedDir= /p:DotNetBuildOffline=true /p:DotNetPackageVersionPropsPath=/nix/var/nix/builds/nix-build-dotnet-stage0-vmr-8.0.20.drv-0/b/dotnet-8.0.120/artifacts/obj/arm64/Release/PackageVersions.runtime.props /p:FullAssemblySigningSupported=false" exited with code 1.
       >
       >   Build FAILED.
       >
       >   /nix/var/nix/builds/nix-build-dotnet-stage0-vmr-8.0.20.drv-0/b/dotnet-8.0.120/artifacts/source-built-sdks/Microsoft.DotNet.Arcade.Sdk/tools/SourceBuild/SourceBuildArcadeBuild.targets(207,5): error MSB3073: The command "./build.sh  --arch arm64 --configuration Release --allconfigurations --verbosity minimal --nodereuse false --warnAsError false --outputrid osx-arm64 /p:PackageOS=osx /p:ToolsOS=osx /p:AdditionalRuntimeIdentifierParent=osx /p:ArcadeBuildFromSource=true /p:OfficialBuildId=20250819.14 /p:ContinuousIntegrationBuild=true /p:ArcadeInnerBuildFromSource=true /p:DotNetBuildFromSource=true /p:RepoRoot=/nix/var/nix/builds/nix-build-dotnet-stage0-vmr-8.0.20.drv-0/b/dotnet-8.0.120/src/runtime/artifacts/source-build/self/src/ /p:ArtifactsDir=/nix/var/nix/builds/nix-build-dotnet-stage0-vmr-8.0.20.drv-0/b/dotnet-8.0.120/src/runtime/artifacts/source-build/self/src/artifacts/ /bl:/nix/var/nix/builds/nix-build-dotnet-stage0-vmr-8.0.20.drv-0/b/dotnet-8.0.120/src/runtime/artifacts/source-build/self/src/artifacts/sourcebuild.binlog /p:ContinuousIntegrationBuild=true /p:SourceBuildOutputDir=/nix/var/nix/builds/nix-build-dotnet-stage0-vmr-8.0.20.drv-0/b/dotnet-8.0.120/src/runtime/artifacts/source-build/ /p:SourceBuiltBlobFeedDir= /p:DotNetBuildOffline=true /p:DotNetPackageVersionPropsPath=/nix/var/nix/builds/nix-build-dotnet-stage0-vmr-8.0.20.drv-0/b/dotnet-8.0.120/artifacts/obj/arm64/Release/PackageVersions.runtime.props /p:FullAssemblySigningSupported=false" exited with code 1. [/nix/var/nix/builds/nix-build-dotnet-stage0-vmr-8.0.20.drv-0/b/dotnet-8.0.120/artifacts/source-built-sdks/Microsoft.DotNet.Arcade.Sdk/tools/Build.proj]
       >       0 Warning(s)
       >       1 Error(s)
       >
       >   Time Elapsed 00:03:57.14
       >   Build failed with exit code 1. Check errors above.
       >
       >   'runtime' failed during build.
       >   See '/nix/var/nix/builds/nix-build-dotnet-stage0-vmr-8.0.20.drv-0/b/dotnet-8.0.120/artifacts/logs/runtime.log' for more information.
       >   'dotnet' failed during build.
       For full logs, run 'nix log /nix/store/n6azv6a3ih408illpw6b04vw792ha6k7-dotnet-stage0-vmr-8.0.20.drv'.
```

### Additional context

It doesn't want to show me the full log for some reason.

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.1.0, macOS 26.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: aarch64-darwin
Additional system types: 
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /Users/myuser/.config/nix/nix.conf:/Users/myuser/.nix-profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/myuser/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/53a3l0dbingi2ki7680fqpxg13r172gz-lix-2.93.3/share`
 - nixpkgs: `/nix/store/4bbp4y6fqd5jm3904hklvn9myjqbim2b-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/450126
