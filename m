From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swift: fix linux build
Date: Tue, 10 Feb 2026 13:02:36 +0000
Message-ID: <485380.c3877468738@nixpkgs.nixlore.dev>
In-Reply-To: <485380@nixpkgs.nixlore.dev>
References: <485380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485380#issuecomment-3877468738
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 485380`
Commit: `4e0b6810cad9b5babf23c43264015c46cf99a419`

---
### `aarch64-darwin`

  :fast_forward: 5 packages marked as broken and skipped:

- avalonia
- certdump
- kryptor
- mpc-qt
- pablodraw

  :x: 24 packages failed to build:

- changedetection-io
- changedetection-io.dist
- discordchatexporter-cli
- github-runner
- godot-mono
- godot-mono.man
- godotPackages_4_5.godot-mono
- godotPackages_4_5.godot-mono.man
- jellyfin-mpv-shim
- jellyfin-mpv-shim.dist
- knossosnet
- libation
- marksman
- mov-cli
- mov-cli.dist
- python313Packages.clr-loader
- python313Packages.clr-loader.dist
- python314Packages.clr-loader
- python314Packages.clr-loader.dist
- radarr
- sbom-tool
- sonarr
- switchfin
- tests.dotnet.final-attrs.override-modifies-output

  :white_check_mark: 263 packages built:

- age-plugin-se
- airdrop-cli
- ani-cli
- anki
- anki.doc
- anki.lib
- anki.man
- archisteamfarm
- assetripper
- autoPatchcilHook
- autokbisw
- avalonia-ilspy
- azure-artifacts-credprovider
- azure-functions-core-tools
- bicep
- bicep-lsp
- bilibili-tui
- binary-object-scanner
- blendfarm
- bms-to-osu
- boogie
- btcpayserver
- btcpayserver-altcoins
- ciderpress2
- clps2c-compiler
- cplay-ng
- cplay-ng.dist
- csharpier
- csharprepl
- curseradio
- curseradio.dist
- cyclonedx-cli
- dafny
- dark-mode-notify
- dependency-track
- depotdownloader
- desktoppr
- dmlive
- docfx
- dockutil
- dotnet-aspnetcore
- dotnet-aspnetcore.man
- dotnet-aspnetcore_10
- dotnet-aspnetcore_10.man
- dotnet-aspnetcore_9
- dotnet-aspnetcore_9.man
- dotnet-ef
- dotnet-outdated
- dotnet-repl
- dotnet-runtime
- dotnet-runtime.man
- dotnet-runtime_10
- dotnet-runtime_10.man
- dotnet-runtime_9
- dotnet-runtime_9.man
- dotnet-sdk
- dotnet-sdk_10 (dotnetCorePackages.dotnet_10.sdk)
- dotnet-sdk_10.man (dotnetCorePackages.dotnet_10.sdk.man)
- dotnet-sdk_9
- dotnetCorePackages.dotnet_10.packages.Microsoft-AspNetCore-App-Ref
- dotnetCorePackages.dotnet_10.packages.Microsoft-AspNetCore-App-Runtime-osx-arm64
- dotnetCorePackages.dotnet_10.packages.Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_10.packages.Microsoft-NET-ILLink-Tasks
- dotnetCorePackages.dotnet_10.packages.Microsoft-NETCore-App-Crossgen2-osx-arm64
- dotnetCorePackages.dotnet_10.packages.Microsoft-NETCore-App-Host-osx-arm64
- dotnetCorePackages.dotnet_10.packages.Microsoft-NETCore-App-Ref
- dotnetCorePackages.dotnet_10.packages.Microsoft-NETCore-App-Runtime-NativeAOT-osx-arm64
- dotnetCorePackages.dotnet_10.packages.Microsoft-NETCore-App-Runtime-osx-arm64
- dotnetCorePackages.dotnet_10.packages.Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_10.packages.runtime-osx-arm64-Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_10.packages.runtime-osx-arm64-Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_10.vmr
- dotnetCorePackages.dotnet_10.vmr.man
- dotnetCorePackages.dotnet_8.packages.Microsoft-AspNetCore-App-Ref
- dotnetCorePackages.dotnet_8.packages.Microsoft-AspNetCore-App-Runtime-osx-arm64
- dotnetCorePackages.dotnet_8.packages.Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_8.packages.Microsoft-NET-ILLink-Tasks
- dotnetCorePackages.dotnet_8.packages.Microsoft-NETCore-App-Crossgen2-osx-arm64
- dotnetCorePackages.dotnet_8.packages.Microsoft-NETCore-App-Host-osx-arm64
- dotnetCorePackages.dotnet_8.packages.Microsoft-NETCore-App-Ref
- dotnetCorePackages.dotnet_8.packages.Microsoft-NETCore-App-Runtime-osx-arm64
- dotnetCorePackages.dotnet_8.packages.Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_8.packages.Microsoft-NETCore-DotNetHost
- dotnetCorePackages.dotnet_8.packages.Microsoft-NETCore-DotNetHostPolicy
- dotnetCorePackages.dotnet_8.packages.Microsoft-NETCore-DotNetHostResolver
- dotnetCorePackages.dotnet_8.packages.runtime-osx-arm64-Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_8.packages.runtime-osx-arm64-Microsoft-NETCore-DotNetHost
- dotnetCorePackages.dotnet_8.packages.runtime-osx-arm64-Microsoft-NETCore-DotNetHostPolicy
- dotnetCorePackages.dotnet_8.packages.runtime-osx-arm64-Microsoft-NETCore-DotNetHostResolver
- dotnetCorePackages.sdk_8_0_1xx (dotnetCorePackages.dotnet_8.sdk)
- dotnetCorePackages.sdk_8_0_1xx.man (dotnetCorePackages.dotnet_8.sdk.man)
- dotnetCorePackages.dotnet_8.vmr
- dotnetCorePackages.dotnet_8.vmr.man
- dotnetCorePackages.dotnet_9.packages.Microsoft-AspNetCore-App-Ref
- dotnetCorePackages.dotnet_9.packages.Microsoft-AspNetCore-App-Runtime-osx-arm64
- dotnetCorePackages.dotnet_9.packages.Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_9.packages.Microsoft-NET-ILLink-Tasks
- dotnetCorePackages.dotnet_9.packages.Microsoft-NETCore-App-Crossgen2-osx-arm64
- dotnetCorePackages.dotnet_9.packages.Microsoft-NETCore-App-Host-osx-arm64
- dotnetCorePackages.dotnet_9.packages.Microsoft-NETCore-App-Ref
- dotnetCorePackages.dotnet_9.packages.Microsoft-NETCore-App-Runtime-osx-arm64
- dotnetCorePackages.dotnet_9.packages.Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_9.packages.runtime-osx-arm64-Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_9.packages.runtime-osx-arm64-Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.sdk_9_0_1xx (dotnetCorePackages.dotnet_9.sdk)
- dotnetCorePackages.sdk_9_0_1xx.man (dotnetCorePackages.dotnet_9.sdk.man)
- dotnetCorePackages.dotnet_9.vmr
- dotnetCorePackages.dotnet_9.vmr.man
- dra-cla
- duplicati
- ersatztv
- famistudio
- fantomas
- feishin
- ff2mpv
- ff2mpv-go
- formula
- fsautocomplete
- garnet
- gh-gei
- git-credential-manager
- gonic
- gophertube
- gtk-pipe-viewer
- gtk-pipe-viewer.devdoc
- hydrus
- hydrus.doc
- ilspycmd
- imewlconverter
- immichframe
- invidtui
- jackett
- jellyfin
- jellyfin-desktop
- jellyfin-tui
- jellytui
- jj-pre-push
- jj-pre-push.dist
- juniper
- ki
- ki.dist
- liborbispkg-pkgtool
- lidarr
- luarenamer
- lubelogger
- macism
- mesen
- mnemosyne
- mnemosyne.dist
- mpv
- mpv-unwrapped
- mpv-unwrapped.dev
- mpv-unwrapped.doc
- mpv-unwrapped.man
- msbuild
- msbuild-structured-log-viewer
- msgraph-cli
- n-m3u8dl-re
- nbxplorer
- needle
- netcoredbg
- nixpkgs-manual
- obj2tiles
- omnisharp-roslyn
- openutau
- openwith
- ostui
- pam-watchid
- patchcil
- pipe-viewer
- pipe-viewer.devdoc
- pre-commit
- pre-commit.dist
- previewqt
- protoc-gen-swift
- prowlarr
- ps2patchelf
- python313Packages.mpv
- python313Packages.mpv.dist
- python313Packages.pyppeteer-ng
- python313Packages.pyppeteer-ng.dist
- python313Packages.reflex
- python313Packages.reflex-chakra
- python313Packages.reflex-chakra.dist
- python313Packages.reflex.dist
- python314Packages.mpv
- python314Packages.mpv.dist
- python314Packages.pyppeteer-ng
- python314Packages.pyppeteer-ng.dist
- python314Packages.reflex
- python314Packages.reflex-chakra
- python314Packages.reflex-chakra.dist
- python314Packages.reflex.dist
- radio-cli
- recyclarr
- rockstarlang
- roslyn
- roslyn-ls
- ryubing
- rzls
- sentry-cli
- seq-cli
- shoko
- skeditor
- slsk-batchdl
- smtp4dev
- somafm-cli
- sourcegit
- sourcekit-lsp
- spotlight-downloader
- steam-lancache-prefill
- subtitleedit
- supersonic
- swift
- swift-format
- swift.man
- swiftPackages.XCTest
- swiftPackages.swift-docc
- swiftPackages.swift-driver
- swiftPackages.swift-unwrapped
- swiftPackages.swift-unwrapped.dev
- swiftPackages.swift-unwrapped.doc
- swiftPackages.swift-unwrapped.lib
- swiftPackages.swift-unwrapped.man
- swiftPackages.swiftNoSwiftDriver
- swiftPackages.swiftNoSwiftDriver.man
- swiftPackages.swiftpm
- swiftformat
- termusic
- tests.dotnet.final-attrs.check-output
- tests.dotnet.final-attrs.output-matches-const
- tests.dotnet.final-attrs.override-has-no-effect
- tests.dotnet.nuget-deps.derivation
- tests.dotnet.nuget-deps.json-file
- tests.dotnet.nuget-deps.list
- tests.dotnet.nuget-deps.nix-file
- tests.dotnet.nuget-deps.null
- tests.dotnet.project-references
- tests.dotnet.structured-attrs.check-output
- tests.dotnet.structured-attrs.no-structured-attrs
- tests.dotnet.use-dotnet-from-env.fallback
- tests.dotnet.use-dotnet-from-env.use-dotnet-path-env
- tests.dotnet.use-dotnet-from-env.use-dotnet-root-env
- tests.dotnet.use-dotnet-from-env.without-fallback
- tests.writers.simple.fsharpNoNugetDeps
- tkmm
- tomato-c
- tone
- torrentstream
- tt-smi
- tt-smi.dist
- upgrade-assistant
- vrcadvert
- vscode-extensions.ms-azuretools.vscode-bicep
- whisparr
- wiseunpacker
- wtwitch
- xcodegen
- xcodes
- yafc-ce
- youtube-tui
- ytfzf
- ytui-music

---

Error logs: `aarch64-darwin`

discordchatexporter-cli
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Executing dotnetConfigureHook
  Determining projects to restore...
  Restored /nix/var/nix/builds/nix-37498-1877657842/source/DiscordChatExporter.Core/DiscordChatExporter.Core.csproj (in 126 ms).
  Restored /nix/var/nix/builds/nix-37498-1877657842/source/DiscordChatExporter.Cli/DiscordChatExporter.Cli.csproj (in 126 ms).
Finished dotnetConfigureHook
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing dotnetBuildHook
/nix/store/hjs4md0rwiv1fyy4ra651m839hafn7vd-dotnet-sdk-8.0.417/share/dotnet/sdk/8.0.417/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.RuntimeIdentifierInference.targets(198,38): error MSB4184: The expression &quot;[MSBuild]::VersionLessThan(&#x27;&#x27;, 6.0)&quot; cannot be evaluated. Version string was not in a correct format. [/nix/var/nix/builds/nix-37498-1877657842/source/DiscordChatExporter.Core/DiscordChatExporter.Core.csproj]

Build FAILED.

/nix/store/hjs4md0rwiv1fyy4ra651m839hafn7vd-dotnet-sdk-8.0.417/share/dotnet/sdk/8.0.417/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.RuntimeIdentifierInference.targets(198,38): error MSB4184: The expression &quot;[MSBuild]::VersionLessThan(&#x27;&#x27;, 6.0)&quot; cannot be evaluated. Version string was not in a correct format. [/nix/var/nix/builds/nix-37498-1877657842/source/DiscordChatExporter.Core/DiscordChatExporter.Core.csproj]
    0 Warning(s)
    1 Error(s)

Time Elapsed 00:00:00.51</pre>

github-runner
<pre>/nix/store/hjs4md0rwiv1fyy4ra651m839hafn7vd-dotnet-sdk-8.0.417/share/dotnet/sdk/8.0.417/Sdks/Microsoft.NET.Sdk/targets/Microsoft.PackageDependencyResolution.targets(266,5): warning NETSDK1188: Package Microsoft.TestPlatform.TestHost 17.14.1 has a resource with the locale &#x27;zh-hant&#x27;. This locale is not recognized by .NET. Consider notifying the package author that it appears to be using an invalid locale. [/nix/var/nix/builds/nix-37498-1877657865/src/src/Test/Test.csproj]
/nix/store/hjs4md0rwiv1fyy4ra651m839hafn7vd-dotnet-sdk-8.0.417/share/dotnet/sdk/8.0.417/Sdks/Microsoft.NET.Sdk/targets/Microsoft.PackageDependencyResolution.targets(266,5): warning NETSDK1188: Package Microsoft.TestPlatform.TestHost 17.14.1 has a resource with the locale &#x27;zh-hant&#x27;. This locale is not recognized by .NET. Consider notifying the package author that it appears to be using an invalid locale. [/nix/var/nix/builds/nix-37498-1877657865/src/src/Test/Test.csproj]
/nix/store/hjs4md0rwiv1fyy4ra651m839hafn7vd-dotnet-sdk-8.0.417/share/dotnet/sdk/8.0.417/Sdks/Microsoft.NET.Sdk/targets/Microsoft.PackageDependencyResolution.targets(266,5): warning NETSDK1188: Package Microsoft.TestPlatform.TestHost 17.14.1 has a resource with the locale &#x27;zh-hant&#x27;. This locale is not recognized by .NET. Consider notifying the package author that it appears to be using an invalid locale. [/nix/var/nix/builds/nix-37498-1877657865/src/src/Test/Test.csproj]
    65 Warning(s)
    0 Error(s)

Time Elapsed 00:00:01.43
Finished dotnetBuildHook
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
Executing dotnetCheckHook
==Test run for /nix/var/nix/builds/nix-37498-1877657865/src/src/Test/bin/Release/net8.0/osx-arm64/Test.dll (.NETCoreApp,Version=v8.0)
=VSTest version 17.11.1 (arm64)

Starting test execution, please wait...
A total of 1 test files matched the specified pattern.
vstest.console process failed to connect to testhost process after 90 seconds. This may occur due to machine slowness, please set environment variable VSTEST_CONNECTION_TIMEOUT to increase timeout.
=
Test Run Aborted.
=</pre>

knossosnet
<pre>/nix/store/hjs4md0rwiv1fyy4ra651m839hafn7vd-dotnet-sdk-8.0.417/share/dotnet/sdk/8.0.417/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018:    at Microsoft.Build.BackEnd.TaskExecutionHost.Execute() [/nix/var/nix/builds/nix-37498-1877657873/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
/nix/store/hjs4md0rwiv1fyy4ra651m839hafn7vd-dotnet-sdk-8.0.417/share/dotnet/sdk/8.0.417/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018:    at Microsoft.Build.BackEnd.TaskBuilder.ExecuteInstantiatedTask(TaskExecutionHost taskExecutionHost, TaskLoggingContext taskLoggingContext, TaskHost taskHost, ItemBucket bucket, TaskExecutionMode howToExecuteTask) [/nix/var/nix/builds/nix-37498-1877657873/source/IonKiwi.lz4/IonKiwi.lz4.csproj]

Build FAILED.

/nix/store/hjs4md0rwiv1fyy4ra651m839hafn7vd-dotnet-sdk-8.0.417/share/dotnet/sdk/8.0.417/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018: The &quot;GenerateDepsFile&quot; task failed unexpectedly. [/nix/var/nix/builds/nix-37498-1877657873/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
/nix/store/hjs4md0rwiv1fyy4ra651m839hafn7vd-dotnet-sdk-8.0.417/share/dotnet/sdk/8.0.417/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018: System.IO.IOException: The process cannot access the file &#x27;/nix/var/nix/builds/nix-37498-1877657873/source/IonKiwi.lz4/bin/Release/net8.0/IonKiwi.lz4.deps.json&#x27; because it is being used by another process. [/nix/var/nix/builds/nix-37498-1877657873/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
/nix/store/hjs4md0rwiv1fyy4ra651m839hafn7vd-dotnet-sdk-8.0.417/share/dotnet/sdk/8.0.417/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018:    at Microsoft.Win32.SafeHandles.SafeFileHandle.Init(String path, FileMode mode, FileAccess access, FileShare share, FileOptions options, Int64 preallocationSize, Int64&amp; fileLength, UnixFileMode&amp; filePermissions) [/nix/var/nix/builds/nix-37498-1877657873/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
/nix/store/hjs4md0rwiv1fyy4ra651m839hafn7vd-dotnet-sdk-8.0.417/share/dotnet/sdk/8.0.417/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018:    at Microsoft.Win32.SafeHandles.SafeFileHandle.Open(String fullPath, FileMode mode, FileAccess access, FileShare share, FileOptions options, Int64 preallocationSize, UnixFileMode openPermissions, Int64&amp; fileLength, UnixFileMode&amp; filePermissions, Boolean failForSymlink, Boolean&amp; wasSymlink, Func`4 createOpenException) [/nix/var/nix/builds/nix-37498-1877657873/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
/nix/store/hjs4md0rwiv1fyy4ra651m839hafn7vd-dotnet-sdk-8.0.417/share/dotnet/sdk/8.0.417/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018:    at System.IO.Strategies.OSFileStreamStrategy..ctor(String path, FileMode mode, FileAccess access, FileShare share, FileOptions options, Int64 preallocationSize, Nullable`1 unixCreateMode) [/nix/var/nix/builds/nix-37498-1877657873/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
/nix/store/hjs4md0rwiv1fyy4ra651m839hafn7vd-dotnet-sdk-8.0.417/share/dotnet/sdk/8.0.417/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018:    at System.IO.FileStream..ctor(String path, FileMode mode, FileAccess access, FileShare share, Int32 bufferSize, FileOptions options, Int64 preallocationSize) [/nix/var/nix/builds/nix-37498-1877657873/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
/nix/store/hjs4md0rwiv1fyy4ra651m839hafn7vd-dotnet-sdk-8.0.417/share/dotnet/sdk/8.0.417/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018:    at System.IO.File.Create(String path) [/nix/var/nix/builds/nix-37498-1877657873/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
/nix/store/hjs4md0rwiv1fyy4ra651m839hafn7vd-dotnet-sdk-8.0.417/share/dotnet/sdk/8.0.417/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018:    at Microsoft.NET.Build.Tasks.GenerateDepsFile.WriteDepsFile(String depsFilePath) [/nix/var/nix/builds/nix-37498-1877657873/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
/nix/store/hjs4md0rwiv1fyy4ra651m839hafn7vd-dotnet-sdk-8.0.417/share/dotnet/sdk/8.0.417/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018:    at Microsoft.NET.Build.Tasks.TaskBase.Execute() [/nix/var/nix/builds/nix-37498-1877657873/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
/nix/store/hjs4md0rwiv1fyy4ra651m839hafn7vd-dotnet-sdk-8.0.417/share/dotnet/sdk/8.0.417/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018:    at Microsoft.Build.BackEnd.TaskExecutionHost.Execute() [/nix/var/nix/builds/nix-37498-1877657873/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
/nix/store/hjs4md0rwiv1fyy4ra651m839hafn7vd-dotnet-sdk-8.0.417/share/dotnet/sdk/8.0.417/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018:    at Microsoft.Build.BackEnd.TaskBuilder.ExecuteInstantiatedTask(TaskExecutionHost taskExecutionHost, TaskLoggingContext taskLoggingContext, TaskHost taskHost, ItemBucket bucket, TaskExecutionMode howToExecuteTask) [/nix/var/nix/builds/nix-37498-1877657873/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
    0 Warning(s)
    1 Error(s)

Time Elapsed 00:00:01.35</pre>

libation
<pre>/nix/var/nix/builds/nix-37498-1877657804/nuget.0MJvnY/fallback/microsoft.sourcelink.common/10.0.102/build/Microsoft.SourceLink.Common.targets(56,5): warning : Source control information is not available - the generated source link is empty. [/nix/var/nix/builds/nix-37498-1877657804/source/Source/LibationUiBase/LibationUiBase.csproj]
/nix/var/nix/builds/nix-37498-1877657804/nuget.0MJvnY/fallback/microsoft.build.tasks.git/10.0.102/build/Microsoft.Build.Tasks.Git.targets(25,5): warning : Unable to locate repository with working directory that contains directory &#x27;/nix/var/nix/builds/nix-37498-1877657804/source/Source/LibationAvalonia&#x27;. [/nix/var/nix/builds/nix-37498-1877657804/source/Source/LibationAvalonia/LibationAvalonia.csproj]
/nix/var/nix/builds/nix-37498-1877657804/nuget.0MJvnY/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018: The &quot;AvaloniaStatsTask&quot; task failed unexpectedly. [/nix/var/nix/builds/nix-37498-1877657804/source/Source/LibationAvalonia/LibationAvalonia.csproj]
/nix/var/nix/builds/nix-37498-1877657804/nuget.0MJvnY/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018: System.UnauthorizedAccessException: Access to the path &#x27;/var/empty/Library&#x27; is denied. [/nix/var/nix/builds/nix-37498-1877657804/source/Source/LibationAvalonia/LibationAvalonia.csproj]
/nix/var/nix/builds/nix-37498-1877657804/nuget.0MJvnY/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:  ---&gt; System.IO.IOException: Operation not permitted [/nix/var/nix/builds/nix-37498-1877657804/source/Source/LibationAvalonia/LibationAvalonia.csproj]
/nix/var/nix/builds/nix-37498-1877657804/nuget.0MJvnY/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    --- End of inner exception stack trace --- [/nix/var/nix/builds/nix-37498-1877657804/source/Source/LibationAvalonia/LibationAvalonia.csproj]
/nix/var/nix/builds/nix-37498-1877657804/nuget.0MJvnY/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at System.IO.FileSystem.CreateParentsAndDirectory(String fullPath, UnixFileMode unixCreateMode) [/nix/var/nix/builds/nix-37498-1877657804/source/Source/LibationAvalonia/LibationAvalonia.csproj]
/nix/var/nix/builds/nix-37498-1877657804/nuget.0MJvnY/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at System.IO.FileSystem.CreateDirectory(String fullPath, UnixFileMode unixCreateMode) [/nix/var/nix/builds/nix-37498-1877657804/source/Source/LibationAvalonia/LibationAvalonia.csproj]
/nix/var/nix/builds/nix-37498-1877657804/nuget.0MJvnY/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at System.IO.Directory.CreateDirectory(String path) [/nix/var/nix/builds/nix-37498-1877657804/source/Source/LibationAvalonia/LibationAvalonia.csproj]
/nix/var/nix/builds/nix-37498-1877657804/nuget.0MJvnY/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at System.Environment.GetFolderPathCore(SpecialFolder folder, SpecialFolderOption option) [/nix/var/nix/builds/nix-37498-1877657804/source/Source/LibationAvalonia/LibationAvalonia.csproj]
/nix/var/nix/builds/nix-37498-1877657804/nuget.0MJvnY/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at Avalonia.Telemetry.Common.get_AppDataFolder() [/nix/var/nix/builds/nix-37498-1877657804/source/Source/LibationAvalonia/LibationAvalonia.csproj]
/nix/var/nix/builds/nix-37498-1877657804/nuget.0MJvnY/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at Avalonia.Telemetry.Common.get_ExceptionsLogPath() [/nix/var/nix/builds/nix-37498-1877657804/source/Source/LibationAvalonia/LibationAvalonia.csproj]
/nix/var/nix/builds/nix-37498-1877657804/nuget.0MJvnY/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at Avalonia.Telemetry.Logger.LogException(Exception exception, String message) [/nix/var/nix/builds/nix-37498-1877657804/source/Source/LibationAvalonia/LibationAvalonia.csproj]
/nix/var/nix/builds/nix-37498-1877657804/nuget.0MJvnY/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at Avalonia.Telemetry.AvaloniaStatsTask.Execute() [/nix/var/nix/builds/nix-37498-1877657804/source/Source/LibationAvalonia/LibationAvalonia.csproj]
/nix/var/nix/builds/nix-37498-1877657804/nuget.0MJvnY/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at Microsoft.Build.BackEnd.TaskExecutionHost.Execute() [/nix/var/nix/builds/nix-37498-1877657804/source/Source/LibationAvalonia/LibationAvalonia.csproj]
/nix/var/nix/builds/nix-37498-1877657804/nuget.0MJvnY/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at Microsoft.Build.BackEnd.TaskBuilder.ExecuteInstantiatedTask(TaskExecutionHost taskExecutionHost, TaskLoggingContext taskLoggingContext, TaskHost taskHost, ItemBucket bucket, TaskExecutionMode howToExecuteTask) [/nix/var/nix/builds/nix-37498-1877657804/source/Source/LibationAvalonia/LibationAvalonia.csproj]
    25 Warning(s)
    1 Error(s)

Time Elapsed 00:00:03.81</pre>

marksman
<pre>  Marksman -&gt; /nix/var/nix/builds/nix-37498-1877657757/source/Marksman/bin/Release/net9.0/osx-arm64/marksman.dll
  Tests -&gt; /nix/var/nix/builds/nix-37498-1877657757/source/Tests/bin/Release/net9.0/osx-arm64/Tests.dll

Build succeeded.
    0 Warning(s)
    0 Error(s)

Time Elapsed 00:00:04.36
Finished dotnetBuildHook
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
Executing dotnetCheckHook
Test run for /nix/var/nix/builds/nix-37498-1877657757/source/Tests/bin/Release/net9.0/osx-arm64/Tests.dll (.NETCoreApp,Version=v9.0)
VSTest version 17.12.0 (arm64)

Starting test execution, please wait...
A total of 1 test files matched the specified pattern.
vstest.console process failed to connect to testhost process after 90 seconds. This may occur due to machine slowness, please set environment variable VSTEST_CONNECTION_TIMEOUT to increase timeout.

Test Run Aborted.</pre>

python313Packages.clr-loader
<pre>/nix/store/qzgxkh5rnlswnj5ywhag0djwvn83kr3r-python3-3.13.11/lib/python3.13/multiprocessing/popen_spawn_posix.py:32: in __init__
    super().__init__(process_obj)
/nix/store/qzgxkh5rnlswnj5ywhag0djwvn83kr3r-python3-3.13.11/lib/python3.13/multiprocessing/popen_fork.py:20: in __init__
    self._launch(process_obj)
/nix/store/qzgxkh5rnlswnj5ywhag0djwvn83kr3r-python3-3.13.11/lib/python3.13/multiprocessing/popen_spawn_posix.py:47: in _launch
    reduction.dump(process_obj, fp)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

obj = &lt;SpawnProcess name=&#x27;SpawnProcess-1&#x27; parent=34551 initial&gt;
file = &lt;_io.BytesIO object at 0x10620f7e0&gt;, protocol = None

    def dump(obj, file, protocol=None):
        &#x27;&#x27;&#x27;Replacement for pickle.dump() using ForkingPickler.&#x27;&#x27;&#x27;
&gt;       ForkingPickler(file, protocol).dump(obj)
E       _pickle.PicklingError: Can&#x27;t pickle &lt;function example_netstandard at 0x105e3bb00&gt;: it&#x27;s not the same object as test_common.example_netstandard

/nix/store/qzgxkh5rnlswnj5ywhag0djwvn83kr3r-python3-3.13.11/lib/python3.13/multiprocessing/reduction.py:60: PicklingError
=========================== short test summary info ============================
FAILED tests/test_common.py::test_coreclr_properties - _pickle.PicklingError: Can&#x27;t pickle &lt;function example_netstandard at 0x105e...
============= 1 failed, 2 passed, 3 skipped, 4 deselected in 3.00s =============</pre>

python314Packages.clr-loader
<pre>
obj = &lt;SpawnProcess name=&#x27;SpawnProcess-1&#x27; parent=36745 initial&gt;
file = &lt;_io.BytesIO object at 0x10505d030&gt;, protocol = None

    def dump(obj, file, protocol=None):
        &#x27;&#x27;&#x27;Replacement for pickle.dump() using ForkingPickler.&#x27;&#x27;&#x27;
&gt;       ForkingPickler(file, protocol).dump(obj)
E       _pickle.PicklingError: Can&#x27;t pickle &lt;function example_netstandard at 0x104e6fb60&gt;: it&#x27;s not the same object as test_common.example_netstandard
E       when serializing dict item &#x27;_fixture_function&#x27;
E       when serializing _pytest.fixtures.FixtureFunctionDefinition state
E       when serializing _pytest.fixtures.FixtureFunctionDefinition object
E       when serializing tuple item 0
E       when serializing dict item &#x27;_args&#x27;
E       when serializing multiprocessing.context.SpawnProcess state
E       when serializing multiprocessing.context.SpawnProcess object

/nix/store/8bwmgvfcyys3kfia055ih7gask3fid7s-python3-3.14.2/lib/python3.14/multiprocessing/reduction.py:60: PicklingError
=========================== short test summary info ============================
FAILED tests/test_common.py::test_coreclr_properties - _pickle.PicklingError: Can&#x27;t pickle &lt;function example_netstandard at 0x104e...
============= 1 failed, 2 passed, 3 skipped, 4 deselected in 3.02s =============</pre>

radarr
<pre>        modules by path ./frontend/src/Styles/Variables/*.js 1.52 KiB 2 modules
      + 5 modules
    + 7 modules
  css modules 230 KiB 420 modules
webpack 5.95.0 compiled successfully in 51279 ms
✨  Done in 52.61s.
Finished dotnetBuildHook
buildPhase completed in 1 minutes 46 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
Executing dotnetCheckHook
==Test run for /nix/var/nix/builds/nix-37498-1877657893/source-patched/_tests/net8.0/osx-arm64/Radarr.Api.Test.dll (.NETCoreApp,Version=v8.0)
=VSTest version 17.11.1 (arm64)

Starting test execution, please wait...
A total of 1 test files matched the specified pattern.
vstest.console process failed to connect to testhost process after 90 seconds. This may occur due to machine slowness, please set environment variable VSTEST_CONNECTION_TIMEOUT to increase timeout.
=
Test Run Aborted.
=</pre>

sbom-tool
<pre>  Restored /nix/var/nix/builds/nix-37498-1877657898/source/src/Microsoft.Sbom.Extensions/Microsoft.Sbom.Extensions.csproj (in 291 ms).
  Restored /nix/var/nix/builds/nix-37498-1877657898/source/src/Microsoft.Sbom.Contracts/Microsoft.Sbom.Contracts.csproj (in 291 ms).
  Restored /nix/var/nix/builds/nix-37498-1877657898/source/src/Microsoft.Sbom.Parsers.Spdx30SbomParser/Microsoft.Sbom.Parsers.Spdx30SbomParser.csproj (in 291 ms).
  Restored /nix/var/nix/builds/nix-37498-1877657898/source/src/Microsoft.Sbom.Adapters/Microsoft.Sbom.Adapters.csproj (in 300 ms).
  Restored /nix/var/nix/builds/nix-37498-1877657898/source/src/Microsoft.Sbom.Tool/Microsoft.Sbom.Tool.csproj (in 716 ms).
  Restored /nix/var/nix/builds/nix-37498-1877657898/source/src/Microsoft.Sbom.Api/Microsoft.Sbom.Api.csproj (in 721 ms).
  Restored /nix/var/nix/builds/nix-37498-1877657898/source/src/Microsoft.Sbom.Extensions.DependencyInjection/Microsoft.Sbom.Extensions.DependencyInjection.csproj (in 724 ms).
Finished dotnetConfigureHook
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing dotnetBuildHook
==/nix/var/nix/builds/nix-37498-1877657898/source/src/Microsoft.Sbom.Contracts/Contracts/Enums/AlgorithmName.cs(22,34): error IDE0044: Make field readonly (https://learn.microsoft.com/dotnet/fundamentals/code-analysis/style-rules/ide0044) [/nix/var/nix/builds/nix-37498-1877657898/source/src/Microsoft.Sbom.Contracts/Microsoft.Sbom.Contracts.csproj::TargetFramework=net8.0]

Build FAILED.

/nix/var/nix/builds/nix-37498-1877657898/source/src/Microsoft.Sbom.Contracts/Contracts/Enums/AlgorithmName.cs(22,34): error IDE0044: Make field readonly (https://learn.microsoft.com/dotnet/fundamentals/code-analysis/style-rules/ide0044) [/nix/var/nix/builds/nix-37498-1877657898/source/src/Microsoft.Sbom.Contracts/Microsoft.Sbom.Contracts.csproj::TargetFramework=net8.0]
    0 Warning(s)
    1 Error(s)

Time Elapsed 00:00:14.90</pre>

sonarr
<pre>    util (ignored) 15 bytes [built] [code generated]
    util (ignored) 15 bytes [optional] [built] [code generated]
    ./util.inspect (ignored) 15 bytes [built] [code generated]
  css modules 212 KiB 400 modules
webpack 5.95.0 compiled successfully in 27682 ms
✨  Done in 30.54s.
Finished dotnetBuildHook
buildPhase completed in 1 minutes 13 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
Executing dotnetCheckHook
==Test run for /nix/var/nix/builds/nix-37498-1877657906/source-patched/_tests/net8.0/osx-arm64/Sonarr.Api.Test.dll (.NETCoreApp,Version=v8.0)
=VSTest version 17.11.1 (arm64)

Starting test execution, please wait...
A total of 1 test files matched the specified pattern.
vstest.console process failed to connect to testhost process after 90 seconds. This may occur due to machine slowness, please set environment variable VSTEST_CONNECTION_TIMEOUT to increase timeout.
=
Test Run Aborted.
=</pre>

switchfin
<pre>[ 93%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/player_setting.cpp.o
[ 93%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/presenter.cpp.o
[ 94%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/recycling_grid.cpp.o
[ 94%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/recyling_video.cpp.o
[ 95%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/search_list.cpp.o
[ 96%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/selector_cell.cpp.o
[ 96%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/svg_image.cpp.o
[ 97%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/text_box.cpp.o
[ 97%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/video_card.cpp.o
[ 98%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/video_profile.cpp.o
[ 98%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/video_progress_slider.cpp.o
[ 99%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/video_source.cpp.o
[ 99%] Building CXX object CMakeFiles/Switchfin.dir/app/src/view/video_view.cpp.o
Copying OS X content Switchfin.app/Contents/Resources/app.icns
[100%] Linking CXX executable Switchfin.app/Contents/MacOS/Switchfin
ld: library not found for -lstdc++fs
clang++: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [CMakeFiles/Switchfin.dir/build.make:1187: Switchfin.app/Contents/MacOS/Switchfin] Error 1
make[1]: *** [CMakeFiles/Makefile2:238: CMakeFiles/Switchfin.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

tests.dotnet.final-attrs.override-modifies-output
<pre>Checking:
buildDotnetModule produces the expected output when called with a recursive function
--- /nix/store/cwi7c7z23n9l1ah4m5xn4ffv2h5rwsbh-dotnet-final-attrs-test-override-rec-output
+++ /nix/store/g7wrgvsf205vvg4s0v1i66wffw3dav21-overridden-copyright.txt
├── stat {}
│ @@ -1,7 +1,7 @@
│
│    Size: 33        	Blocks: 8          IO Block: 4096   regular file
│ -Device: 1,18	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (    0/   wheel)
│ +Device: 1,18	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (  350/  nixbld)
│
│  Modify: 1970-01-01 00:00:01.000000000 +0000

Contents must be equal, but were not!

+: expected,   at /nix/store/g7wrgvsf205vvg4s0v1i66wffw3dav21-overridden-copyright.txt
-: unexpected, at /nix/store/cwi7c7z23n9l1ah4m5xn4ffv2h5rwsbh-dotnet-final-attrs-test-override-rec-output</pre>
