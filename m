From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] dotnet: september 2025 releases
Date: Fri, 12 Sep 2025 12:39:00 +0000
Message-ID: <441849.c3285131610@nixpkgs.nixlore.dev>
In-Reply-To: <441849@nixpkgs.nixlore.dev>
References: <441849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441849#issuecomment-3285131610
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 441849`
Commit: `68c421b2fc2244eb39dc491222c77e34afe67ed3`

---
### `aarch64-darwin`

  :fast_forward: 4 packages marked as broken and skipped:

- python312Packages.pythonnet
- python312Packages.pythonnet.dist
- python313Packages.pythonnet
- python313Packages.pythonnet.dist

  :x: 12 packages failed to build:

- boogie (dotnetPackages.Boogie)
- discordchatexporter-cli
- knossosnet
- python312Packages.clr-loader
- python312Packages.clr-loader.dist
- python313Packages.clr-loader
- python313Packages.clr-loader.dist
- sbom-tool
- tests.dotnet.final-attrs.override-modifies-output
- tests.dotnet.use-dotnet-from-env.fallback
- tests.dotnet.use-dotnet-from-env.use-dotnet-path-env
- tests.dotnet.use-dotnet-from-env.use-dotnet-root-env

  :white_check_mark: 132 packages built:

- ArchiSteamFarm
- autoPatchcilHook (dotnetCorePackages.autoPatchcilHook)
- avalonia-ilspy
- azure-functions-core-tools
- bicep
- bicep-lsp
- bililiverecorder
- binary-object-scanner
- blendfarm
- bms-to-osu
- btcpayserver
- btcpayserver-altcoins
- ciderpress2
- clps2c-compiler
- csharpier
- csharprepl
- cyclonedx-cli
- dafny
- dependency-track
- depotdownloader
- docfx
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
- dotnetCorePackages.aspnetcore_10_0-bin
- dotnetCorePackages.aspnetcore_8_0-bin
- dotnetCorePackages.aspnetcore_9_0-bin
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
- dotnetCorePackages.runtime_10_0-bin
- dotnetCorePackages.runtime_8_0-bin
- dotnetCorePackages.runtime_9_0-bin
- dotnetCorePackages.sdk_10_0-bin (dotnetCorePackages.sdk_10_0_1xx-bin)
- dotnetCorePackages.sdk_8_0-bin (dotnetCorePackages.sdk_8_0_4xx-bin)
- dotnetCorePackages.sdk_8_0_1xx-bin
- dotnetCorePackages.sdk_8_0_3xx
- dotnetCorePackages.sdk_8_0_3xx-bin
- dotnetCorePackages.sdk_9_0-bin (dotnetCorePackages.sdk_9_0_3xx-bin)
- dotnetCorePackages.sdk_9_0_1xx-bin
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
- jackett
- jellyfin
- juniper
- libation
- liborbispkg-pkgtool
- lidarr
- lubelogger
- marksman
- mesen
- msbuild
- msbuild-structured-log-viewer
- msgraph-cli
- n-m3u8dl-re
- nbxplorer
- netcoredbg
- obj2tiles
- omnisharp-roslyn
- openutau
- patchcil
- pre-commit
- pre-commit.dist
- prowlarr
- ps2patchelf
- radarr
- recyclarr
- rockstarlang
- roslyn
- roslyn-ls
- ryubing
- rzls
- seq-cli
- skeditor
- slsk-batchdl
- smtp4dev
- sonarr
- sourcegit
- spotlight-downloader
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
- tone
- torrentstream
- upgrade-assistant
- vrcadvert
- vscode-extensions.ms-azuretools.vscode-bicep
- whisparr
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
  Restored /private/tmp/nix-build-discordchatexporter-cli-2.43.3.drv-0/source/DiscordChatExporter.Core/DiscordChatExporter.Core.csproj (in 156 ms).
  Restored /private/tmp/nix-build-discordchatexporter-cli-2.43.3.drv-0/source/DiscordChatExporter.Cli/DiscordChatExporter.Cli.csproj (in 156 ms).
Finished dotnetConfigureHook
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing dotnetBuildHook
===/nix/store/7z2k39yzmvsl00iawir51871j9l3hchp-dotnet-sdk-8.0.414/share/dotnet/sdk/8.0.414/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.RuntimeIdentifierInference.targets(198,38): error MSB4184: The expression &quot;[MSBuild]::VersionLessThan(&#x27;&#x27;, 6.0)&quot; cannot be evaluated. Version string was not in a correct format. [/private/tmp/nix-build-discordchatexporter-cli-2.43.3.drv-0/source/DiscordChatExporter.Core/DiscordChatExporter.Core.csproj]

Build FAILED.

/nix/store/7z2k39yzmvsl00iawir51871j9l3hchp-dotnet-sdk-8.0.414/share/dotnet/sdk/8.0.414/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.RuntimeIdentifierInference.targets(198,38): error MSB4184: The expression &quot;[MSBuild]::VersionLessThan(&#x27;&#x27;, 6.0)&quot; cannot be evaluated. Version string was not in a correct format. [/private/tmp/nix-build-discordchatexporter-cli-2.43.3.drv-0/source/DiscordChatExporter.Core/DiscordChatExporter.Core.csproj]
    0 Warning(s)
    1 Error(s)

Time Elapsed 00:00:00.55</pre>

knossosnet
<pre>/nix/store/7z2k39yzmvsl00iawir51871j9l3hchp-dotnet-sdk-8.0.414/share/dotnet/sdk/8.0.414/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018:    at Microsoft.Build.BackEnd.TaskBuilder.ExecuteInstantiatedTask(TaskExecutionHost taskExecutionHost, TaskLoggingContext taskLoggingContext, TaskHost taskHost, ItemBucket bucket, TaskExecutionMode howToExecuteTask) [/private/tmp/nix-build-knossosnet-1.3.1.drv-0/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
  IonKiwi.lz4 -&gt; /private/tmp/nix-build-knossosnet-1.3.1.drv-0/source/IonKiwi.lz4/bin/Release/net8.0/IonKiwi.lz4.dll

Build FAILED.

/nix/store/7z2k39yzmvsl00iawir51871j9l3hchp-dotnet-sdk-8.0.414/share/dotnet/sdk/8.0.414/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018: The &quot;GenerateDepsFile&quot; task failed unexpectedly. [/private/tmp/nix-build-knossosnet-1.3.1.drv-0/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
/nix/store/7z2k39yzmvsl00iawir51871j9l3hchp-dotnet-sdk-8.0.414/share/dotnet/sdk/8.0.414/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018: System.IO.IOException: The process cannot access the file &#x27;/private/tmp/nix-build-knossosnet-1.3.1.drv-0/source/IonKiwi.lz4/bin/Release/net8.0/IonKiwi.lz4.deps.json&#x27; because it is being used by another process. [/private/tmp/nix-build-knossosnet-1.3.1.drv-0/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
/nix/store/7z2k39yzmvsl00iawir51871j9l3hchp-dotnet-sdk-8.0.414/share/dotnet/sdk/8.0.414/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018:    at Microsoft.Win32.SafeHandles.SafeFileHandle.Init(String path, FileMode mode, FileAccess access, FileShare share, FileOptions options, Int64 preallocationSize, Int64&amp; fileLength, UnixFileMode&amp; filePermissions) [/private/tmp/nix-build-knossosnet-1.3.1.drv-0/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
/nix/store/7z2k39yzmvsl00iawir51871j9l3hchp-dotnet-sdk-8.0.414/share/dotnet/sdk/8.0.414/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018:    at Microsoft.Win32.SafeHandles.SafeFileHandle.Open(String fullPath, FileMode mode, FileAccess access, FileShare share, FileOptions options, Int64 preallocationSize, UnixFileMode openPermissions, Int64&amp; fileLength, UnixFileMode&amp; filePermissions, Boolean failForSymlink, Boolean&amp; wasSymlink, Func`4 createOpenException) [/private/tmp/nix-build-knossosnet-1.3.1.drv-0/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
/nix/store/7z2k39yzmvsl00iawir51871j9l3hchp-dotnet-sdk-8.0.414/share/dotnet/sdk/8.0.414/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018:    at System.IO.Strategies.OSFileStreamStrategy..ctor(String path, FileMode mode, FileAccess access, FileShare share, FileOptions options, Int64 preallocationSize, Nullable`1 unixCreateMode) [/private/tmp/nix-build-knossosnet-1.3.1.drv-0/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
/nix/store/7z2k39yzmvsl00iawir51871j9l3hchp-dotnet-sdk-8.0.414/share/dotnet/sdk/8.0.414/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018:    at System.IO.FileStream..ctor(String path, FileMode mode, FileAccess access, FileShare share, Int32 bufferSize, FileOptions options, Int64 preallocationSize) [/private/tmp/nix-build-knossosnet-1.3.1.drv-0/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
/nix/store/7z2k39yzmvsl00iawir51871j9l3hchp-dotnet-sdk-8.0.414/share/dotnet/sdk/8.0.414/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018:    at System.IO.File.Create(String path) [/private/tmp/nix-build-knossosnet-1.3.1.drv-0/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
/nix/store/7z2k39yzmvsl00iawir51871j9l3hchp-dotnet-sdk-8.0.414/share/dotnet/sdk/8.0.414/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018:    at Microsoft.NET.Build.Tasks.GenerateDepsFile.WriteDepsFile(String depsFilePath) [/private/tmp/nix-build-knossosnet-1.3.1.drv-0/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
/nix/store/7z2k39yzmvsl00iawir51871j9l3hchp-dotnet-sdk-8.0.414/share/dotnet/sdk/8.0.414/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018:    at Microsoft.NET.Build.Tasks.TaskBase.Execute() [/private/tmp/nix-build-knossosnet-1.3.1.drv-0/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
/nix/store/7z2k39yzmvsl00iawir51871j9l3hchp-dotnet-sdk-8.0.414/share/dotnet/sdk/8.0.414/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018:    at Microsoft.Build.BackEnd.TaskExecutionHost.Execute() [/private/tmp/nix-build-knossosnet-1.3.1.drv-0/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
/nix/store/7z2k39yzmvsl00iawir51871j9l3hchp-dotnet-sdk-8.0.414/share/dotnet/sdk/8.0.414/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018:    at Microsoft.Build.BackEnd.TaskBuilder.ExecuteInstantiatedTask(TaskExecutionHost taskExecutionHost, TaskLoggingContext taskLoggingContext, TaskHost taskHost, ItemBucket bucket, TaskExecutionMode howToExecuteTask) [/private/tmp/nix-build-knossosnet-1.3.1.drv-0/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
    0 Warning(s)
    1 Error(s)

Time Elapsed 00:00:01.48</pre>

python312Packages.clr-loader
<pre>/nix/store/y6hx9cmhnnypdwqy8i5knrzk9lx88mwv-python3-3.12.11/lib/python3.12/multiprocessing/popen_spawn_posix.py:32: in __init__
    super().__init__(process_obj)
/nix/store/y6hx9cmhnnypdwqy8i5knrzk9lx88mwv-python3-3.12.11/lib/python3.12/multiprocessing/popen_fork.py:19: in __init__
    self._launch(process_obj)
/nix/store/y6hx9cmhnnypdwqy8i5knrzk9lx88mwv-python3-3.12.11/lib/python3.12/multiprocessing/popen_spawn_posix.py:47: in _launch
    reduction.dump(process_obj, fp)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

obj = &lt;SpawnProcess name=&#x27;SpawnProcess-1&#x27; parent=46778 initial&gt;
file = &lt;_io.BytesIO object at 0x106b1f6f0&gt;, protocol = None

    def dump(obj, file, protocol=None):
        &#x27;&#x27;&#x27;Replacement for pickle.dump() using ForkingPickler.&#x27;&#x27;&#x27;
&gt;       ForkingPickler(file, protocol).dump(obj)
E       _pickle.PicklingError: Can&#x27;t pickle &lt;function example_netstandard at 0x106656980&gt;: it&#x27;s not the same object as test_common.example_netstandard

/nix/store/y6hx9cmhnnypdwqy8i5knrzk9lx88mwv-python3-3.12.11/lib/python3.12/multiprocessing/reduction.py:60: PicklingError
=========================== short test summary info ============================
FAILED tests/test_common.py::test_coreclr_properties - _pickle.PicklingError: Can&#x27;t pickle &lt;function example_netstandard at 0x1066...
============= 1 failed, 2 passed, 3 skipped, 4 deselected in 3.14s =============</pre>

python313Packages.clr-loader
<pre>/nix/store/i8r431v9g2hwh9g0kkp2lrgd426szgnq-python3-3.13.7/lib/python3.13/multiprocessing/popen_spawn_posix.py:32: in __init__
    super().__init__(process_obj)
/nix/store/i8r431v9g2hwh9g0kkp2lrgd426szgnq-python3-3.13.7/lib/python3.13/multiprocessing/popen_fork.py:20: in __init__
    self._launch(process_obj)
/nix/store/i8r431v9g2hwh9g0kkp2lrgd426szgnq-python3-3.13.7/lib/python3.13/multiprocessing/popen_spawn_posix.py:47: in _launch
    reduction.dump(process_obj, fp)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

obj = &lt;SpawnProcess name=&#x27;SpawnProcess-1&#x27; parent=47768 initial&gt;
file = &lt;_io.BytesIO object at 0x101f923e0&gt;, protocol = None

    def dump(obj, file, protocol=None):
        &#x27;&#x27;&#x27;Replacement for pickle.dump() using ForkingPickler.&#x27;&#x27;&#x27;
&gt;       ForkingPickler(file, protocol).dump(obj)
E       _pickle.PicklingError: Can&#x27;t pickle &lt;function example_netstandard at 0x101c244a0&gt;: it&#x27;s not the same object as test_common.example_netstandard

/nix/store/i8r431v9g2hwh9g0kkp2lrgd426szgnq-python3-3.13.7/lib/python3.13/multiprocessing/reduction.py:60: PicklingError
=========================== short test summary info ============================
FAILED tests/test_common.py::test_coreclr_properties - _pickle.PicklingError: Can&#x27;t pickle &lt;function example_netstandard at 0x101c...
============= 1 failed, 2 passed, 3 skipped, 4 deselected in 1.94s =============</pre>

sbom-tool
<pre>  Restored /private/tmp/nix-build-sbom-tool-4.1.2.drv-0/source/src/Microsoft.Sbom.Extensions/Microsoft.Sbom.Extensions.csproj (in 199 ms).
  Restored /private/tmp/nix-build-sbom-tool-4.1.2.drv-0/source/src/Microsoft.Sbom.Parsers.Spdx30SbomParser/Microsoft.Sbom.Parsers.Spdx30SbomParser.csproj (in 199 ms).
  Restored /private/tmp/nix-build-sbom-tool-4.1.2.drv-0/source/src/Microsoft.Sbom.Parsers.Spdx22SbomParser/Microsoft.Sbom.Parsers.Spdx22SbomParser.csproj (in 199 ms).
  Restored /private/tmp/nix-build-sbom-tool-4.1.2.drv-0/source/src/Microsoft.Sbom.Adapters/Microsoft.Sbom.Adapters.csproj (in 201 ms).
  Restored /private/tmp/nix-build-sbom-tool-4.1.2.drv-0/source/src/Microsoft.Sbom.Api/Microsoft.Sbom.Api.csproj (in 527 ms).
  Restored /private/tmp/nix-build-sbom-tool-4.1.2.drv-0/source/src/Microsoft.Sbom.Tool/Microsoft.Sbom.Tool.csproj (in 540 ms).
  Restored /private/tmp/nix-build-sbom-tool-4.1.2.drv-0/source/src/Microsoft.Sbom.Extensions.DependencyInjection/Microsoft.Sbom.Extensions.DependencyInjection.csproj (in 545 ms).
Finished dotnetConfigureHook
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing dotnetBuildHook
===/private/tmp/nix-build-sbom-tool-4.1.2.drv-0/source/src/Microsoft.Sbom.Contracts/Contracts/Enums/AlgorithmName.cs(22,34): error IDE0044: Make field readonly (https://learn.microsoft.com/dotnet/fundamentals/code-analysis/style-rules/ide0044) [/private/tmp/nix-build-sbom-tool-4.1.2.drv-0/source/src/Microsoft.Sbom.Contracts/Microsoft.Sbom.Contracts.csproj::TargetFramework=net8.0]

Build FAILED.

/private/tmp/nix-build-sbom-tool-4.1.2.drv-0/source/src/Microsoft.Sbom.Contracts/Contracts/Enums/AlgorithmName.cs(22,34): error IDE0044: Make field readonly (https://learn.microsoft.com/dotnet/fundamentals/code-analysis/style-rules/ide0044) [/private/tmp/nix-build-sbom-tool-4.1.2.drv-0/source/src/Microsoft.Sbom.Contracts/Microsoft.Sbom.Contracts.csproj::TargetFramework=net8.0]
    0 Warning(s)
    1 Error(s)

Time Elapsed 00:00:03.46</pre>

tests.dotnet.final-attrs.override-modifies-output
<pre>Checking:
buildDotnetModule produces the expected output when called with a recursive function
--- /nix/store/w36wzicsayzly5p5s0gbk60pbff053fj-dotnet-final-attrs-test-override-rec-output
+++ /nix/store/g7wrgvsf205vvg4s0v1i66wffw3dav21-overridden-copyright.txt
├── stat {}
│ @@ -1,7 +1,7 @@
│
│    Size: 33        	Blocks: 8          IO Block: 4096   regular file
│ -Device: 1,15	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (    0/   wheel)
│ +Device: 1,15	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (  350/  nixbld)
│
│  Modify: 1970-01-01 00:00:01.000000000 +0000

Contents must be equal, but were not!

+: expected,   at /nix/store/g7wrgvsf205vvg4s0v1i66wffw3dav21-overridden-copyright.txt
-: unexpected, at /nix/store/w36wzicsayzly5p5s0gbk60pbff053fj-dotnet-final-attrs-test-override-rec-output</pre>

tests.dotnet.use-dotnet-from-env.fallback
<pre>Checking:
buildDotnetModule sets fallback DOTNET_ROOT in wrapper
--- /nix/store/3kly73n6lfl8zblm182vk4q6d752zxks-use-dotnet-from-env-fallback-test
+++ /nix/store/c297dnq814lgxk0c7c81czbca8sjfcaa-dotnet-version.txt
├── stat {}
│ @@ -1,7 +1,7 @@
│
│    Size: 6         	Blocks: 8          IO Block: 4096   regular file
│ -Device: 1,15	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (    0/   wheel)
│ +Device: 1,15	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (  350/  nixbld)
│
│  Modify: 1970-01-01 00:00:01.000000000 +0000

Contents must be equal, but were not!

+: expected,   at /nix/store/c297dnq814lgxk0c7c81czbca8sjfcaa-dotnet-version.txt
-: unexpected, at /nix/store/3kly73n6lfl8zblm182vk4q6d752zxks-use-dotnet-from-env-fallback-test</pre>

tests.dotnet.use-dotnet-from-env.use-dotnet-path-env
<pre>Checking:
buildDotnetModule uses DOTNET_ROOT from dotnet in PATH in wrapper
--- /nix/store/q84gvjfbfjqiznbsir6l2rzidzwga546-use-dotnet-from-env-path-test
+++ /nix/store/c297dnq814lgxk0c7c81czbca8sjfcaa-dotnet-version.txt
├── stat {}
│ @@ -1,7 +1,7 @@
│
│    Size: 6         	Blocks: 8          IO Block: 4096   regular file
│ -Device: 1,15	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (    0/   wheel)
│ +Device: 1,15	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (  350/  nixbld)
│
│  Modify: 1970-01-01 00:00:01.000000000 +0000

Contents must be equal, but were not!

+: expected,   at /nix/store/c297dnq814lgxk0c7c81czbca8sjfcaa-dotnet-version.txt
-: unexpected, at /nix/store/q84gvjfbfjqiznbsir6l2rzidzwga546-use-dotnet-from-env-path-test</pre>

tests.dotnet.use-dotnet-from-env.use-dotnet-root-env
<pre>Checking:
buildDotnetModule uses DOTNET_ROOT from environment in wrapper
--- /nix/store/w1687d7kxhj7q5rypm5a7h5j6wk80mfv-use-dotnet-from-env-root-test
+++ /nix/store/c297dnq814lgxk0c7c81czbca8sjfcaa-dotnet-version.txt
├── stat {}
│ @@ -1,7 +1,7 @@
│
│    Size: 6         	Blocks: 8          IO Block: 4096   regular file
│ -Device: 1,15	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (    0/   wheel)
│ +Device: 1,15	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (  350/  nixbld)
│
│  Modify: 1970-01-01 00:00:01.000000000 +0000

Contents must be equal, but were not!

+: expected,   at /nix/store/c297dnq814lgxk0c7c81czbca8sjfcaa-dotnet-version.txt
-: unexpected, at /nix/store/w1687d7kxhj7q5rypm5a7h5j6wk80mfv-use-dotnet-from-env-root-test</pre>
