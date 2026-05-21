From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Backport 519768 to release 25.11
Date: Thu, 21 May 2026 11:48:34 +0000
Message-ID: <522311.c4507915681@nixpkgs.nixlore.dev>
In-Reply-To: <522311@nixpkgs.nixlore.dev>
References: <522311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522311#issuecomment-4507915681
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 522311`
Commit: `94b713302207228970f10a71a01beb66d4581397`

---
### `aarch64-darwin`

  :fast_forward: 20 packages marked as broken and skipped:

- dotnet-aspnetcore_6
- dotnet-aspnetcore_7
- dotnet-runtime_6
- dotnet-runtime_7
- dotnet-sdk_6
- dotnet-sdk_7
- dotnetCorePackages.aspnetcore_6_0-bin
- dotnetCorePackages.aspnetcore_7_0-bin
- dotnetCorePackages.runtime_6_0-bin
- dotnetCorePackages.runtime_7_0-bin
- dotnetCorePackages.sdk_6_0-bin
- dotnetCorePackages.sdk_6_0_1xx-bin
- dotnetCorePackages.sdk_6_0_4xx-bin
- dotnetCorePackages.sdk_7_0-bin
- dotnetCorePackages.sdk_7_0_1xx-bin
- dotnetCorePackages.sdk_7_0_3xx-bin
- dotnetCorePackages.sdk_7_0_4xx-bin
- python312Packages.pythonnet
- python313Packages.pythonnet
- tshock

  :x: 3 packages failed to build:

- knossosnet
- python312Packages.clr-loader
- python313Packages.clr-loader

  :white_check_mark: 148 packages built:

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
- dotnet-aspnetcore_10 (dotnetCorePackages.aspnetcore_10_0, dotnetCorePackages.dotnet_10_0_3xx.aspnetcore)
- dotnet-aspnetcore_11 (dotnetCorePackages.aspnetcore_11_0, dotnetCorePackages.dotnet_11.aspnetcore)
- dotnet-aspnetcore_9 (dotnetCorePackages.aspnetcore_9_0, dotnetCorePackages.dotnet_9.aspnetcore)
- dotnet-ef
- dotnet-outdated
- dotnet-repl
- dotnet-runtime (dotnet-runtime_8, dotnetCorePackages.dotnet_8.runtime, dotnetCorePackages.runtime_8_0)
- dotnet-runtime_10 (dotnetCorePackages.dotnet_10_0_3xx.runtime, dotnetCorePackages.runtime_10_0)
- dotnet-runtime_11 (dotnetCorePackages.dotnet_11.runtime, dotnetCorePackages.runtime_11_0)
- dotnet-runtime_9 (dotnetCorePackages.dotnet_9.runtime, dotnetCorePackages.runtime_9_0)
- dotnet-sdk (dotnet-sdk_8, dotnetCorePackages.sdk_8_0, dotnetCorePackages.sdk_8_0_4xx)
- dotnet-sdk_10 (dotnetCorePackages.dotnet_10_0_3xx.sdk, dotnetCorePackages.sdk_10_0, dotnetCorePackages.sdk_10_0-source, dotnetCorePackages.sdk_10_0_3xx)
- dotnet-sdk_11 (dotnetCorePackages.dotnet_11.sdk, dotnetCorePackages.sdk_11_0, dotnetCorePackages.sdk_11_0-source, dotnetCorePackages.sdk_11_0_1xx)
- dotnet-sdk_9 (dotnetCorePackages.sdk_9_0, dotnetCorePackages.sdk_9_0_3xx)
- dotnetCorePackages.aspnetcore_10_0-bin
- dotnetCorePackages.aspnetcore_11_0-bin
- dotnetCorePackages.aspnetcore_8_0-bin
- dotnetCorePackages.aspnetcore_9_0-bin
- dotnetCorePackages.dotnet_10.aspnetcore
- dotnetCorePackages.dotnet_10.runtime
- dotnetCorePackages.sdk_10_0_1xx (dotnetCorePackages.dotnet_10.sdk)
- dotnetCorePackages.dotnet_10.vmr
- dotnetCorePackages.dotnet_10_0_2xx.aspnetcore
- dotnetCorePackages.dotnet_10_0_2xx.runtime
- dotnetCorePackages.sdk_10_0_2xx (dotnetCorePackages.dotnet_10_0_2xx.sdk)
- dotnetCorePackages.dotnet_10_0_2xx.vmr
- dotnetCorePackages.dotnet_10_0_3xx.vmr
- dotnetCorePackages.dotnet_11.vmr
- dotnetCorePackages.sdk_8_0_1xx (dotnetCorePackages.dotnet_8.sdk)
- dotnetCorePackages.dotnet_8.vmr
- dotnetCorePackages.sdk_9_0_1xx (dotnetCorePackages.dotnet_9.sdk)
- dotnetCorePackages.dotnet_9.vmr
- dotnetCorePackages.runtime_10_0-bin
- dotnetCorePackages.runtime_11_0-bin
- dotnetCorePackages.runtime_8_0-bin
- dotnetCorePackages.runtime_9_0-bin
- dotnetCorePackages.sdk_10_0-bin (dotnetCorePackages.sdk_10_0_3xx-bin)
- dotnetCorePackages.sdk_10_0_1xx-bin
- dotnetCorePackages.sdk_10_0_2xx-bin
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
- prowlarr
- ps2patchelf
- python312Packages.pyppeteer-ng
- python313Packages.pyppeteer-ng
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
- upgrade-assistant
- vrcadvert
- vscode-extensions.ms-azuretools.vscode-bicep
- whisparr
- wiseunpacker
- yafc-ce

---

Error logs: `aarch64-darwin`

knossosnet
<pre>/nix/store/pw4gnahfc2nffrpj53rlqr0v1ka5zpgl-dotnet-sdk-8.0.421/share/dotnet/sdk/8.0.421/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018:    at Microsoft.Build.BackEnd.TaskBuilder.ExecuteInstantiatedTask(TaskExecutionHost taskExecutionHost, TaskLoggingContext taskLoggingContext, TaskHost taskHost, ItemBucket bucket, TaskExecutionMode howToExecuteTask) [/nix/var/nix/builds/nix-1472-1242026144/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
  VP.NET -&gt; /nix/var/nix/builds/nix-1472-1242026144/source/VP.NET/bin/Release/net8.0/VP.NET.dll

Build FAILED.

/nix/store/pw4gnahfc2nffrpj53rlqr0v1ka5zpgl-dotnet-sdk-8.0.421/share/dotnet/sdk/8.0.421/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018: The &quot;GenerateDepsFile&quot; task failed unexpectedly. [/nix/var/nix/builds/nix-1472-1242026144/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
/nix/store/pw4gnahfc2nffrpj53rlqr0v1ka5zpgl-dotnet-sdk-8.0.421/share/dotnet/sdk/8.0.421/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018: System.IO.IOException: The process cannot access the file &#x27;/nix/var/nix/builds/nix-1472-1242026144/source/IonKiwi.lz4/bin/Release/net8.0/IonKiwi.lz4.deps.json&#x27; because it is being used by another process. [/nix/var/nix/builds/nix-1472-1242026144/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
/nix/store/pw4gnahfc2nffrpj53rlqr0v1ka5zpgl-dotnet-sdk-8.0.421/share/dotnet/sdk/8.0.421/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018:    at Microsoft.Win32.SafeHandles.SafeFileHandle.Init(String path, FileMode mode, FileAccess access, FileShare share, FileOptions options, Int64 preallocationSize, Int64&amp; fileLength, UnixFileMode&amp; filePermissions) [/nix/var/nix/builds/nix-1472-1242026144/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
/nix/store/pw4gnahfc2nffrpj53rlqr0v1ka5zpgl-dotnet-sdk-8.0.421/share/dotnet/sdk/8.0.421/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018:    at Microsoft.Win32.SafeHandles.SafeFileHandle.Open(String fullPath, FileMode mode, FileAccess access, FileShare share, FileOptions options, Int64 preallocationSize, UnixFileMode openPermissions, Int64&amp; fileLength, UnixFileMode&amp; filePermissions, Boolean failForSymlink, Boolean&amp; wasSymlink, Func`4 createOpenException) [/nix/var/nix/builds/nix-1472-1242026144/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
/nix/store/pw4gnahfc2nffrpj53rlqr0v1ka5zpgl-dotnet-sdk-8.0.421/share/dotnet/sdk/8.0.421/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018:    at System.IO.Strategies.OSFileStreamStrategy..ctor(String path, FileMode mode, FileAccess access, FileShare share, FileOptions options, Int64 preallocationSize, Nullable`1 unixCreateMode) [/nix/var/nix/builds/nix-1472-1242026144/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
/nix/store/pw4gnahfc2nffrpj53rlqr0v1ka5zpgl-dotnet-sdk-8.0.421/share/dotnet/sdk/8.0.421/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018:    at System.IO.FileStream..ctor(String path, FileMode mode, FileAccess access, FileShare share, Int32 bufferSize, FileOptions options, Int64 preallocationSize) [/nix/var/nix/builds/nix-1472-1242026144/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
/nix/store/pw4gnahfc2nffrpj53rlqr0v1ka5zpgl-dotnet-sdk-8.0.421/share/dotnet/sdk/8.0.421/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018:    at System.IO.File.Create(String path) [/nix/var/nix/builds/nix-1472-1242026144/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
/nix/store/pw4gnahfc2nffrpj53rlqr0v1ka5zpgl-dotnet-sdk-8.0.421/share/dotnet/sdk/8.0.421/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018:    at Microsoft.NET.Build.Tasks.GenerateDepsFile.WriteDepsFile(String depsFilePath) [/nix/var/nix/builds/nix-1472-1242026144/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
/nix/store/pw4gnahfc2nffrpj53rlqr0v1ka5zpgl-dotnet-sdk-8.0.421/share/dotnet/sdk/8.0.421/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018:    at Microsoft.NET.Build.Tasks.TaskBase.Execute() [/nix/var/nix/builds/nix-1472-1242026144/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
/nix/store/pw4gnahfc2nffrpj53rlqr0v1ka5zpgl-dotnet-sdk-8.0.421/share/dotnet/sdk/8.0.421/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018:    at Microsoft.Build.BackEnd.TaskExecutionHost.Execute() [/nix/var/nix/builds/nix-1472-1242026144/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
/nix/store/pw4gnahfc2nffrpj53rlqr0v1ka5zpgl-dotnet-sdk-8.0.421/share/dotnet/sdk/8.0.421/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018:    at Microsoft.Build.BackEnd.TaskBuilder.ExecuteInstantiatedTask(TaskExecutionHost taskExecutionHost, TaskLoggingContext taskLoggingContext, TaskHost taskHost, ItemBucket bucket, TaskExecutionMode howToExecuteTask) [/nix/var/nix/builds/nix-1472-1242026144/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
    0 Warning(s)
    1 Error(s)

Time Elapsed 00:00:01.38</pre>

python312Packages.clr-loader
<pre>/nix/store/ika1rg8222brbdnnxwwljcd76y25csly-python3-3.12.13/lib/python3.12/multiprocessing/popen_spawn_posix.py:32: in __init__
    super().__init__(process_obj)
/nix/store/ika1rg8222brbdnnxwwljcd76y25csly-python3-3.12.13/lib/python3.12/multiprocessing/popen_fork.py:19: in __init__
    self._launch(process_obj)
/nix/store/ika1rg8222brbdnnxwwljcd76y25csly-python3-3.12.13/lib/python3.12/multiprocessing/popen_spawn_posix.py:47: in _launch
    reduction.dump(process_obj, fp)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

obj = &lt;SpawnProcess name=&#x27;SpawnProcess-1&#x27; parent=4353 initial&gt;
file = &lt;_io.BytesIO object at 0x105f57f10&gt;, protocol = None

    def dump(obj, file, protocol=None):
        &#x27;&#x27;&#x27;Replacement for pickle.dump() using ForkingPickler.&#x27;&#x27;&#x27;
&gt;       ForkingPickler(file, protocol).dump(obj)
E       _pickle.PicklingError: Can&#x27;t pickle &lt;function example_netstandard at 0x105bc25c0&gt;: it&#x27;s not the same object as test_common.example_netstandard

/nix/store/ika1rg8222brbdnnxwwljcd76y25csly-python3-3.12.13/lib/python3.12/multiprocessing/reduction.py:60: PicklingError
=========================== short test summary info ============================
FAILED tests/test_common.py::test_coreclr_properties - _pickle.PicklingError: Can&#x27;t pickle &lt;function example_netstandard at 0x105b...
============= 1 failed, 2 passed, 3 skipped, 4 deselected in 1.90s =============</pre>

python313Packages.clr-loader
<pre>/nix/store/p3p3jar7bxzsvfzwg215qv6l2h3z3n1m-python3-3.13.12/lib/python3.13/multiprocessing/popen_spawn_posix.py:32: in __init__
    super().__init__(process_obj)
/nix/store/p3p3jar7bxzsvfzwg215qv6l2h3z3n1m-python3-3.13.12/lib/python3.13/multiprocessing/popen_fork.py:20: in __init__
    self._launch(process_obj)
/nix/store/p3p3jar7bxzsvfzwg215qv6l2h3z3n1m-python3-3.13.12/lib/python3.13/multiprocessing/popen_spawn_posix.py:47: in _launch
    reduction.dump(process_obj, fp)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

obj = &lt;SpawnProcess name=&#x27;SpawnProcess-1&#x27; parent=4894 initial&gt;
file = &lt;_io.BytesIO object at 0x106a3fc90&gt;, protocol = None

    def dump(obj, file, protocol=None):
        &#x27;&#x27;&#x27;Replacement for pickle.dump() using ForkingPickler.&#x27;&#x27;&#x27;
&gt;       ForkingPickler(file, protocol).dump(obj)
E       _pickle.PicklingError: Can&#x27;t pickle &lt;function example_netstandard at 0x10666fd80&gt;: it&#x27;s not the same object as test_common.example_netstandard

/nix/store/p3p3jar7bxzsvfzwg215qv6l2h3z3n1m-python3-3.13.12/lib/python3.13/multiprocessing/reduction.py:60: PicklingError
=========================== short test summary info ============================
FAILED tests/test_common.py::test_coreclr_properties - _pickle.PicklingError: Can&#x27;t pickle &lt;function example_netstandard at 0x1066...
============= 1 failed, 2 passed, 3 skipped, 4 deselected in 1.87s =============</pre>
