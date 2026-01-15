From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [Backport release-25.11] dotnet: january 2026 releases #479908
Date: Thu, 15 Jan 2026 13:33:45 +0000
Message-ID: <480189.c3754862148@nixpkgs.nixlore.dev>
In-Reply-To: <480189@nixpkgs.nixlore.dev>
References: <480189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480189#issuecomment-3754862148
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 480189`
Commit: `dd8cf1e4d826d6d68df8e47f1ca77f2014e48e67`

---
### `aarch64-darwin`

  :fast_forward: 4 packages marked as broken and skipped:

- python312Packages.pythonnet
- python312Packages.pythonnet.dist
- python313Packages.pythonnet
- python313Packages.pythonnet.dist

  :x: 14 packages failed to build:

- discordchatexporter-cli
- knossosnet
- python312Packages.clr-loader
- python312Packages.clr-loader.dist
- python313Packages.clr-loader
- python313Packages.clr-loader.dist
- sbom-tool
- tests.dotnet.final-attrs.check-output
- tests.dotnet.final-attrs.override-has-no-effect
- tests.dotnet.final-attrs.override-modifies-output
- tests.dotnet.structured-attrs.check-output
- tests.dotnet.use-dotnet-from-env.fallback
- tests.dotnet.use-dotnet-from-env.use-dotnet-path-env
- tests.dotnet.use-dotnet-from-env.use-dotnet-root-env

  :white_check_mark: 139 packages built:

- ArchiSteamFarm
- assetripper
- autoPatchcilHook (dotnetCorePackages.autoPatchcilHook)
- avalonia-ilspy
- azure-functions-core-tools
- bicep
- bicep-lsp
- bililiverecorder
- binary-object-scanner
- blendfarm
- bms-to-osu
- boogie (dotnetPackages.Boogie)
- btcpayserver
- btcpayserver-altcoins
- changedetection-io
- changedetection-io.dist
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
- dotnetCorePackages.sdk_9_0-bin (dotnetCorePackages.sdk_9_0_3xx-bin)
- dotnetCorePackages.sdk_9_0_1xx-bin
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
- python312Packages.pyppeteer-ng
- python312Packages.pyppeteer-ng.dist
- python313Packages.pyppeteer-ng
- python313Packages.pyppeteer-ng.dist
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
- tests.writers.simple.fsharpNoNugetDeps
- tkmm
- tone
- torrentstream
- tt-smi
- tt-smi.dist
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
  Restored /nix/var/nix/builds/nix-23555-1935662316/source/DiscordChatExporter.Core/DiscordChatExporter.Core.csproj (in 131 ms).
  Restored /nix/var/nix/builds/nix-23555-1935662316/source/DiscordChatExporter.Cli/DiscordChatExporter.Cli.csproj (in 131 ms).
Finished dotnetConfigureHook
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing dotnetBuildHook
===/nix/store/lphh9y7kzrfkabhz1viyvn47nvfhcvsc-dotnet-sdk-8.0.417/share/dotnet/sdk/8.0.417/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.RuntimeIdentifierInference.targets(198,38): error MSB4184: The expression &quot;[MSBuild]::VersionLessThan(&#x27;&#x27;, 6.0)&quot; cannot be evaluated. Version string was not in a correct format. [/nix/var/nix/builds/nix-23555-1935662316/source/DiscordChatExporter.Core/DiscordChatExporter.Core.csproj]

Build FAILED.

/nix/store/lphh9y7kzrfkabhz1viyvn47nvfhcvsc-dotnet-sdk-8.0.417/share/dotnet/sdk/8.0.417/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.RuntimeIdentifierInference.targets(198,38): error MSB4184: The expression &quot;[MSBuild]::VersionLessThan(&#x27;&#x27;, 6.0)&quot; cannot be evaluated. Version string was not in a correct format. [/nix/var/nix/builds/nix-23555-1935662316/source/DiscordChatExporter.Core/DiscordChatExporter.Core.csproj]
    0 Warning(s)
    1 Error(s)

Time Elapsed 00:00:00.47</pre>

knossosnet
<pre>/nix/store/lphh9y7kzrfkabhz1viyvn47nvfhcvsc-dotnet-sdk-8.0.417/share/dotnet/sdk/8.0.417/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018:    at Microsoft.Build.BackEnd.TaskBuilder.ExecuteInstantiatedTask(TaskExecutionHost taskExecutionHost, TaskLoggingContext taskLoggingContext, TaskHost taskHost, ItemBucket bucket, TaskExecutionMode howToExecuteTask) [/nix/var/nix/builds/nix-23555-1935662325/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
  IonKiwi.lz4 -&gt; /nix/var/nix/builds/nix-23555-1935662325/source/IonKiwi.lz4/bin/Release/net8.0/IonKiwi.lz4.dll

Build FAILED.

/nix/store/lphh9y7kzrfkabhz1viyvn47nvfhcvsc-dotnet-sdk-8.0.417/share/dotnet/sdk/8.0.417/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018: The &quot;GenerateDepsFile&quot; task failed unexpectedly. [/nix/var/nix/builds/nix-23555-1935662325/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
/nix/store/lphh9y7kzrfkabhz1viyvn47nvfhcvsc-dotnet-sdk-8.0.417/share/dotnet/sdk/8.0.417/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018: System.IO.IOException: The process cannot access the file &#x27;/nix/var/nix/builds/nix-23555-1935662325/source/IonKiwi.lz4/bin/Release/net8.0/IonKiwi.lz4.deps.json&#x27; because it is being used by another process. [/nix/var/nix/builds/nix-23555-1935662325/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
/nix/store/lphh9y7kzrfkabhz1viyvn47nvfhcvsc-dotnet-sdk-8.0.417/share/dotnet/sdk/8.0.417/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018:    at Microsoft.Win32.SafeHandles.SafeFileHandle.Init(String path, FileMode mode, FileAccess access, FileShare share, FileOptions options, Int64 preallocationSize, Int64&amp; fileLength, UnixFileMode&amp; filePermissions) [/nix/var/nix/builds/nix-23555-1935662325/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
/nix/store/lphh9y7kzrfkabhz1viyvn47nvfhcvsc-dotnet-sdk-8.0.417/share/dotnet/sdk/8.0.417/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018:    at Microsoft.Win32.SafeHandles.SafeFileHandle.Open(String fullPath, FileMode mode, FileAccess access, FileShare share, FileOptions options, Int64 preallocationSize, UnixFileMode openPermissions, Int64&amp; fileLength, UnixFileMode&amp; filePermissions, Boolean failForSymlink, Boolean&amp; wasSymlink, Func`4 createOpenException) [/nix/var/nix/builds/nix-23555-1935662325/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
/nix/store/lphh9y7kzrfkabhz1viyvn47nvfhcvsc-dotnet-sdk-8.0.417/share/dotnet/sdk/8.0.417/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018:    at System.IO.Strategies.OSFileStreamStrategy..ctor(String path, FileMode mode, FileAccess access, FileShare share, FileOptions options, Int64 preallocationSize, Nullable`1 unixCreateMode) [/nix/var/nix/builds/nix-23555-1935662325/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
/nix/store/lphh9y7kzrfkabhz1viyvn47nvfhcvsc-dotnet-sdk-8.0.417/share/dotnet/sdk/8.0.417/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018:    at System.IO.FileStream..ctor(String path, FileMode mode, FileAccess access, FileShare share, Int32 bufferSize, FileOptions options, Int64 preallocationSize) [/nix/var/nix/builds/nix-23555-1935662325/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
/nix/store/lphh9y7kzrfkabhz1viyvn47nvfhcvsc-dotnet-sdk-8.0.417/share/dotnet/sdk/8.0.417/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018:    at System.IO.File.Create(String path) [/nix/var/nix/builds/nix-23555-1935662325/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
/nix/store/lphh9y7kzrfkabhz1viyvn47nvfhcvsc-dotnet-sdk-8.0.417/share/dotnet/sdk/8.0.417/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018:    at Microsoft.NET.Build.Tasks.GenerateDepsFile.WriteDepsFile(String depsFilePath) [/nix/var/nix/builds/nix-23555-1935662325/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
/nix/store/lphh9y7kzrfkabhz1viyvn47nvfhcvsc-dotnet-sdk-8.0.417/share/dotnet/sdk/8.0.417/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018:    at Microsoft.NET.Build.Tasks.TaskBase.Execute() [/nix/var/nix/builds/nix-23555-1935662325/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
/nix/store/lphh9y7kzrfkabhz1viyvn47nvfhcvsc-dotnet-sdk-8.0.417/share/dotnet/sdk/8.0.417/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018:    at Microsoft.Build.BackEnd.TaskExecutionHost.Execute() [/nix/var/nix/builds/nix-23555-1935662325/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
/nix/store/lphh9y7kzrfkabhz1viyvn47nvfhcvsc-dotnet-sdk-8.0.417/share/dotnet/sdk/8.0.417/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018:    at Microsoft.Build.BackEnd.TaskBuilder.ExecuteInstantiatedTask(TaskExecutionHost taskExecutionHost, TaskLoggingContext taskLoggingContext, TaskHost taskHost, ItemBucket bucket, TaskExecutionMode howToExecuteTask) [/nix/var/nix/builds/nix-23555-1935662325/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
    0 Warning(s)
    1 Error(s)

Time Elapsed 00:00:01.17</pre>

python312Packages.clr-loader
<pre>/nix/store/47pv2m9ykvr8fqb14mkniqqbs5rpa1sj-python3-3.12.12/lib/python3.12/multiprocessing/popen_spawn_posix.py:32: in __init__
    super().__init__(process_obj)
/nix/store/47pv2m9ykvr8fqb14mkniqqbs5rpa1sj-python3-3.12.12/lib/python3.12/multiprocessing/popen_fork.py:19: in __init__
    self._launch(process_obj)
/nix/store/47pv2m9ykvr8fqb14mkniqqbs5rpa1sj-python3-3.12.12/lib/python3.12/multiprocessing/popen_spawn_posix.py:47: in _launch
    reduction.dump(process_obj, fp)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

obj = &lt;SpawnProcess name=&#x27;SpawnProcess-1&#x27; parent=29306 initial&gt;
file = &lt;_io.BytesIO object at 0x102acbce0&gt;, protocol = None

    def dump(obj, file, protocol=None):
        &#x27;&#x27;&#x27;Replacement for pickle.dump() using ForkingPickler.&#x27;&#x27;&#x27;
&gt;       ForkingPickler(file, protocol).dump(obj)
E       _pickle.PicklingError: Can&#x27;t pickle &lt;function example_netstandard at 0x1026f65c0&gt;: it&#x27;s not the same object as test_common.example_netstandard

/nix/store/47pv2m9ykvr8fqb14mkniqqbs5rpa1sj-python3-3.12.12/lib/python3.12/multiprocessing/reduction.py:60: PicklingError
=========================== short test summary info ============================
FAILED tests/test_common.py::test_coreclr_properties - _pickle.PicklingError: Can&#x27;t pickle &lt;function example_netstandard at 0x1026...
============= 1 failed, 2 passed, 3 skipped, 4 deselected in 1.81s =============</pre>

python313Packages.clr-loader
<pre>/nix/store/harvwv14nmfr4ci99s7lypjcm1jw2fq8-python3-3.13.11/lib/python3.13/multiprocessing/popen_spawn_posix.py:32: in __init__
    super().__init__(process_obj)
/nix/store/harvwv14nmfr4ci99s7lypjcm1jw2fq8-python3-3.13.11/lib/python3.13/multiprocessing/popen_fork.py:20: in __init__
    self._launch(process_obj)
/nix/store/harvwv14nmfr4ci99s7lypjcm1jw2fq8-python3-3.13.11/lib/python3.13/multiprocessing/popen_spawn_posix.py:47: in _launch
    reduction.dump(process_obj, fp)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

obj = &lt;SpawnProcess name=&#x27;SpawnProcess-1&#x27; parent=30251 initial&gt;
file = &lt;_io.BytesIO object at 0x102073790&gt;, protocol = None

    def dump(obj, file, protocol=None):
        &#x27;&#x27;&#x27;Replacement for pickle.dump() using ForkingPickler.&#x27;&#x27;&#x27;
&gt;       ForkingPickler(file, protocol).dump(obj)
E       _pickle.PicklingError: Can&#x27;t pickle &lt;function example_netstandard at 0x101cbbb00&gt;: it&#x27;s not the same object as test_common.example_netstandard

/nix/store/harvwv14nmfr4ci99s7lypjcm1jw2fq8-python3-3.13.11/lib/python3.13/multiprocessing/reduction.py:60: PicklingError
=========================== short test summary info ============================
FAILED tests/test_common.py::test_coreclr_properties - _pickle.PicklingError: Can&#x27;t pickle &lt;function example_netstandard at 0x101c...
============= 1 failed, 2 passed, 3 skipped, 4 deselected in 1.82s =============</pre>

sbom-tool
<pre>  Restored /nix/var/nix/builds/nix-23555-1935662330/source/src/Microsoft.Sbom.Parsers.Spdx30SbomParser/Microsoft.Sbom.Parsers.Spdx30SbomParser.csproj (in 134 ms).
  Restored /nix/var/nix/builds/nix-23555-1935662330/source/src/Microsoft.Sbom.Extensions/Microsoft.Sbom.Extensions.csproj (in 134 ms).
  Restored /nix/var/nix/builds/nix-23555-1935662330/source/src/Microsoft.Sbom.Contracts/Microsoft.Sbom.Contracts.csproj (in 134 ms).
  Restored /nix/var/nix/builds/nix-23555-1935662330/source/src/Microsoft.Sbom.Common/Microsoft.Sbom.Common.csproj (in 134 ms).
  Restored /nix/var/nix/builds/nix-23555-1935662330/source/src/Microsoft.Sbom.Extensions.DependencyInjection/Microsoft.Sbom.Extensions.DependencyInjection.csproj (in 325 ms).
  Restored /nix/var/nix/builds/nix-23555-1935662330/source/src/Microsoft.Sbom.Api/Microsoft.Sbom.Api.csproj (in 325 ms).
  Restored /nix/var/nix/builds/nix-23555-1935662330/source/src/Microsoft.Sbom.Tool/Microsoft.Sbom.Tool.csproj (in 338 ms).
Finished dotnetConfigureHook
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing dotnetBuildHook
===/nix/var/nix/builds/nix-23555-1935662330/source/src/Microsoft.Sbom.Contracts/Contracts/Enums/AlgorithmName.cs(22,34): error IDE0044: Make field readonly (https://learn.microsoft.com/dotnet/fundamentals/code-analysis/style-rules/ide0044) [/nix/var/nix/builds/nix-23555-1935662330/source/src/Microsoft.Sbom.Contracts/Microsoft.Sbom.Contracts.csproj::TargetFramework=net8.0]

Build FAILED.

/nix/var/nix/builds/nix-23555-1935662330/source/src/Microsoft.Sbom.Contracts/Contracts/Enums/AlgorithmName.cs(22,34): error IDE0044: Make field readonly (https://learn.microsoft.com/dotnet/fundamentals/code-analysis/style-rules/ide0044) [/nix/var/nix/builds/nix-23555-1935662330/source/src/Microsoft.Sbom.Contracts/Microsoft.Sbom.Contracts.csproj::TargetFramework=net8.0]
    0 Warning(s)
    1 Error(s)

Time Elapsed 00:00:02.25</pre>

tests.dotnet.final-attrs.check-output
<pre>Checking:
buildDotnetModule produces the expected output when called with a recursive function
--- /nix/store/v7jpbklnk17viimap1qgg8fmn2a5qizp-dotnet-final-attrs-test-rec-output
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
-: unexpected, at /nix/store/v7jpbklnk17viimap1qgg8fmn2a5qizp-dotnet-final-attrs-test-rec-output</pre>

tests.dotnet.final-attrs.override-has-no-effect
<pre>Checking:
buildDotnetModule produces the expected output when called with a recursive function
--- /nix/store/6bmy48hadivp3m7ksyrrqam2jcd2xzps-dotnet-final-attrs-test-override-const-output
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
-: unexpected, at /nix/store/6bmy48hadivp3m7ksyrrqam2jcd2xzps-dotnet-final-attrs-test-override-const-output</pre>

tests.dotnet.final-attrs.override-modifies-output
<pre>Checking:
buildDotnetModule produces the expected output when called with a recursive function
--- /nix/store/3dw9sh4lq3xy86ikmnvyp521wzvp0fkr-dotnet-final-attrs-test-override-rec-output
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
-: unexpected, at /nix/store/3dw9sh4lq3xy86ikmnvyp521wzvp0fkr-dotnet-final-attrs-test-override-rec-output</pre>

tests.dotnet.structured-attrs.check-output
<pre>Checking:
buildDotnetModule sets AssemblyCopyrightAttribute with structured attributes
--- /nix/store/r3gw9mqki70yc80hw0im016fnbjb4fs1-dotnet-structured-attrs-test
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
-: unexpected, at /nix/store/r3gw9mqki70yc80hw0im016fnbjb4fs1-dotnet-structured-attrs-test</pre>

tests.dotnet.use-dotnet-from-env.fallback
<pre>Checking:
buildDotnetModule sets fallback DOTNET_ROOT in wrapper
--- /nix/store/hp3n6b0kvwfgl31z58hq9kmnhvrgcnb5-use-dotnet-from-env-fallback-test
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
-: unexpected, at /nix/store/hp3n6b0kvwfgl31z58hq9kmnhvrgcnb5-use-dotnet-from-env-fallback-test</pre>

tests.dotnet.use-dotnet-from-env.use-dotnet-path-env
<pre>Checking:
buildDotnetModule uses DOTNET_ROOT from dotnet in PATH in wrapper
--- /nix/store/2r6l0i03i2cb95cdwa3bl6sp0bdfcyb0-use-dotnet-from-env-path-test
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
-: unexpected, at /nix/store/2r6l0i03i2cb95cdwa3bl6sp0bdfcyb0-use-dotnet-from-env-path-test</pre>

tests.dotnet.use-dotnet-from-env.use-dotnet-root-env
<pre>Checking:
buildDotnetModule uses DOTNET_ROOT from environment in wrapper
--- /nix/store/9ncqpnxaph97gcwd60lybscg9jh5yrdh-use-dotnet-from-env-root-test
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
-: unexpected, at /nix/store/9ncqpnxaph97gcwd60lybscg9jh5yrdh-use-dotnet-from-env-root-test</pre>
