From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dotnet: improve package fallbacks
Date: Thu, 15 Jan 2026 23:50:40 +0000
Message-ID: <480456.c3757411929@nixpkgs.nixlore.dev>
In-Reply-To: <480456@nixpkgs.nixlore.dev>
References: <480456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480456#issuecomment-3757411929
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 480456`
Commit: `67d167a0e98951792e9d1b1dab3568e767e1bb15`

---
### `aarch64-darwin`

  :fast_forward: 4 packages marked as broken and skipped:

- python313Packages.pythonnet
- python313Packages.pythonnet.dist
- python314Packages.pythonnet
- python314Packages.pythonnet.dist

  :x: 15 packages failed to build:

- discordchatexporter-cli
- knossosnet
- libation
- python313Packages.clr-loader
- python313Packages.clr-loader.dist
- python314Packages.clr-loader
- python314Packages.clr-loader.dist
- sbom-tool
- tests.dotnet.final-attrs.check-output
- tests.dotnet.final-attrs.override-has-no-effect
- tests.dotnet.final-attrs.override-modifies-output
- tests.dotnet.structured-attrs.check-output
- tests.dotnet.use-dotnet-from-env.fallback
- tests.dotnet.use-dotnet-from-env.use-dotnet-path-env
- tests.dotnet.use-dotnet-from-env.use-dotnet-root-env

  :white_check_mark: 78 packages built:

- ArchiSteamFarm
- assetripper
- avalonia-ilspy
- azure-artifacts-credprovider
- azure-functions-core-tools
- bicep-lsp
- blendfarm
- bms-to-osu
- boogie (dotnetPackages.Boogie)
- btcpayserver
- btcpayserver-altcoins
- ciderpress2
- clps2c-compiler
- csharpier
- csharprepl
- cyclonedx-cli
- dafny
- dependency-track
- docfx
- dotnet-ef
- dotnet-outdated
- dotnetCorePackages.dotnet_10.packages.Microsoft-NETCore-App-Runtime-NativeAOT-osx-arm64
- dotnetCorePackages.generate-dotnet-sdk
- duplicati
- ersatztv
- famistudio
- fantomas
- formula
- fsautocomplete
- garnet
- gh-gei
- git-credential-manager
- github-runner
- ilspycmd
- imewlconverter
- immichframe
- juniper
- liborbispkg-pkgtool
- lubelogger
- mesen
- msbuild
- msbuild-structured-log-viewer
- msgraph-cli
- nbxplorer
- netcoredbg
- obj2tiles
- omnisharp-roslyn
- openutau
- prowlarr
- ps2patchelf
- radarr
- roslyn
- roslyn-ls
- rzls
- seq-cli
- shoko
- skeditor
- slsk-batchdl
- smtp4dev
- sonarr
- spotlight-downloader
- steam-lancache-prefill
- tests.dotnet.final-attrs.output-matches-const
- tests.dotnet.nuget-deps.derivation
- tests.dotnet.nuget-deps.json-file
- tests.dotnet.nuget-deps.list
- tests.dotnet.nuget-deps.nix-file
- tests.dotnet.nuget-deps.null
- tests.dotnet.project-references
- tests.dotnet.structured-attrs.no-structured-attrs
- tests.dotnet.use-dotnet-from-env.without-fallback
- tone
- torrentstream
- upgrade-assistant
- vrcadvert
- vscode-extensions.ms-azuretools.vscode-bicep
- wiseunpacker
- yafc-ce

---

Error logs: `aarch64-darwin`

discordchatexporter-cli
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Executing dotnetConfigureHook
=========  Determining projects to restore...
  Restored /nix/var/nix/builds/nix-98738-2868582644/source/DiscordChatExporter.Cli/DiscordChatExporter.Cli.csproj (in 154 ms).
  Restored /nix/var/nix/builds/nix-98738-2868582644/source/DiscordChatExporter.Core/DiscordChatExporter.Core.csproj (in 154 ms).
Finished dotnetConfigureHook
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing dotnetBuildHook
===/nix/store/x7z43xlhqsa9jkh902z7q1wiirakdm8i-dotnet-sdk-8.0.417/share/dotnet/sdk/8.0.417/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.RuntimeIdentifierInference.targets(198,38): error MSB4184: The expression &quot;[MSBuild]::VersionLessThan(&#x27;&#x27;, 6.0)&quot; cannot be evaluated. Version string was not in a correct format. [/nix/var/nix/builds/nix-98738-2868582644/source/DiscordChatExporter.Core/DiscordChatExporter.Core.csproj]

Build FAILED.

/nix/store/x7z43xlhqsa9jkh902z7q1wiirakdm8i-dotnet-sdk-8.0.417/share/dotnet/sdk/8.0.417/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.RuntimeIdentifierInference.targets(198,38): error MSB4184: The expression &quot;[MSBuild]::VersionLessThan(&#x27;&#x27;, 6.0)&quot; cannot be evaluated. Version string was not in a correct format. [/nix/var/nix/builds/nix-98738-2868582644/source/DiscordChatExporter.Core/DiscordChatExporter.Core.csproj]
    0 Warning(s)
    1 Error(s)

Time Elapsed 00:00:00.56</pre>

knossosnet
<pre>/nix/store/x7z43xlhqsa9jkh902z7q1wiirakdm8i-dotnet-sdk-8.0.417/share/dotnet/sdk/8.0.417/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018:    at Microsoft.Build.BackEnd.TaskBuilder.ExecuteInstantiatedTask(TaskExecutionHost taskExecutionHost, TaskLoggingContext taskLoggingContext, TaskHost taskHost, ItemBucket bucket, TaskExecutionMode howToExecuteTask) [/nix/var/nix/builds/nix-98738-2868582653/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
  IonKiwi.lz4 -&gt; /nix/var/nix/builds/nix-98738-2868582653/source/IonKiwi.lz4/bin/Release/net8.0/IonKiwi.lz4.dll

Build FAILED.

/nix/store/x7z43xlhqsa9jkh902z7q1wiirakdm8i-dotnet-sdk-8.0.417/share/dotnet/sdk/8.0.417/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018: The &quot;GenerateDepsFile&quot; task failed unexpectedly. [/nix/var/nix/builds/nix-98738-2868582653/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
/nix/store/x7z43xlhqsa9jkh902z7q1wiirakdm8i-dotnet-sdk-8.0.417/share/dotnet/sdk/8.0.417/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018: System.IO.IOException: The process cannot access the file &#x27;/nix/var/nix/builds/nix-98738-2868582653/source/IonKiwi.lz4/bin/Release/net8.0/IonKiwi.lz4.deps.json&#x27; because it is being used by another process. [/nix/var/nix/builds/nix-98738-2868582653/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
/nix/store/x7z43xlhqsa9jkh902z7q1wiirakdm8i-dotnet-sdk-8.0.417/share/dotnet/sdk/8.0.417/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018:    at Microsoft.Win32.SafeHandles.SafeFileHandle.Init(String path, FileMode mode, FileAccess access, FileShare share, FileOptions options, Int64 preallocationSize, Int64&amp; fileLength, UnixFileMode&amp; filePermissions) [/nix/var/nix/builds/nix-98738-2868582653/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
/nix/store/x7z43xlhqsa9jkh902z7q1wiirakdm8i-dotnet-sdk-8.0.417/share/dotnet/sdk/8.0.417/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018:    at Microsoft.Win32.SafeHandles.SafeFileHandle.Open(String fullPath, FileMode mode, FileAccess access, FileShare share, FileOptions options, Int64 preallocationSize, UnixFileMode openPermissions, Int64&amp; fileLength, UnixFileMode&amp; filePermissions, Boolean failForSymlink, Boolean&amp; wasSymlink, Func`4 createOpenException) [/nix/var/nix/builds/nix-98738-2868582653/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
/nix/store/x7z43xlhqsa9jkh902z7q1wiirakdm8i-dotnet-sdk-8.0.417/share/dotnet/sdk/8.0.417/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018:    at System.IO.Strategies.OSFileStreamStrategy..ctor(String path, FileMode mode, FileAccess access, FileShare share, FileOptions options, Int64 preallocationSize, Nullable`1 unixCreateMode) [/nix/var/nix/builds/nix-98738-2868582653/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
/nix/store/x7z43xlhqsa9jkh902z7q1wiirakdm8i-dotnet-sdk-8.0.417/share/dotnet/sdk/8.0.417/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018:    at System.IO.FileStream..ctor(String path, FileMode mode, FileAccess access, FileShare share, Int32 bufferSize, FileOptions options, Int64 preallocationSize) [/nix/var/nix/builds/nix-98738-2868582653/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
/nix/store/x7z43xlhqsa9jkh902z7q1wiirakdm8i-dotnet-sdk-8.0.417/share/dotnet/sdk/8.0.417/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018:    at System.IO.File.Create(String path) [/nix/var/nix/builds/nix-98738-2868582653/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
/nix/store/x7z43xlhqsa9jkh902z7q1wiirakdm8i-dotnet-sdk-8.0.417/share/dotnet/sdk/8.0.417/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018:    at Microsoft.NET.Build.Tasks.GenerateDepsFile.WriteDepsFile(String depsFilePath) [/nix/var/nix/builds/nix-98738-2868582653/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
/nix/store/x7z43xlhqsa9jkh902z7q1wiirakdm8i-dotnet-sdk-8.0.417/share/dotnet/sdk/8.0.417/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018:    at Microsoft.NET.Build.Tasks.TaskBase.Execute() [/nix/var/nix/builds/nix-98738-2868582653/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
/nix/store/x7z43xlhqsa9jkh902z7q1wiirakdm8i-dotnet-sdk-8.0.417/share/dotnet/sdk/8.0.417/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018:    at Microsoft.Build.BackEnd.TaskExecutionHost.Execute() [/nix/var/nix/builds/nix-98738-2868582653/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
/nix/store/x7z43xlhqsa9jkh902z7q1wiirakdm8i-dotnet-sdk-8.0.417/share/dotnet/sdk/8.0.417/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018:    at Microsoft.Build.BackEnd.TaskBuilder.ExecuteInstantiatedTask(TaskExecutionHost taskExecutionHost, TaskLoggingContext taskLoggingContext, TaskHost taskHost, ItemBucket bucket, TaskExecutionMode howToExecuteTask) [/nix/var/nix/builds/nix-98738-2868582653/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
    0 Warning(s)
    1 Error(s)

Time Elapsed 00:00:01.33</pre>

libation
<pre>/nix/var/nix/builds/nix-98738-2868582654/nuget.sXZpe7/fallback/microsoft.build.tasks.git/8.0.0/build/Microsoft.Build.Tasks.Git.targets(25,5): warning : Unable to locate repository with working directory that contains directory &#x27;/nix/var/nix/builds/nix-98738-2868582654/source/Source/AaxDecrypter&#x27;. [/nix/var/nix/builds/nix-98738-2868582654/source/Source/AaxDecrypter/AaxDecrypter.csproj]
/nix/var/nix/builds/nix-98738-2868582654/nuget.sXZpe7/fallback/microsoft.sourcelink.common/8.0.0/build/Microsoft.SourceLink.Common.targets(53,5): warning : Source control information is not available - the generated source link is empty. [/nix/var/nix/builds/nix-98738-2868582654/source/Source/AaxDecrypter/AaxDecrypter.csproj]
/nix/var/nix/builds/nix-98738-2868582654/nuget.sXZpe7/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018: The &quot;AvaloniaStatsTask&quot; task failed unexpectedly. [/nix/var/nix/builds/nix-98738-2868582654/source/Source/LibationAvalonia/LibationAvalonia.csproj]
/nix/var/nix/builds/nix-98738-2868582654/nuget.sXZpe7/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018: System.UnauthorizedAccessException: Access to the path &#x27;/var/empty/Library&#x27; is denied. [/nix/var/nix/builds/nix-98738-2868582654/source/Source/LibationAvalonia/LibationAvalonia.csproj]
/nix/var/nix/builds/nix-98738-2868582654/nuget.sXZpe7/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:  ---&gt; System.IO.IOException: Operation not permitted [/nix/var/nix/builds/nix-98738-2868582654/source/Source/LibationAvalonia/LibationAvalonia.csproj]
/nix/var/nix/builds/nix-98738-2868582654/nuget.sXZpe7/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    --- End of inner exception stack trace --- [/nix/var/nix/builds/nix-98738-2868582654/source/Source/LibationAvalonia/LibationAvalonia.csproj]
/nix/var/nix/builds/nix-98738-2868582654/nuget.sXZpe7/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at System.IO.FileSystem.CreateParentsAndDirectory(String fullPath, UnixFileMode unixCreateMode) [/nix/var/nix/builds/nix-98738-2868582654/source/Source/LibationAvalonia/LibationAvalonia.csproj]
/nix/var/nix/builds/nix-98738-2868582654/nuget.sXZpe7/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at System.IO.FileSystem.CreateDirectory(String fullPath, UnixFileMode unixCreateMode) [/nix/var/nix/builds/nix-98738-2868582654/source/Source/LibationAvalonia/LibationAvalonia.csproj]
/nix/var/nix/builds/nix-98738-2868582654/nuget.sXZpe7/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at System.IO.Directory.CreateDirectory(String path) [/nix/var/nix/builds/nix-98738-2868582654/source/Source/LibationAvalonia/LibationAvalonia.csproj]
/nix/var/nix/builds/nix-98738-2868582654/nuget.sXZpe7/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at System.Environment.GetFolderPathCore(SpecialFolder folder, SpecialFolderOption option) [/nix/var/nix/builds/nix-98738-2868582654/source/Source/LibationAvalonia/LibationAvalonia.csproj]
/nix/var/nix/builds/nix-98738-2868582654/nuget.sXZpe7/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at Avalonia.Telemetry.Common.get_AppDataFolder() [/nix/var/nix/builds/nix-98738-2868582654/source/Source/LibationAvalonia/LibationAvalonia.csproj]
/nix/var/nix/builds/nix-98738-2868582654/nuget.sXZpe7/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at Avalonia.Telemetry.Common.get_ExceptionsLogPath() [/nix/var/nix/builds/nix-98738-2868582654/source/Source/LibationAvalonia/LibationAvalonia.csproj]
/nix/var/nix/builds/nix-98738-2868582654/nuget.sXZpe7/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at Avalonia.Telemetry.Logger.LogException(Exception exception, String message) [/nix/var/nix/builds/nix-98738-2868582654/source/Source/LibationAvalonia/LibationAvalonia.csproj]
/nix/var/nix/builds/nix-98738-2868582654/nuget.sXZpe7/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at Avalonia.Telemetry.AvaloniaStatsTask.Execute() [/nix/var/nix/builds/nix-98738-2868582654/source/Source/LibationAvalonia/LibationAvalonia.csproj]
/nix/var/nix/builds/nix-98738-2868582654/nuget.sXZpe7/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at Microsoft.Build.BackEnd.TaskExecutionHost.Execute() [/nix/var/nix/builds/nix-98738-2868582654/source/Source/LibationAvalonia/LibationAvalonia.csproj]
/nix/var/nix/builds/nix-98738-2868582654/nuget.sXZpe7/fallback/avalonia.buildservices/11.3.2/buildTransitive/Avalonia.BuildServices.targets(9,9): error MSB4018:    at Microsoft.Build.BackEnd.TaskBuilder.ExecuteInstantiatedTask(TaskExecutionHost taskExecutionHost, TaskLoggingContext taskLoggingContext, TaskHost taskHost, ItemBucket bucket, TaskExecutionMode howToExecuteTask) [/nix/var/nix/builds/nix-98738-2868582654/source/Source/LibationAvalonia/LibationAvalonia.csproj]
    2 Warning(s)
    1 Error(s)

Time Elapsed 00:00:03.92</pre>

python313Packages.clr-loader
<pre>/nix/store/48ak878425b9wyrkwd826d2043m3ii36-python3-3.13.11/lib/python3.13/multiprocessing/popen_spawn_posix.py:32: in __init__
    super().__init__(process_obj)
/nix/store/48ak878425b9wyrkwd826d2043m3ii36-python3-3.13.11/lib/python3.13/multiprocessing/popen_fork.py:20: in __init__
    self._launch(process_obj)
/nix/store/48ak878425b9wyrkwd826d2043m3ii36-python3-3.13.11/lib/python3.13/multiprocessing/popen_spawn_posix.py:47: in _launch
    reduction.dump(process_obj, fp)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

obj = &lt;SpawnProcess name=&#x27;SpawnProcess-1&#x27; parent=4961 initial&gt;
file = &lt;_io.BytesIO object at 0x102b8f7e0&gt;, protocol = None

    def dump(obj, file, protocol=None):
        &#x27;&#x27;&#x27;Replacement for pickle.dump() using ForkingPickler.&#x27;&#x27;&#x27;
&gt;       ForkingPickler(file, protocol).dump(obj)
E       _pickle.PicklingError: Can&#x27;t pickle &lt;function example_netstandard at 0x10260fb00&gt;: it&#x27;s not the same object as test_common.example_netstandard

/nix/store/48ak878425b9wyrkwd826d2043m3ii36-python3-3.13.11/lib/python3.13/multiprocessing/reduction.py:60: PicklingError
=========================== short test summary info ============================
FAILED tests/test_common.py::test_coreclr_properties - _pickle.PicklingError: Can&#x27;t pickle &lt;function example_netstandard at 0x1026...
============= 1 failed, 2 passed, 3 skipped, 4 deselected in 1.87s =============</pre>

python314Packages.clr-loader
<pre>
obj = &lt;SpawnProcess name=&#x27;SpawnProcess-1&#x27; parent=5523 initial&gt;
file = &lt;_io.BytesIO object at 0x106495030&gt;, protocol = None

    def dump(obj, file, protocol=None):
        &#x27;&#x27;&#x27;Replacement for pickle.dump() using ForkingPickler.&#x27;&#x27;&#x27;
&gt;       ForkingPickler(file, protocol).dump(obj)
E       _pickle.PicklingError: Can&#x27;t pickle &lt;function example_netstandard at 0x1062a7b60&gt;: it&#x27;s not the same object as test_common.example_netstandard
E       when serializing dict item &#x27;_fixture_function&#x27;
E       when serializing _pytest.fixtures.FixtureFunctionDefinition state
E       when serializing _pytest.fixtures.FixtureFunctionDefinition object
E       when serializing tuple item 0
E       when serializing dict item &#x27;_args&#x27;
E       when serializing multiprocessing.context.SpawnProcess state
E       when serializing multiprocessing.context.SpawnProcess object

/nix/store/0iw3akzx6ygiqzpxi9s422sc2fl6190g-python3-3.14.2/lib/python3.14/multiprocessing/reduction.py:60: PicklingError
=========================== short test summary info ============================
FAILED tests/test_common.py::test_coreclr_properties - _pickle.PicklingError: Can&#x27;t pickle &lt;function example_netstandard at 0x1062...
============= 1 failed, 2 passed, 3 skipped, 4 deselected in 1.94s =============</pre>

sbom-tool
<pre>  Restored /nix/var/nix/builds/nix-98738-2868582658/source/src/Microsoft.Sbom.Adapters/Microsoft.Sbom.Adapters.csproj (in 151 ms).
  Restored /nix/var/nix/builds/nix-98738-2868582658/source/src/Microsoft.Sbom.Parsers.Spdx22SbomParser/Microsoft.Sbom.Parsers.Spdx22SbomParser.csproj (in 146 ms).
  Restored /nix/var/nix/builds/nix-98738-2868582658/source/src/Microsoft.Sbom.Contracts/Microsoft.Sbom.Contracts.csproj (in 140 ms).
  Restored /nix/var/nix/builds/nix-98738-2868582658/source/src/Microsoft.Sbom.Extensions/Microsoft.Sbom.Extensions.csproj (in 140 ms).
  Restored /nix/var/nix/builds/nix-98738-2868582658/source/src/Microsoft.Sbom.Api/Microsoft.Sbom.Api.csproj (in 340 ms).
  Restored /nix/var/nix/builds/nix-98738-2868582658/source/src/Microsoft.Sbom.Tool/Microsoft.Sbom.Tool.csproj (in 344 ms).
  Restored /nix/var/nix/builds/nix-98738-2868582658/source/src/Microsoft.Sbom.Extensions.DependencyInjection/Microsoft.Sbom.Extensions.DependencyInjection.csproj (in 357 ms).
Finished dotnetConfigureHook
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing dotnetBuildHook
===/nix/var/nix/builds/nix-98738-2868582658/source/src/Microsoft.Sbom.Contracts/Contracts/Enums/AlgorithmName.cs(22,34): error IDE0044: Make field readonly (https://learn.microsoft.com/dotnet/fundamentals/code-analysis/style-rules/ide0044) [/nix/var/nix/builds/nix-98738-2868582658/source/src/Microsoft.Sbom.Contracts/Microsoft.Sbom.Contracts.csproj::TargetFramework=net8.0]

Build FAILED.

/nix/var/nix/builds/nix-98738-2868582658/source/src/Microsoft.Sbom.Contracts/Contracts/Enums/AlgorithmName.cs(22,34): error IDE0044: Make field readonly (https://learn.microsoft.com/dotnet/fundamentals/code-analysis/style-rules/ide0044) [/nix/var/nix/builds/nix-98738-2868582658/source/src/Microsoft.Sbom.Contracts/Microsoft.Sbom.Contracts.csproj::TargetFramework=net8.0]
    0 Warning(s)
    1 Error(s)

Time Elapsed 00:00:02.57</pre>

tests.dotnet.final-attrs.check-output
<pre>Checking:
buildDotnetModule produces the expected output when called with a recursive function
--- /nix/store/8h89v9r9r7wmqar70i83vc3381x5573a-dotnet-final-attrs-test-rec-output
+++ /nix/store/xqb892pg89p4bncy4wlmc9zn8zhxywnb-original-copyright.txt
├── stat {}
│ @@ -1,7 +1,7 @@
│
│    Size: 18        	Blocks: 8          IO Block: 4096   regular file
│ -Device: 1,18	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (    0/   wheel)
│ +Device: 1,18	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (  350/  nixbld)
│
│  Modify: 1970-01-01 00:00:01.000000000 +0000

Contents must be equal, but were not!

+: expected,   at /nix/store/xqb892pg89p4bncy4wlmc9zn8zhxywnb-original-copyright.txt
-: unexpected, at /nix/store/8h89v9r9r7wmqar70i83vc3381x5573a-dotnet-final-attrs-test-rec-output</pre>

tests.dotnet.final-attrs.override-has-no-effect
<pre>Checking:
buildDotnetModule produces the expected output when called with a recursive function
--- /nix/store/5v68m3lvanjv2yvjw526pilh061rnxqp-dotnet-final-attrs-test-override-const-output
+++ /nix/store/xqb892pg89p4bncy4wlmc9zn8zhxywnb-original-copyright.txt
├── stat {}
│ @@ -1,7 +1,7 @@
│
│    Size: 18        	Blocks: 8          IO Block: 4096   regular file
│ -Device: 1,18	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (    0/   wheel)
│ +Device: 1,18	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (  350/  nixbld)
│
│  Modify: 1970-01-01 00:00:01.000000000 +0000

Contents must be equal, but were not!

+: expected,   at /nix/store/xqb892pg89p4bncy4wlmc9zn8zhxywnb-original-copyright.txt
-: unexpected, at /nix/store/5v68m3lvanjv2yvjw526pilh061rnxqp-dotnet-final-attrs-test-override-const-output</pre>

tests.dotnet.final-attrs.override-modifies-output
<pre>Checking:
buildDotnetModule produces the expected output when called with a recursive function
--- /nix/store/cgg0c0kaj129qfr3ndly0jkmsg8n5cdl-dotnet-final-attrs-test-override-rec-output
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
-: unexpected, at /nix/store/cgg0c0kaj129qfr3ndly0jkmsg8n5cdl-dotnet-final-attrs-test-override-rec-output</pre>

tests.dotnet.structured-attrs.check-output
<pre>Checking:
buildDotnetModule sets AssemblyCopyrightAttribute with structured attributes
--- /nix/store/2mx6kg7zani3zbrxx045xi4nqpkgn23v-dotnet-structured-attrs-test
+++ /nix/store/n2xv5iknz551rwy9lzxgffpzs6qyxjkj-expected-copyright.txt
├── stat {}
│ @@ -1,7 +1,7 @@
│
│    Size: 18        	Blocks: 8          IO Block: 4096   regular file
│ -Device: 1,18	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (    0/   wheel)
│ +Device: 1,18	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (  350/  nixbld)
│
│  Modify: 1970-01-01 00:00:01.000000000 +0000

Contents must be equal, but were not!

+: expected,   at /nix/store/n2xv5iknz551rwy9lzxgffpzs6qyxjkj-expected-copyright.txt
-: unexpected, at /nix/store/2mx6kg7zani3zbrxx045xi4nqpkgn23v-dotnet-structured-attrs-test</pre>

tests.dotnet.use-dotnet-from-env.fallback
<pre>Checking:
buildDotnetModule sets fallback DOTNET_ROOT in wrapper
--- /nix/store/5kfnrq46j99vg1hfsnvk21a2v8b4c6xv-use-dotnet-from-env-fallback-test
+++ /nix/store/xailij14r6rqmp01rgl1rbplxmxh9l97-dotnet-version.txt
├── stat {}
│ @@ -1,7 +1,7 @@
│
│    Size: 6         	Blocks: 8          IO Block: 4096   regular file
│ -Device: 1,18	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (    0/   wheel)
│ +Device: 1,18	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (  350/  nixbld)
│
│  Modify: 1970-01-01 00:00:01.000000000 +0000

Contents must be equal, but were not!

+: expected,   at /nix/store/xailij14r6rqmp01rgl1rbplxmxh9l97-dotnet-version.txt
-: unexpected, at /nix/store/5kfnrq46j99vg1hfsnvk21a2v8b4c6xv-use-dotnet-from-env-fallback-test</pre>

tests.dotnet.use-dotnet-from-env.use-dotnet-path-env
<pre>Checking:
buildDotnetModule uses DOTNET_ROOT from dotnet in PATH in wrapper
--- /nix/store/qkfavkqh2yhi3ijv2gvmpi4s55fvpw6y-use-dotnet-from-env-path-test
+++ /nix/store/xailij14r6rqmp01rgl1rbplxmxh9l97-dotnet-version.txt
├── stat {}
│ @@ -1,7 +1,7 @@
│
│    Size: 6         	Blocks: 8          IO Block: 4096   regular file
│ -Device: 1,18	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (    0/   wheel)
│ +Device: 1,18	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (  350/  nixbld)
│
│  Modify: 1970-01-01 00:00:01.000000000 +0000

Contents must be equal, but were not!

+: expected,   at /nix/store/xailij14r6rqmp01rgl1rbplxmxh9l97-dotnet-version.txt
-: unexpected, at /nix/store/qkfavkqh2yhi3ijv2gvmpi4s55fvpw6y-use-dotnet-from-env-path-test</pre>

tests.dotnet.use-dotnet-from-env.use-dotnet-root-env
<pre>Checking:
buildDotnetModule uses DOTNET_ROOT from environment in wrapper
--- /nix/store/mv5pqfbpam4mrx9gyg237i2x82nanyrd-use-dotnet-from-env-root-test
+++ /nix/store/xailij14r6rqmp01rgl1rbplxmxh9l97-dotnet-version.txt
├── stat {}
│ @@ -1,7 +1,7 @@
│
│    Size: 6         	Blocks: 8          IO Block: 4096   regular file
│ -Device: 1,18	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (    0/   wheel)
│ +Device: 1,18	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (  350/  nixbld)
│
│  Modify: 1970-01-01 00:00:01.000000000 +0000

Contents must be equal, but were not!

+: expected,   at /nix/store/xailij14r6rqmp01rgl1rbplxmxh9l97-dotnet-version.txt
-: unexpected, at /nix/store/mv5pqfbpam4mrx9gyg237i2x82nanyrd-use-dotnet-from-env-root-test</pre>
