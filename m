From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] swiftPackages.*: build with the default LLVM version
Date: Tue, 02 Sep 2025 16:21:01 +0000
Message-ID: <439408.c3246005742@nixpkgs.nixlore.dev>
In-Reply-To: <439408@nixpkgs.nixlore.dev>
References: <439408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439408#issuecomment-3246005742
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 439408`
Commit: `997d97b1097e3095139e25375e33342f013899dd`

---
### `aarch64-darwin`

  :fast_forward: 5 packages marked as broken and skipped:

- jellyfin-media-player
- python312Packages.pythonnet
- python312Packages.pythonnet.dist
- python313Packages.pythonnet
- python313Packages.pythonnet.dist

  :x: 21 packages failed to build:

- ArchiSteamFarm
- boogie (dotnetPackages.Boogie)
- discordchatexporter-cli
- github-runner
- knossosnet
- marksman
- prowlarr
- python312Packages.clr-loader
- python312Packages.clr-loader.dist
- python313Packages.clr-loader
- python313Packages.clr-loader.dist
- radarr
- roslyn-ls
- sbom-tool
- sonarr
- tests.dotnet.final-attrs.override-modifies-output
- tests.dotnet.use-dotnet-from-env.fallback
- tests.dotnet.use-dotnet-from-env.use-dotnet-path-env
- tests.dotnet.use-dotnet-from-env.use-dotnet-root-env
- vscode-extensions.ms-azuretools.vscode-bicep
- ytui-music

  :white_check_mark: 181 packages built:

- age-plugin-se
- airdrop-cli
- ani-cli
- autoPatchcilHook (dotnetCorePackages.autoPatchcilHook)
- autokbisw
- avalonia-ilspy
- azure-functions-core-tools
- bicep
- bicep-lsp
- binary-object-scanner
- blendfarm
- bms-to-osu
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
- darwin.openwith
- dependency-track
- depotdownloader
- dmlive
- docfx
- dockutil
- dotnet-aspnetcore (dotnet-aspnetcore_8, dotnetCorePackages.aspnetcore_8_0, dotnetCorePackages.dotnet_8.aspnetcore)
- dotnet-aspnetcore.man (dotnet-aspnetcore_8.man, dotnetCorePackages.aspnetcore_8_0.man, dotnetCorePackages.dotnet_8.aspnetcore.man)
- dotnet-aspnetcore_10 (dotnetCorePackages.aspnetcore_10_0, dotnetCorePackages.dotnet_10.aspnetcore)
- dotnet-aspnetcore_10.man (dotnetCorePackages.aspnetcore_10_0.man, dotnetCorePackages.dotnet_10.aspnetcore.man)
- dotnet-aspnetcore_9 (dotnetCorePackages.aspnetcore_9_0, dotnetCorePackages.dotnet_9.aspnetcore)
- dotnet-aspnetcore_9.man (dotnetCorePackages.aspnetcore_9_0.man, dotnetCorePackages.dotnet_9.aspnetcore.man)
- dotnet-ef
- dotnet-outdated
- dotnet-repl
- dotnet-runtime (dotnet-runtime_8, dotnetCorePackages.dotnet_8.runtime, dotnetCorePackages.runtime_8_0)
- dotnet-runtime.man (dotnet-runtime_8.man, dotnetCorePackages.dotnet_8.runtime.man, dotnetCorePackages.runtime_8_0.man)
- dotnet-runtime_10 (dotnetCorePackages.dotnet_10.runtime, dotnetCorePackages.runtime_10_0)
- dotnet-runtime_10.man (dotnetCorePackages.dotnet_10.runtime.man, dotnetCorePackages.runtime_10_0.man)
- dotnet-runtime_9 (dotnetCorePackages.dotnet_9.runtime, dotnetCorePackages.runtime_9_0)
- dotnet-runtime_9.man (dotnetCorePackages.dotnet_9.runtime.man, dotnetCorePackages.runtime_9_0.man)
- dotnet-sdk (dotnet-sdk_8, dotnetCorePackages.sdk_8_0, dotnetCorePackages.sdk_8_0_4xx)
- dotnet-sdk_10 (dotnetCorePackages.dotnet_10.sdk, dotnetCorePackages.sdk_10_0, dotnetCorePackages.sdk_10_0-source, dotnetCorePackages.sdk_10_0_1xx)
- dotnet-sdk_10.man (dotnetCorePackages.dotnet_10.sdk.man, dotnetCorePackages.sdk_10_0-source.man, dotnetCorePackages.sdk_10_0.man, dotnetCorePackages.sdk_10_0_1xx.man)
- dotnet-sdk_9 (dotnetCorePackages.sdk_9_0, dotnetCorePackages.sdk_9_0_3xx)
- dotnetCorePackages.dotnet_10.vmr
- dotnetCorePackages.dotnet_10.vmr.man
- dotnetCorePackages.sdk_8_0_1xx (dotnetCorePackages.dotnet_8.sdk)
- dotnetCorePackages.sdk_8_0_1xx.man (dotnetCorePackages.dotnet_8.sdk.man)
- dotnetCorePackages.dotnet_8.vmr
- dotnetCorePackages.dotnet_8.vmr.man
- dotnetCorePackages.sdk_9_0_1xx (dotnetCorePackages.dotnet_9.sdk)
- dotnetCorePackages.sdk_9_0_1xx.man (dotnetCorePackages.dotnet_9.sdk.man)
- dotnetCorePackages.dotnet_9.vmr
- dotnetCorePackages.dotnet_9.vmr.man
- dotnetCorePackages.sdk_8_0_3xx
- dra-cla
- famistudio
- fantomas
- ff2mpv
- ff2mpv-go
- formula
- fsautocomplete
- garnet
- gh-gei
- ghidra-extensions.ghidraninja-ghidra-scripts
- git-credential-manager
- gitversion
- gonic
- gtk-pipe-viewer
- gtk-pipe-viewer.devdoc
- hydrus
- hydrus.doc
- ilspycmd
- imewlconverter
- invidtui
- jackett
- jellyfin
- jellyfin-tui
- jellytui
- juniper
- libation
- liborbispkg-pkgtool
- lidarr
- lubelogger
- mesen
- mov-cli
- mov-cli.dist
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
- obj2tiles
- omnisharp-roslyn
- openutau
- pam-watchid
- patchcil
- pipe-viewer
- pipe-viewer.devdoc
- pre-commit
- pre-commit.dist
- previewqt
- protoc-gen-swift
- ps2patchelf
- python312Packages.mpv
- python312Packages.mpv.dist
- python313Packages.mpv
- python313Packages.mpv.dist
- radio-cli
- recyclarr
- rockstarlang
- roslyn
- ryubing
- rzls
- seq-cli
- skeditor
- slsk-batchdl
- smtp4dev
- somafm-cli
- sourcegit
- sourcekit-lsp (swiftPackages.sourcekit-lsp)
- spotlight-downloader
- subtitleedit
- supersonic
- swift (swiftPackages.swift)
- swift-format (swiftPackages.swift-format)
- swift.man (swiftPackages.swift.man)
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
- swiftpm (swiftPackages.swiftpm)
- swiftpm2nix (swiftPackages.swiftpm2nix)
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
- tests.dotnet.use-dotnet-from-env.without-fallback
- tests.writers.simple.fsharpNoNugetDeps
- tkmm
- tomato-c
- tone
- torrentstream
- upgrade-assistant
- vrcadvert
- whisparr
- wiseunpacker
- wtwitch
- xcodegen
- xcodes
- yafc-ce
- youtube-tui
- ytfzf

---

Error logs: `aarch64-darwin`

ArchiSteamFarm
<pre>Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
Executing dotnetCheckHook
==Test run for /private/tmp/nix-build-ArchiSteamFarm-6.2.0.5.drv-0/source/ArchiSteamFarm.Tests/bin/Release/net9.0/osx-arm64/ArchiSteamFarm.Tests.dll (.NETCoreApp,Version=v9.0)
=VSTest version 17.14.1 (arm64)

Starting test execution, please wait...
A total of 1 test files matched the specified pattern.
System.Net.Sockets.SocketException (13): Permission denied
   at System.Net.Sockets.Socket.UpdateStatusAfterSocketErrorAndThrowException(SocketError error, Boolean disconnectOnFailure, String callerName)
   at System.Net.Sockets.Socket.DoBind(EndPoint endPointSnapshot, SocketAddress socketAddress)
   at System.Net.Sockets.Socket.Bind(EndPoint localEP)
   at System.Net.Sockets.TcpListener.Start(Int32 backlog)
   at Microsoft.VisualStudio.TestPlatform.CommunicationUtilities.SocketServer.Start(String endPoint) in /_/src/Microsoft.TestPlatform.CommunicationUtilities/SocketServer.cs:line 65
   at Microsoft.VisualStudio.TestPlatform.CommunicationUtilities.TestRequestSender.InitializeCommunication() in /_/src/Microsoft.TestPlatform.CommunicationUtilities/TestRequestSender.cs:line 168
   at Microsoft.VisualStudio.TestPlatform.CrossPlatEngine.Client.ProxyOperationManager.SetupChannel(IEnumerable`1 sources, String runSettings) in /_/src/Microsoft.TestPlatform.CrossPlatEngine/Client/ProxyOperationManager.cs:line 207
   at Microsoft.VisualStudio.TestPlatform.CrossPlatEngine.Client.ProxyExecutionManager.InitializeTestRun(TestRunCriteria testRunCriteria, IInternalTestRunEventsHandler eventHandler) in /_/src/Microsoft.TestPlatform.CrossPlatEngine/Client/ProxyExecutionManager.cs:line 184

Test Run Aborted.
=</pre>

discordchatexporter-cli
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Executing dotnetConfigureHook
  Determining projects to restore...
  Restored /private/tmp/nix-build-discordchatexporter-cli-2.43.3.drv-0/source/DiscordChatExporter.Cli/DiscordChatExporter.Cli.csproj (in 168 ms).
  Restored /private/tmp/nix-build-discordchatexporter-cli-2.43.3.drv-0/source/DiscordChatExporter.Core/DiscordChatExporter.Core.csproj (in 168 ms).
Finished dotnetConfigureHook
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing dotnetBuildHook
/nix/store/qpgba8652071ybx57kk3qnvzn5jpv9vv-dotnet-sdk-8.0.413/share/dotnet/sdk/8.0.413/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.RuntimeIdentifierInference.targets(198,38): error MSB4184: The expression &quot;[MSBuild]::VersionLessThan(&#x27;&#x27;, 6.0)&quot; cannot be evaluated. Version string was not in a correct format. [/private/tmp/nix-build-discordchatexporter-cli-2.43.3.drv-0/source/DiscordChatExporter.Core/DiscordChatExporter.Core.csproj]

Build FAILED.

/nix/store/qpgba8652071ybx57kk3qnvzn5jpv9vv-dotnet-sdk-8.0.413/share/dotnet/sdk/8.0.413/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.RuntimeIdentifierInference.targets(198,38): error MSB4184: The expression &quot;[MSBuild]::VersionLessThan(&#x27;&#x27;, 6.0)&quot; cannot be evaluated. Version string was not in a correct format. [/private/tmp/nix-build-discordchatexporter-cli-2.43.3.drv-0/source/DiscordChatExporter.Core/DiscordChatExporter.Core.csproj]
    0 Warning(s)
    1 Error(s)

Time Elapsed 00:00:00.70</pre>

github-runner
<pre>/nix/store/qpgba8652071ybx57kk3qnvzn5jpv9vv-dotnet-sdk-8.0.413/share/dotnet/sdk/8.0.413/Sdks/Microsoft.NET.Sdk/targets/Microsoft.PackageDependencyResolution.targets(266,5): warning NETSDK1188: Package Microsoft.TestPlatform.TestHost 17.14.1 has a resource with the locale &#x27;zh-hant&#x27;. This locale is not recognized by .NET. Consider notifying the package author that it appears to be using an invalid locale. [/private/tmp/nix-build-github-runner-2.328.0.drv-0/src/src/Test/Test.csproj]
/nix/store/qpgba8652071ybx57kk3qnvzn5jpv9vv-dotnet-sdk-8.0.413/share/dotnet/sdk/8.0.413/Sdks/Microsoft.NET.Sdk/targets/Microsoft.PackageDependencyResolution.targets(266,5): warning NETSDK1188: Package Microsoft.TestPlatform.TestHost 17.14.1 has a resource with the locale &#x27;zh-hant&#x27;. This locale is not recognized by .NET. Consider notifying the package author that it appears to be using an invalid locale. [/private/tmp/nix-build-github-runner-2.328.0.drv-0/src/src/Test/Test.csproj]
/nix/store/qpgba8652071ybx57kk3qnvzn5jpv9vv-dotnet-sdk-8.0.413/share/dotnet/sdk/8.0.413/Sdks/Microsoft.NET.Sdk/targets/Microsoft.PackageDependencyResolution.targets(266,5): warning NETSDK1188: Package Microsoft.TestPlatform.TestHost 17.14.1 has a resource with the locale &#x27;zh-hant&#x27;. This locale is not recognized by .NET. Consider notifying the package author that it appears to be using an invalid locale. [/private/tmp/nix-build-github-runner-2.328.0.drv-0/src/src/Test/Test.csproj]
    65 Warning(s)
    0 Error(s)

Time Elapsed 00:00:03.33
Finished dotnetBuildHook
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
Executing dotnetCheckHook
==Test run for /private/tmp/nix-build-github-runner-2.328.0.drv-0/src/src/Test/bin/Release/net8.0/osx-arm64/Test.dll (.NETCoreApp,Version=v8.0)
=VSTest version 17.11.1 (arm64)

Starting test execution, please wait...
A total of 1 test files matched the specified pattern.
vstest.console process failed to connect to testhost process after 90 seconds. This may occur due to machine slowness, please set environment variable VSTEST_CONNECTION_TIMEOUT to increase timeout.
=
Test Run Aborted.
=</pre>

knossosnet
<pre>/nix/store/qpgba8652071ybx57kk3qnvzn5jpv9vv-dotnet-sdk-8.0.413/share/dotnet/sdk/8.0.413/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018:    at Microsoft.Build.BackEnd.TaskBuilder.ExecuteInstantiatedTask(TaskExecutionHost taskExecutionHost, TaskLoggingContext taskLoggingContext, TaskHost taskHost, ItemBucket bucket, TaskExecutionMode howToExecuteTask) [/private/tmp/nix-build-knossosnet-1.3.1.drv-0/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
  IonKiwi.lz4 -&gt; /private/tmp/nix-build-knossosnet-1.3.1.drv-0/source/IonKiwi.lz4/bin/Release/net8.0/IonKiwi.lz4.dll

Build FAILED.

/nix/store/qpgba8652071ybx57kk3qnvzn5jpv9vv-dotnet-sdk-8.0.413/share/dotnet/sdk/8.0.413/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018: The &quot;GenerateDepsFile&quot; task failed unexpectedly. [/private/tmp/nix-build-knossosnet-1.3.1.drv-0/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
/nix/store/qpgba8652071ybx57kk3qnvzn5jpv9vv-dotnet-sdk-8.0.413/share/dotnet/sdk/8.0.413/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018: System.IO.IOException: The process cannot access the file &#x27;/private/tmp/nix-build-knossosnet-1.3.1.drv-0/source/IonKiwi.lz4/bin/Release/net8.0/IonKiwi.lz4.deps.json&#x27; because it is being used by another process. [/private/tmp/nix-build-knossosnet-1.3.1.drv-0/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
/nix/store/qpgba8652071ybx57kk3qnvzn5jpv9vv-dotnet-sdk-8.0.413/share/dotnet/sdk/8.0.413/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018:    at Microsoft.Win32.SafeHandles.SafeFileHandle.Init(String path, FileMode mode, FileAccess access, FileShare share, FileOptions options, Int64 preallocationSize, Int64&amp; fileLength, UnixFileMode&amp; filePermissions) [/private/tmp/nix-build-knossosnet-1.3.1.drv-0/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
/nix/store/qpgba8652071ybx57kk3qnvzn5jpv9vv-dotnet-sdk-8.0.413/share/dotnet/sdk/8.0.413/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018:    at Microsoft.Win32.SafeHandles.SafeFileHandle.Open(String fullPath, FileMode mode, FileAccess access, FileShare share, FileOptions options, Int64 preallocationSize, UnixFileMode openPermissions, Int64&amp; fileLength, UnixFileMode&amp; filePermissions, Boolean failForSymlink, Boolean&amp; wasSymlink, Func`4 createOpenException) [/private/tmp/nix-build-knossosnet-1.3.1.drv-0/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
/nix/store/qpgba8652071ybx57kk3qnvzn5jpv9vv-dotnet-sdk-8.0.413/share/dotnet/sdk/8.0.413/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018:    at System.IO.Strategies.OSFileStreamStrategy..ctor(String path, FileMode mode, FileAccess access, FileShare share, FileOptions options, Int64 preallocationSize, Nullable`1 unixCreateMode) [/private/tmp/nix-build-knossosnet-1.3.1.drv-0/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
/nix/store/qpgba8652071ybx57kk3qnvzn5jpv9vv-dotnet-sdk-8.0.413/share/dotnet/sdk/8.0.413/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018:    at System.IO.FileStream..ctor(String path, FileMode mode, FileAccess access, FileShare share, Int32 bufferSize, FileOptions options, Int64 preallocationSize) [/private/tmp/nix-build-knossosnet-1.3.1.drv-0/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
/nix/store/qpgba8652071ybx57kk3qnvzn5jpv9vv-dotnet-sdk-8.0.413/share/dotnet/sdk/8.0.413/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018:    at System.IO.File.Create(String path) [/private/tmp/nix-build-knossosnet-1.3.1.drv-0/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
/nix/store/qpgba8652071ybx57kk3qnvzn5jpv9vv-dotnet-sdk-8.0.413/share/dotnet/sdk/8.0.413/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018:    at Microsoft.NET.Build.Tasks.GenerateDepsFile.WriteDepsFile(String depsFilePath) [/private/tmp/nix-build-knossosnet-1.3.1.drv-0/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
/nix/store/qpgba8652071ybx57kk3qnvzn5jpv9vv-dotnet-sdk-8.0.413/share/dotnet/sdk/8.0.413/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018:    at Microsoft.NET.Build.Tasks.TaskBase.Execute() [/private/tmp/nix-build-knossosnet-1.3.1.drv-0/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
/nix/store/qpgba8652071ybx57kk3qnvzn5jpv9vv-dotnet-sdk-8.0.413/share/dotnet/sdk/8.0.413/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018:    at Microsoft.Build.BackEnd.TaskExecutionHost.Execute() [/private/tmp/nix-build-knossosnet-1.3.1.drv-0/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
/nix/store/qpgba8652071ybx57kk3qnvzn5jpv9vv-dotnet-sdk-8.0.413/share/dotnet/sdk/8.0.413/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018:    at Microsoft.Build.BackEnd.TaskBuilder.ExecuteInstantiatedTask(TaskExecutionHost taskExecutionHost, TaskLoggingContext taskLoggingContext, TaskHost taskHost, ItemBucket bucket, TaskExecutionMode howToExecuteTask) [/private/tmp/nix-build-knossosnet-1.3.1.drv-0/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
    0 Warning(s)
    1 Error(s)

Time Elapsed 00:00:01.11</pre>

marksman
<pre>  Tests -&gt; /private/tmp/nix-build-marksman-2024-12-18.drv-0/source/Tests/bin/Release/net8.0/osx-arm64/Tests.dll

Build succeeded.
    0 Warning(s)
    0 Error(s)

Time Elapsed 00:00:04.90
Finished dotnetBuildHook
buildPhase completed in 31 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
Executing dotnetCheckHook
Test run for /private/tmp/nix-build-marksman-2024-12-18.drv-0/source/Tests/bin/Release/net8.0/osx-arm64/Tests.dll (.NETCoreApp,Version=v8.0)
VSTest version 17.11.1 (arm64)

Starting test execution, please wait...
A total of 1 test files matched the specified pattern.
vstest.console process failed to connect to testhost process after 90 seconds. This may occur due to machine slowness, please set environment variable VSTEST_CONNECTION_TIMEOUT to increase timeout.

Test Run Aborted.</pre>

prowlarr
<pre>      modules by path ./frontend/src/Styles/ 16.7 KiB 7 modules
      + 4 modules
    + 6 modules
  css modules 126 KiB 256 modules
webpack 5.95.0 compiled successfully in 28026 ms
✨  Done in 30.13s.
Finished dotnetBuildHook
buildPhase completed in 1 minutes 10 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
Executing dotnetCheckHook
==Test run for /private/tmp/nix-build-prowlarr-2.0.5.5160.drv-0/source-patched/_tests/net8.0/osx-arm64/Prowlarr.Api.V1.Test.dll (.NETCoreApp,Version=v8.0)
=VSTest version 17.11.1 (arm64)

Starting test execution, please wait...
A total of 1 test files matched the specified pattern.
vstest.console process failed to connect to testhost process after 90 seconds. This may occur due to machine slowness, please set environment variable VSTEST_CONNECTION_TIMEOUT to increase timeout.
=
Test Run Aborted.
=</pre>

python312Packages.clr-loader
<pre>/nix/store/msrmjs47wva2hk6bvqzh4b40rd5n0sqx-python3-3.12.11/lib/python3.12/multiprocessing/popen_spawn_posix.py:32: in __init__
    super().__init__(process_obj)
/nix/store/msrmjs47wva2hk6bvqzh4b40rd5n0sqx-python3-3.12.11/lib/python3.12/multiprocessing/popen_fork.py:19: in __init__
    self._launch(process_obj)
/nix/store/msrmjs47wva2hk6bvqzh4b40rd5n0sqx-python3-3.12.11/lib/python3.12/multiprocessing/popen_spawn_posix.py:47: in _launch
    reduction.dump(process_obj, fp)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

obj = &lt;SpawnProcess name=&#x27;SpawnProcess-1&#x27; parent=86415 initial&gt;
file = &lt;_io.BytesIO object at 0x1021ff6f0&gt;, protocol = None

    def dump(obj, file, protocol=None):
        &#x27;&#x27;&#x27;Replacement for pickle.dump() using ForkingPickler.&#x27;&#x27;&#x27;
&gt;       ForkingPickler(file, protocol).dump(obj)
E       _pickle.PicklingError: Can&#x27;t pickle &lt;function example_netstandard at 0x101ed2980&gt;: it&#x27;s not the same object as test_common.example_netstandard

/nix/store/msrmjs47wva2hk6bvqzh4b40rd5n0sqx-python3-3.12.11/lib/python3.12/multiprocessing/reduction.py:60: PicklingError
=========================== short test summary info ============================
FAILED tests/test_common.py::test_coreclr_properties - _pickle.PicklingError: Can&#x27;t pickle &lt;function example_netstandard at 0x101e...
============= 1 failed, 2 passed, 3 skipped, 4 deselected in 3.86s =============</pre>

python313Packages.clr-loader
<pre>/nix/store/9px7zzsfnlmj61yy2fpl6z14w93j05is-python3-3.13.6/lib/python3.13/multiprocessing/popen_spawn_posix.py:32: in __init__
    super().__init__(process_obj)
/nix/store/9px7zzsfnlmj61yy2fpl6z14w93j05is-python3-3.13.6/lib/python3.13/multiprocessing/popen_fork.py:20: in __init__
    self._launch(process_obj)
/nix/store/9px7zzsfnlmj61yy2fpl6z14w93j05is-python3-3.13.6/lib/python3.13/multiprocessing/popen_spawn_posix.py:47: in _launch
    reduction.dump(process_obj, fp)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

obj = &lt;SpawnProcess name=&#x27;SpawnProcess-1&#x27; parent=87154 initial&gt;
file = &lt;_io.BytesIO object at 0x105a82480&gt;, protocol = None

    def dump(obj, file, protocol=None):
        &#x27;&#x27;&#x27;Replacement for pickle.dump() using ForkingPickler.&#x27;&#x27;&#x27;
&gt;       ForkingPickler(file, protocol).dump(obj)
E       _pickle.PicklingError: Can&#x27;t pickle &lt;function example_netstandard at 0x1057144a0&gt;: it&#x27;s not the same object as test_common.example_netstandard

/nix/store/9px7zzsfnlmj61yy2fpl6z14w93j05is-python3-3.13.6/lib/python3.13/multiprocessing/reduction.py:60: PicklingError
=========================== short test summary info ============================
FAILED tests/test_common.py::test_coreclr_properties - _pickle.PicklingError: Can&#x27;t pickle &lt;function example_netstandard at 0x1057...
============= 1 failed, 2 passed, 3 skipped, 4 deselected in 4.55s =============</pre>

radarr
<pre>    modules by path ./frontend/src/ 2.47 MiB
      modules by path ./frontend/src/Styles/ 17.4 KiB
        modules by path ./frontend/src/Styles/*.css 4.8 KiB 3 modules
        modules by path ./frontend/src/Styles/Themes/*.js 11.1 KiB 2 modules
        modules by path ./frontend/src/Styles/Variables/*.js 1.52 KiB 2 modules
      + 5 modules
    + 7 modules
  css modules 230 KiB 420 modules
webpack 5.95.0 compiled successfully in 36563 ms
✨  Done in 38.33s.
Finished dotnetBuildHook
buildPhase completed in 1 minutes 21 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
Executing dotnetCheckHook
==Test run for /private/tmp/nix-build-radarr-5.26.2.10099.drv-0/source-patched/_tests/net8.0/osx-arm64/Radarr.Api.Test.dll (.NETCoreApp,Version=v8.0)
=VSTest version 17.11.1 (arm64)

Starting test execution, please wait...
A total of 1 test files matched the specified pattern.</pre>

roslyn-ls
<pre>  Restored /private/tmp/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-0/source/src/Features/Core/Portable/Microsoft.CodeAnalysis.Features.csproj (in 294 ms).
  Restored /private/tmp/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-0/source/src/Tools/ExternalAccess/Xaml/Microsoft.CodeAnalysis.ExternalAccess.Xaml.csproj (in 278 ms).
  Restored /private/tmp/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-0/source/src/Features/CSharp/Portable/Microsoft.CodeAnalysis.CSharp.Features.csproj (in 293 ms).
  Failed to restore /private/tmp/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-0/source/src/Workspaces/Remote/Core/Microsoft.CodeAnalysis.Remote.Workspaces.csproj (in 321 ms).
  Restored /private/tmp/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-0/source/src/Features/ExternalAccess/AspNetCore/Microsoft.CodeAnalysis.ExternalAccess.AspNetCore.csproj (in 42 ms).
  Restored /private/tmp/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-0/source/src/LanguageServer/ExternalAccess/CompilerDeveloperSDK/Microsoft.CodeAnalysis.ExternalAccess.CompilerDeveloperSDK.csproj (in 40 ms).
/private/tmp/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-0/source/src/LanguageServer/ExternalAccess/VisualDiagnostics/Microsoft.CodeAnalysis.ExternalAccess.VisualDiagnostics.csproj : error NU1101: Unable to find package System.Diagnostics.Tracing. No packages exist with this id in source(s): /nix/store/6733rwgkx67wdrcbn8yfaksmpph6r40q-dotnet-sdk-10.0.100-preview.7.25380.108/share/dotnet/library-packs, _nix [/private/tmp/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-0/source/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj]
/private/tmp/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-0/source/src/LanguageServer/ExternalAccess/VisualDiagnostics/Microsoft.CodeAnalysis.ExternalAccess.VisualDiagnostics.csproj : error NU1101: Unable to find package System.Diagnostics.Process. No packages exist with this id in source(s): /nix/store/6733rwgkx67wdrcbn8yfaksmpph6r40q-dotnet-sdk-10.0.100-preview.7.25380.108/share/dotnet/library-packs, _nix [/private/tmp/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-0/source/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj]
/private/tmp/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-0/source/src/LanguageServer/ExternalAccess/VisualDiagnostics/Microsoft.CodeAnalysis.ExternalAccess.VisualDiagnostics.csproj : error NU1101: Unable to find package System.Diagnostics.TraceSource. No packages exist with this id in source(s): /nix/store/6733rwgkx67wdrcbn8yfaksmpph6r40q-dotnet-sdk-10.0.100-preview.7.25380.108/share/dotnet/library-packs, _nix [/private/tmp/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-0/source/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj]
/private/tmp/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-0/source/src/LanguageServer/ExternalAccess/VisualDiagnostics/Microsoft.CodeAnalysis.ExternalAccess.VisualDiagnostics.csproj : error NU1101: Unable to find package System.IO.Pipes. No packages exist with this id in source(s): /nix/store/6733rwgkx67wdrcbn8yfaksmpph6r40q-dotnet-sdk-10.0.100-preview.7.25380.108/share/dotnet/library-packs, _nix [/private/tmp/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-0/source/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj]
  Restored /private/tmp/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-0/source/src/LanguageServer/ExternalAccess/Copilot/Microsoft.CodeAnalysis.LanguageServer.ExternalAccess.Copilot.csproj (in 54 ms).
  Failed to restore /private/tmp/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-0/source/src/Tools/ExternalAccess/Razor/Features/Microsoft.CodeAnalysis.ExternalAccess.Razor.Features.csproj (in 361 ms).
  Restored /private/tmp/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-0/source/src/Workspaces/MSBuild/BuildHost/Microsoft.CodeAnalysis.Workspaces.MSBuild.BuildHost.csproj (in 79 ms).
  Restored /private/tmp/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-0/source/src/LanguageServer/Protocol/Microsoft.CodeAnalysis.LanguageServer.Protocol.csproj (in 79 ms).
  Restored /private/tmp/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-0/source/src/Features/ExternalAccess/Copilot/Microsoft.CodeAnalysis.ExternalAccess.Copilot.csproj (in 96 ms).
  Failed to restore /private/tmp/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-0/source/src/LanguageServer/ExternalAccess/VisualDiagnostics/Microsoft.CodeAnalysis.ExternalAccess.VisualDiagnostics.csproj (in 57 ms).
  Restored /private/tmp/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-0/source/src/Workspaces/CSharp/Portable/Microsoft.CodeAnalysis.CSharp.Workspaces.csproj (in 57 ms).
  Restored /private/tmp/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-0/source/src/Workspaces/MSBuild/Core/Microsoft.CodeAnalysis.Workspaces.MSBuild.csproj (in 140 ms).
  Restored /private/tmp/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-0/source/src/Workspaces/Core/Portable/Microsoft.CodeAnalysis.Workspaces.csproj (in 81 ms).
  Restored /private/tmp/nix-build-roslyn-ls-5.0.0-2.25371.17.drv-0/source/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj (in 176 ms).</pre>

sbom-tool
<pre>  Restored /private/tmp/nix-build-sbom-tool-4.1.2.drv-0/source/src/Microsoft.Sbom.Common/Microsoft.Sbom.Common.csproj (in 295 ms).
  Restored /private/tmp/nix-build-sbom-tool-4.1.2.drv-0/source/src/Microsoft.Sbom.Contracts/Microsoft.Sbom.Contracts.csproj (in 295 ms).
  Restored /private/tmp/nix-build-sbom-tool-4.1.2.drv-0/source/src/Microsoft.Sbom.Extensions/Microsoft.Sbom.Extensions.csproj (in 295 ms).
  Restored /private/tmp/nix-build-sbom-tool-4.1.2.drv-0/source/src/Microsoft.Sbom.Parsers.Spdx22SbomParser/Microsoft.Sbom.Parsers.Spdx22SbomParser.csproj (in 295 ms).
  Restored /private/tmp/nix-build-sbom-tool-4.1.2.drv-0/source/src/Microsoft.Sbom.Api/Microsoft.Sbom.Api.csproj (in 793 ms).
  Restored /private/tmp/nix-build-sbom-tool-4.1.2.drv-0/source/src/Microsoft.Sbom.Tool/Microsoft.Sbom.Tool.csproj (in 792 ms).
  Restored /private/tmp/nix-build-sbom-tool-4.1.2.drv-0/source/src/Microsoft.Sbom.Extensions.DependencyInjection/Microsoft.Sbom.Extensions.DependencyInjection.csproj (in 816 ms).
Finished dotnetConfigureHook
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing dotnetBuildHook
===/private/tmp/nix-build-sbom-tool-4.1.2.drv-0/source/src/Microsoft.Sbom.Contracts/Contracts/Enums/AlgorithmName.cs(22,34): error IDE0044: Make field readonly (https://learn.microsoft.com/dotnet/fundamentals/code-analysis/style-rules/ide0044) [/private/tmp/nix-build-sbom-tool-4.1.2.drv-0/source/src/Microsoft.Sbom.Contracts/Microsoft.Sbom.Contracts.csproj::TargetFramework=net8.0]

Build FAILED.

/private/tmp/nix-build-sbom-tool-4.1.2.drv-0/source/src/Microsoft.Sbom.Contracts/Contracts/Enums/AlgorithmName.cs(22,34): error IDE0044: Make field readonly (https://learn.microsoft.com/dotnet/fundamentals/code-analysis/style-rules/ide0044) [/private/tmp/nix-build-sbom-tool-4.1.2.drv-0/source/src/Microsoft.Sbom.Contracts/Microsoft.Sbom.Contracts.csproj::TargetFramework=net8.0]
    0 Warning(s)
    1 Error(s)

Time Elapsed 00:00:09.08</pre>

sonarr
<pre>    util (ignored) 15 bytes [built] [code generated]
    util (ignored) 15 bytes [optional] [built] [code generated]
    ./util.inspect (ignored) 15 bytes [built] [code generated]
  css modules 212 KiB 400 modules
webpack 5.95.0 compiled successfully in 31553 ms
✨  Done in 33.93s.
Finished dotnetBuildHook
buildPhase completed in 1 minutes 27 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
Executing dotnetCheckHook
==Test run for /private/tmp/nix-build-sonarr-4.0.15.2941.drv-0/source-patched/_tests/net8.0/osx-arm64/Sonarr.Api.Test.dll (.NETCoreApp,Version=v8.0)
=VSTest version 17.11.1 (arm64)

Starting test execution, please wait...
A total of 1 test files matched the specified pattern.
vstest.console process failed to connect to testhost process after 90 seconds. This may occur due to machine slowness, please set environment variable VSTEST_CONNECTION_TIMEOUT to increase timeout.
=
Test Run Aborted.
=</pre>

tests.dotnet.final-attrs.override-modifies-output
<pre>Checking:
buildDotnetModule produces the expected output when called with a recursive function
--- /nix/store/4z3jnjkqamcixnrf1xj6qwnipdyvzjzv-dotnet-final-attrs-test-override-rec-output
+++ /nix/store/g7wrgvsf205vvg4s0v1i66wffw3dav21-overridden-copyright.txt
├── stat {}
│ @@ -1,7 +1,7 @@
│
│    Size: 33        	Blocks: 8          IO Block: 4096   regular file
│ -Device: 1,17	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (    0/   wheel)
│ +Device: 1,17	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (  350/  nixbld)
│
│  Modify: 1970-01-01 00:00:01.000000000 +0000

Contents must be equal, but were not!

+: expected,   at /nix/store/g7wrgvsf205vvg4s0v1i66wffw3dav21-overridden-copyright.txt
-: unexpected, at /nix/store/4z3jnjkqamcixnrf1xj6qwnipdyvzjzv-dotnet-final-attrs-test-override-rec-output</pre>

tests.dotnet.use-dotnet-from-env.fallback
<pre>Checking:
buildDotnetModule sets fallback DOTNET_ROOT in wrapper
--- /nix/store/ffxfmvahljr9pyxw0igvgzrr3d9g6pcj-use-dotnet-from-env-fallback-test
+++ /nix/store/7y5lpbzxkwxk9mxyclfbxrdcygdf27cc-dotnet-version.txt
├── stat {}
│ @@ -1,7 +1,7 @@
│
│    Size: 6         	Blocks: 8          IO Block: 4096   regular file
│ -Device: 1,17	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (    0/   wheel)
│ +Device: 1,17	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (  350/  nixbld)
│
│  Modify: 1970-01-01 00:00:01.000000000 +0000

Contents must be equal, but were not!

+: expected,   at /nix/store/7y5lpbzxkwxk9mxyclfbxrdcygdf27cc-dotnet-version.txt
-: unexpected, at /nix/store/ffxfmvahljr9pyxw0igvgzrr3d9g6pcj-use-dotnet-from-env-fallback-test</pre>

tests.dotnet.use-dotnet-from-env.use-dotnet-path-env
<pre>Checking:
buildDotnetModule uses DOTNET_ROOT from dotnet in PATH in wrapper
--- /nix/store/psp2wq7nl0vkwcw363l2511fx21acqsv-use-dotnet-from-env-path-test
+++ /nix/store/7y5lpbzxkwxk9mxyclfbxrdcygdf27cc-dotnet-version.txt
├── stat {}
│ @@ -1,7 +1,7 @@
│
│    Size: 6         	Blocks: 8          IO Block: 4096   regular file
│ -Device: 1,17	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (    0/   wheel)
│ +Device: 1,17	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (  350/  nixbld)
│
│  Modify: 1970-01-01 00:00:01.000000000 +0000

Contents must be equal, but were not!

+: expected,   at /nix/store/7y5lpbzxkwxk9mxyclfbxrdcygdf27cc-dotnet-version.txt
-: unexpected, at /nix/store/psp2wq7nl0vkwcw363l2511fx21acqsv-use-dotnet-from-env-path-test</pre>

tests.dotnet.use-dotnet-from-env.use-dotnet-root-env
<pre>Checking:
buildDotnetModule uses DOTNET_ROOT from environment in wrapper
--- /nix/store/90k8yp02byv3ywdg90svlkwnp56dal1k-use-dotnet-from-env-root-test
+++ /nix/store/7y5lpbzxkwxk9mxyclfbxrdcygdf27cc-dotnet-version.txt
├── stat {}
│ @@ -1,7 +1,7 @@
│
│    Size: 6         	Blocks: 8          IO Block: 4096   regular file
│ -Device: 1,17	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (    0/   wheel)
│ +Device: 1,17	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (  350/  nixbld)
│
│  Modify: 1970-01-01 00:00:01.000000000 +0000

Contents must be equal, but were not!

+: expected,   at /nix/store/7y5lpbzxkwxk9mxyclfbxrdcygdf27cc-dotnet-version.txt
-: unexpected, at /nix/store/90k8yp02byv3ywdg90svlkwnp56dal1k-use-dotnet-from-env-root-test</pre>

ytui-music
<pre>219 |                     playlist_state = &amp;mut (&amp;mut (*state_ptr)).playlistbar.1;
    |                                           +++++             +

error: implicit autoref creates a reference to the dereference of a raw pointer
   --&gt; front-end/src/ui/mod.rs:220:41
    |
220 |                     artist_state = &amp;mut (*state_ptr).artistbar.1;
    |                                         ^^---------^^^^^^^^^^^
    |                                           |
    |                                           this raw pointer has type `*mut std::sync::MutexGuard&lt;&#x27;_, State&lt;&#x27;_&gt;&gt;`
    |
    = note: creating a reference requires the pointer target to be valid and imposes aliasing requirements
    = note: references are created through calls to explicit `Deref(Mut)::deref(_mut)` implementations
help: try using a raw pointer method instead; or if this reference is intentional, make it explicit
    |
220 |                     artist_state = &amp;mut (&amp;mut (*state_ptr)).artistbar.1;
    |                                         +++++             +

warning: `ytui_music` (bin &quot;ytui_music&quot;) generated 3 warnings
error: could not compile `ytui_music` (bin &quot;ytui_music&quot;) due to 3 previous errors; 3 warnings emitted</pre>
