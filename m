From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Backport 504538 to release 25.11
Date: Mon, 20 Apr 2026 13:21:45 +0000
Message-ID: <511181.c4281109365@nixpkgs.nixlore.dev>
In-Reply-To: <511181@nixpkgs.nixlore.dev>
References: <511181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511181#issuecomment-4281109365
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 511181`
Commit: `dc92feb2db56dd834d9a12c2ea46cf1f781bb48f`

---
### `aarch64-darwin`

  :fast_forward: 14 packages marked as broken and skipped:

- dotnet-sdk_6
- dotnet-sdk_7
- dotnetCorePackages.sdk_6_0-bin
- dotnetCorePackages.sdk_6_0_1xx-bin
- dotnetCorePackages.sdk_6_0_4xx-bin
- dotnetCorePackages.sdk_7_0-bin
- dotnetCorePackages.sdk_7_0_1xx-bin
- dotnetCorePackages.sdk_7_0_3xx-bin
- dotnetCorePackages.sdk_7_0_4xx-bin
- python312Packages.pythonnet
- python312Packages.pythonnet.dist
- python313Packages.pythonnet
- python313Packages.pythonnet.dist
- tshock

  :x: 5 packages failed to build:

- knossosnet
- python312Packages.clr-loader
- python312Packages.clr-loader.dist
- python313Packages.clr-loader
- python313Packages.clr-loader.dist

  :white_check_mark: 173 packages built:

- archisteamfarm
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
- discordchatexporter-cli
- docfx
- dotnet-aspnetcore (dotnet-aspnetcore_8, dotnetCorePackages.aspnetcore_8_0, dotnetCorePackages.dotnet_8.aspnetcore)
- dotnet-aspnetcore.man (dotnet-aspnetcore_8.man, dotnetCorePackages.aspnetcore_8_0.man, dotnetCorePackages.dotnet_8.aspnetcore.man)
- dotnet-aspnetcore_10 (dotnetCorePackages.aspnetcore_10_0, dotnetCorePackages.dotnet_10_0_2xx.aspnetcore)
- dotnet-aspnetcore_10.man (dotnetCorePackages.aspnetcore_10_0.man, dotnetCorePackages.dotnet_10_0_2xx.aspnetcore.man)
- dotnet-aspnetcore_11 (dotnetCorePackages.aspnetcore_11_0, dotnetCorePackages.dotnet_11.aspnetcore)
- dotnet-aspnetcore_11.man (dotnetCorePackages.aspnetcore_11_0.man, dotnetCorePackages.dotnet_11.aspnetcore.man)
- dotnet-aspnetcore_9 (dotnetCorePackages.aspnetcore_9_0, dotnetCorePackages.dotnet_9.aspnetcore)
- dotnet-aspnetcore_9.man (dotnetCorePackages.aspnetcore_9_0.man, dotnetCorePackages.dotnet_9.aspnetcore.man)
- dotnet-ef
- dotnet-outdated
- dotnet-repl
- dotnet-runtime (dotnet-runtime_8, dotnetCorePackages.dotnet_8.runtime, dotnetCorePackages.runtime_8_0)
- dotnet-runtime.man (dotnet-runtime_8.man, dotnetCorePackages.dotnet_8.runtime.man, dotnetCorePackages.runtime_8_0.man)
- dotnet-runtime_10 (dotnetCorePackages.dotnet_10_0_2xx.runtime, dotnetCorePackages.runtime_10_0)
- dotnet-runtime_10.man (dotnetCorePackages.dotnet_10_0_2xx.runtime.man, dotnetCorePackages.runtime_10_0.man)
- dotnet-runtime_11 (dotnetCorePackages.dotnet_11.runtime, dotnetCorePackages.runtime_11_0)
- dotnet-runtime_11.man (dotnetCorePackages.dotnet_11.runtime.man, dotnetCorePackages.runtime_11_0.man)
- dotnet-runtime_9 (dotnetCorePackages.dotnet_9.runtime, dotnetCorePackages.runtime_9_0)
- dotnet-runtime_9.man (dotnetCorePackages.dotnet_9.runtime.man, dotnetCorePackages.runtime_9_0.man)
- dotnet-sdk (dotnet-sdk_8, dotnetCorePackages.sdk_8_0, dotnetCorePackages.sdk_8_0_4xx)
- dotnet-sdk_10 (dotnetCorePackages.dotnet_10_0_2xx.sdk, dotnetCorePackages.sdk_10_0, dotnetCorePackages.sdk_10_0-source, dotnetCorePackages.sdk_10_0_2xx)
- dotnet-sdk_10.man (dotnetCorePackages.dotnet_10_0_2xx.sdk.man, dotnetCorePackages.sdk_10_0-source.man, dotnetCorePackages.sdk_10_0.man, dotnetCorePackages.sdk_10_0_2xx.man)
- dotnet-sdk_11 (dotnetCorePackages.dotnet_11.sdk, dotnetCorePackages.sdk_11_0, dotnetCorePackages.sdk_11_0-source, dotnetCorePackages.sdk_11_0_1xx)
- dotnet-sdk_11.man (dotnetCorePackages.dotnet_11.sdk.man, dotnetCorePackages.sdk_11_0-source.man, dotnetCorePackages.sdk_11_0.man, dotnetCorePackages.sdk_11_0_1xx.man)
- dotnet-sdk_9 (dotnetCorePackages.sdk_9_0, dotnetCorePackages.sdk_9_0_3xx)
- dotnetCorePackages.aspnetcore_10_0-bin
- dotnetCorePackages.aspnetcore_11_0-bin
- dotnetCorePackages.aspnetcore_8_0-bin
- dotnetCorePackages.aspnetcore_9_0-bin
- dotnetCorePackages.dotnet_10.aspnetcore
- dotnetCorePackages.dotnet_10.aspnetcore.man
- dotnetCorePackages.dotnet_10.runtime
- dotnetCorePackages.dotnet_10.runtime.man
- dotnetCorePackages.sdk_10_0_1xx (dotnetCorePackages.dotnet_10.sdk)
- dotnetCorePackages.sdk_10_0_1xx.man (dotnetCorePackages.dotnet_10.sdk.man)
- dotnetCorePackages.dotnet_10.vmr
- dotnetCorePackages.dotnet_10.vmr.man
- dotnetCorePackages.dotnet_10_0_2xx.vmr
- dotnetCorePackages.dotnet_10_0_2xx.vmr.man
- dotnetCorePackages.dotnet_11.vmr
- dotnetCorePackages.dotnet_11.vmr.man
- dotnetCorePackages.sdk_8_0_1xx (dotnetCorePackages.dotnet_8.sdk)
- dotnetCorePackages.sdk_8_0_1xx.man (dotnetCorePackages.dotnet_8.sdk.man)
- dotnetCorePackages.dotnet_8.vmr
- dotnetCorePackages.dotnet_8.vmr.man
- dotnetCorePackages.sdk_9_0_1xx (dotnetCorePackages.dotnet_9.sdk)
- dotnetCorePackages.sdk_9_0_1xx.man (dotnetCorePackages.dotnet_9.sdk.man)
- dotnetCorePackages.dotnet_9.vmr
- dotnetCorePackages.dotnet_9.vmr.man
- dotnetCorePackages.generate-dotnet-sdk
- dotnetCorePackages.nugetPackageHook
- dotnetCorePackages.runtime_10_0-bin
- dotnetCorePackages.runtime_11_0-bin
- dotnetCorePackages.runtime_8_0-bin
- dotnetCorePackages.runtime_9_0-bin
- dotnetCorePackages.sdk_10_0-bin (dotnetCorePackages.sdk_10_0_2xx-bin)
- dotnetCorePackages.sdk_10_0_1xx-bin
- dotnetCorePackages.sdk_11_0-bin (dotnetCorePackages.sdk_11_0_1xx-bin)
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
- sbom-tool
- seq-cli
- skeditor
- slsk-batchdl
- smtp4dev
- sonarr
- sourcegit
- spotlight-downloader
- steam-lancache-prefill
- tests.dotnet.cross-target.sdk_10_0
- tests.dotnet.cross-target.sdk_8_0
- tests.dotnet.cross-target.sdk_9_0
- tests.dotnet.final-attrs.check-output
- tests.dotnet.final-attrs.output-matches-const
- tests.dotnet.final-attrs.override-has-no-effect
- tests.dotnet.final-attrs.override-modifies-output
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

knossosnet
<pre>/nix/store/vcyk4x83zbaj5xag442f2bsdkkhj03gb-dotnet-sdk-8.0.420/share/dotnet/sdk/8.0.420/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018:    at Microsoft.Build.BackEnd.TaskBuilder.ExecuteInstantiatedTask(TaskExecutionHost taskExecutionHost, TaskLoggingContext taskLoggingContext, TaskHost taskHost, ItemBucket bucket, TaskExecutionMode howToExecuteTask) [/nix/var/nix/builds/nix-77441-3722508478/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
  IonKiwi.lz4 -&gt; /nix/var/nix/builds/nix-77441-3722508478/source/IonKiwi.lz4/bin/Release/net8.0/IonKiwi.lz4.dll

Build FAILED.

/nix/store/vcyk4x83zbaj5xag442f2bsdkkhj03gb-dotnet-sdk-8.0.420/share/dotnet/sdk/8.0.420/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018: The &quot;GenerateDepsFile&quot; task failed unexpectedly. [/nix/var/nix/builds/nix-77441-3722508478/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
/nix/store/vcyk4x83zbaj5xag442f2bsdkkhj03gb-dotnet-sdk-8.0.420/share/dotnet/sdk/8.0.420/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018: System.IO.IOException: The process cannot access the file &#x27;/nix/var/nix/builds/nix-77441-3722508478/source/IonKiwi.lz4/bin/Release/net8.0/IonKiwi.lz4.deps.json&#x27; because it is being used by another process. [/nix/var/nix/builds/nix-77441-3722508478/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
/nix/store/vcyk4x83zbaj5xag442f2bsdkkhj03gb-dotnet-sdk-8.0.420/share/dotnet/sdk/8.0.420/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018:    at Microsoft.Win32.SafeHandles.SafeFileHandle.Init(String path, FileMode mode, FileAccess access, FileShare share, FileOptions options, Int64 preallocationSize, Int64&amp; fileLength, UnixFileMode&amp; filePermissions) [/nix/var/nix/builds/nix-77441-3722508478/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
/nix/store/vcyk4x83zbaj5xag442f2bsdkkhj03gb-dotnet-sdk-8.0.420/share/dotnet/sdk/8.0.420/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018:    at Microsoft.Win32.SafeHandles.SafeFileHandle.Open(String fullPath, FileMode mode, FileAccess access, FileShare share, FileOptions options, Int64 preallocationSize, UnixFileMode openPermissions, Int64&amp; fileLength, UnixFileMode&amp; filePermissions, Boolean failForSymlink, Boolean&amp; wasSymlink, Func`4 createOpenException) [/nix/var/nix/builds/nix-77441-3722508478/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
/nix/store/vcyk4x83zbaj5xag442f2bsdkkhj03gb-dotnet-sdk-8.0.420/share/dotnet/sdk/8.0.420/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018:    at System.IO.Strategies.OSFileStreamStrategy..ctor(String path, FileMode mode, FileAccess access, FileShare share, FileOptions options, Int64 preallocationSize, Nullable`1 unixCreateMode) [/nix/var/nix/builds/nix-77441-3722508478/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
/nix/store/vcyk4x83zbaj5xag442f2bsdkkhj03gb-dotnet-sdk-8.0.420/share/dotnet/sdk/8.0.420/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018:    at System.IO.FileStream..ctor(String path, FileMode mode, FileAccess access, FileShare share, Int32 bufferSize, FileOptions options, Int64 preallocationSize) [/nix/var/nix/builds/nix-77441-3722508478/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
/nix/store/vcyk4x83zbaj5xag442f2bsdkkhj03gb-dotnet-sdk-8.0.420/share/dotnet/sdk/8.0.420/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018:    at System.IO.File.Create(String path) [/nix/var/nix/builds/nix-77441-3722508478/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
/nix/store/vcyk4x83zbaj5xag442f2bsdkkhj03gb-dotnet-sdk-8.0.420/share/dotnet/sdk/8.0.420/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018:    at Microsoft.NET.Build.Tasks.GenerateDepsFile.WriteDepsFile(String depsFilePath) [/nix/var/nix/builds/nix-77441-3722508478/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
/nix/store/vcyk4x83zbaj5xag442f2bsdkkhj03gb-dotnet-sdk-8.0.420/share/dotnet/sdk/8.0.420/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018:    at Microsoft.NET.Build.Tasks.TaskBase.Execute() [/nix/var/nix/builds/nix-77441-3722508478/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
/nix/store/vcyk4x83zbaj5xag442f2bsdkkhj03gb-dotnet-sdk-8.0.420/share/dotnet/sdk/8.0.420/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018:    at Microsoft.Build.BackEnd.TaskExecutionHost.Execute() [/nix/var/nix/builds/nix-77441-3722508478/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
/nix/store/vcyk4x83zbaj5xag442f2bsdkkhj03gb-dotnet-sdk-8.0.420/share/dotnet/sdk/8.0.420/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018:    at Microsoft.Build.BackEnd.TaskBuilder.ExecuteInstantiatedTask(TaskExecutionHost taskExecutionHost, TaskLoggingContext taskLoggingContext, TaskHost taskHost, ItemBucket bucket, TaskExecutionMode howToExecuteTask) [/nix/var/nix/builds/nix-77441-3722508478/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
    0 Warning(s)
    1 Error(s)

Time Elapsed 00:00:01.40</pre>

python312Packages.clr-loader
<pre>/nix/store/l53r62qc0rpcipvnvv6mhwgjf076i586-python3-3.12.13/lib/python3.12/multiprocessing/popen_spawn_posix.py:32: in __init__
    super().__init__(process_obj)
/nix/store/l53r62qc0rpcipvnvv6mhwgjf076i586-python3-3.12.13/lib/python3.12/multiprocessing/popen_fork.py:19: in __init__
    self._launch(process_obj)
/nix/store/l53r62qc0rpcipvnvv6mhwgjf076i586-python3-3.12.13/lib/python3.12/multiprocessing/popen_spawn_posix.py:47: in _launch
    reduction.dump(process_obj, fp)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

obj = &lt;SpawnProcess name=&#x27;SpawnProcess-1&#x27; parent=78720 initial&gt;
file = &lt;_io.BytesIO object at 0x106433dd0&gt;, protocol = None

    def dump(obj, file, protocol=None):
        &#x27;&#x27;&#x27;Replacement for pickle.dump() using ForkingPickler.&#x27;&#x27;&#x27;
&gt;       ForkingPickler(file, protocol).dump(obj)
E       _pickle.PicklingError: Can&#x27;t pickle &lt;function example_netstandard at 0x10607a5c0&gt;: it&#x27;s not the same object as test_common.example_netstandard

/nix/store/l53r62qc0rpcipvnvv6mhwgjf076i586-python3-3.12.13/lib/python3.12/multiprocessing/reduction.py:60: PicklingError
=========================== short test summary info ============================
FAILED tests/test_common.py::test_coreclr_properties - _pickle.PicklingError: Can&#x27;t pickle &lt;function example_netstandard at 0x1060...
============= 1 failed, 2 passed, 3 skipped, 4 deselected in 1.93s =============</pre>

python313Packages.clr-loader
<pre>/nix/store/h3l9h1vmbzvgs4x1ffl0pqbmzhlk89yl-python3-3.13.12/lib/python3.13/multiprocessing/popen_spawn_posix.py:32: in __init__
    super().__init__(process_obj)
/nix/store/h3l9h1vmbzvgs4x1ffl0pqbmzhlk89yl-python3-3.13.12/lib/python3.13/multiprocessing/popen_fork.py:20: in __init__
    self._launch(process_obj)
/nix/store/h3l9h1vmbzvgs4x1ffl0pqbmzhlk89yl-python3-3.13.12/lib/python3.13/multiprocessing/popen_spawn_posix.py:47: in _launch
    reduction.dump(process_obj, fp)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

obj = &lt;SpawnProcess name=&#x27;SpawnProcess-1&#x27; parent=79229 initial&gt;
file = &lt;_io.BytesIO object at 0x103f6bc40&gt;, protocol = None

    def dump(obj, file, protocol=None):
        &#x27;&#x27;&#x27;Replacement for pickle.dump() using ForkingPickler.&#x27;&#x27;&#x27;
&gt;       ForkingPickler(file, protocol).dump(obj)
E       _pickle.PicklingError: Can&#x27;t pickle &lt;function example_netstandard at 0x103b9fd80&gt;: it&#x27;s not the same object as test_common.example_netstandard

/nix/store/h3l9h1vmbzvgs4x1ffl0pqbmzhlk89yl-python3-3.13.12/lib/python3.13/multiprocessing/reduction.py:60: PicklingError
=========================== short test summary info ============================
FAILED tests/test_common.py::test_coreclr_properties - _pickle.PicklingError: Can&#x27;t pickle &lt;function example_netstandard at 0x103b...
============= 1 failed, 2 passed, 3 skipped, 4 deselected in 1.84s =============</pre>
