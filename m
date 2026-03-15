From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] dotnet: march 2026 releases
Date: Sun, 15 Mar 2026 19:51:53 +0000
Message-ID: <499865.c4063767377@nixpkgs.nixlore.dev>
In-Reply-To: <499865@nixpkgs.nixlore.dev>
References: <499865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499865#issuecomment-4063767377
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 499865`
Commit: `01c9314d64ebfce35bb5f8feff4d921b3a7684d2`

---
### `aarch64-darwin`

  :x: 7 packages failed to build:

- azure-functions-core-tools
- jj-pre-push
- jj-pre-push.dist
- libation
- lidarr
- tt-smi
- tt-smi.dist

  :white_check_mark: 251 packages built:

- archisteamfarm
- assetripper
- autoPatchcilHook (dotnetCorePackages.autoPatchcilHook)
- avalonia-ilspy
- azure-artifacts-credprovider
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
- dotnet-sdk_10 (dotnetCorePackages.dotnet_10_0_2xx.sdk, dotnetCorePackages.sdk_10_0, dotnetCorePackages.sdk_10_0_2xx)
- dotnet-sdk_10.man (dotnetCorePackages.dotnet_10_0_2xx.sdk.man, dotnetCorePackages.sdk_10_0.man, dotnetCorePackages.sdk_10_0_2xx.man)
- dotnet-sdk_11 (dotnetCorePackages.dotnet_11.sdk, dotnetCorePackages.sdk_11_0, dotnetCorePackages.sdk_11_0-source, dotnetCorePackages.sdk_11_0_1xx)
- dotnet-sdk_11.man (dotnetCorePackages.dotnet_11.sdk.man, dotnetCorePackages.sdk_11_0-source.man, dotnetCorePackages.sdk_11_0.man, dotnetCorePackages.sdk_11_0_1xx.man)
- dotnet-sdk_9 (dotnetCorePackages.sdk_9_0, dotnetCorePackages.sdk_9_0_3xx)
- dotnetCorePackages.aspnetcore_10_0-bin
- dotnetCorePackages.aspnetcore_11_0-bin
- dotnetCorePackages.aspnetcore_8_0-bin
- dotnetCorePackages.aspnetcore_9_0-bin
- dotnetCorePackages.dotnet_10.aspnetcore
- dotnetCorePackages.dotnet_10.aspnetcore.man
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
- dotnetCorePackages.dotnet_10.runtime
- dotnetCorePackages.dotnet_10.runtime.man
- dotnetCorePackages.sdk_10_0_1xx (dotnetCorePackages.dotnet_10.sdk)
- dotnetCorePackages.sdk_10_0_1xx.man (dotnetCorePackages.dotnet_10.sdk.man)
- dotnetCorePackages.dotnet_10.vmr
- dotnetCorePackages.dotnet_10.vmr.man
- dotnetCorePackages.dotnet_10_0_2xx.packages.Microsoft-AspNetCore-App-Ref
- dotnetCorePackages.dotnet_10_0_2xx.packages.Microsoft-AspNetCore-App-Runtime-osx-arm64
- dotnetCorePackages.dotnet_10_0_2xx.packages.Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_10_0_2xx.packages.Microsoft-NET-ILLink-Tasks
- dotnetCorePackages.dotnet_10_0_2xx.packages.Microsoft-NETCore-App-Crossgen2-osx-arm64
- dotnetCorePackages.dotnet_10_0_2xx.packages.Microsoft-NETCore-App-Host-osx-arm64
- dotnetCorePackages.dotnet_10_0_2xx.packages.Microsoft-NETCore-App-Ref
- dotnetCorePackages.dotnet_10_0_2xx.packages.Microsoft-NETCore-App-Runtime-NativeAOT-osx-arm64
- dotnetCorePackages.dotnet_10_0_2xx.packages.Microsoft-NETCore-App-Runtime-osx-arm64
- dotnetCorePackages.dotnet_10_0_2xx.packages.Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_10_0_2xx.packages.runtime-osx-arm64-Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_10_0_2xx.packages.runtime-osx-arm64-Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_10_0_2xx.vmr
- dotnetCorePackages.dotnet_10_0_2xx.vmr.man
- dotnetCorePackages.dotnet_11.packages.Microsoft-AspNetCore-App-Ref
- dotnetCorePackages.dotnet_11.packages.Microsoft-AspNetCore-App-Runtime-osx-arm64
- dotnetCorePackages.dotnet_11.packages.Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_11.packages.Microsoft-NET-ILLink-Tasks
- dotnetCorePackages.dotnet_11.packages.Microsoft-NETCore-App-Crossgen2-osx-arm64
- dotnetCorePackages.dotnet_11.packages.Microsoft-NETCore-App-Host-osx-arm64
- dotnetCorePackages.dotnet_11.packages.Microsoft-NETCore-App-Ref
- dotnetCorePackages.dotnet_11.packages.Microsoft-NETCore-App-Runtime-NativeAOT-osx-arm64
- dotnetCorePackages.dotnet_11.packages.Microsoft-NETCore-App-Runtime-osx-arm64
- dotnetCorePackages.dotnet_11.packages.Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_11.packages.runtime-osx-arm64-Microsoft-DotNet-ILCompiler
- dotnetCorePackages.dotnet_11.packages.runtime-osx-arm64-Microsoft-NETCore-DotNetAppHost
- dotnetCorePackages.dotnet_11.vmr
- dotnetCorePackages.dotnet_11.vmr.man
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
- downkyicore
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
- godot-mono (godotPackages.godot-mono, godotPackages_4.godot-mono, godotPackages_4_6.godot-mono, godot_4-mono, godot_4_6-mono)
- godot-mono.man (godotPackages.godot-mono.man, godotPackages_4.godot-mono.man, godotPackages_4_6.godot-mono.man, godot_4-mono.man, godot_4_6-mono.man)
- godot_4_5-mono (godotPackages_4_5.godot-mono)
- godot_4_5-mono.man (godotPackages_4_5.godot-mono.man)
- ilspycmd
- imewlconverter
- immichframe
- jackett
- jellyfin
- juniper
- knossosnet
- liborbispkg-pkgtool
- luarenamer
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
- pixieditor
- pre-commit
- pre-commit.dist
- prowlarr
- ps2patchelf
- python313Packages.clr-loader
- python313Packages.clr-loader.dist
- python313Packages.pyppeteer-ng
- python313Packages.pyppeteer-ng.dist
- python313Packages.pythonnet
- python313Packages.pythonnet.dist
- python313Packages.reflex
- python313Packages.reflex-chakra
- python313Packages.reflex-chakra.dist
- python313Packages.reflex.dist
- python314Packages.pyppeteer-ng
- python314Packages.pyppeteer-ng.dist
- python314Packages.reflex
- python314Packages.reflex-chakra
- python314Packages.reflex-chakra.dist
- python314Packages.reflex.dist
- radarr
- recyclarr
- rockstarlang
- roslyn
- roslyn-ls
- ryubing
- rzls
- sbom-tool
- seq-cli
- shoko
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
- tshock
- upgrade-assistant
- vrcadvert
- vscode-extensions.ms-azuretools.vscode-bicep
- whisparr
- wiseunpacker
- yafc-ce

---

Error logs: `aarch64-darwin`

azure-functions-core-tools
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Executing dotnetConfigureHook
=========  Determining projects to restore...
  Restored /nix/var/nix/builds/nix-96351-267854959/source/src/GoZipTool/GoZipTool.csproj (in 37 ms).
/nix/var/nix/builds/nix-96351-267854959/source/src/Cli/func/Azure.Functions.Cli.csproj : error NU1102: Unable to find package Microsoft.NETCore.App.Ref with version (= 8.0.25)
/nix/var/nix/builds/nix-96351-267854959/source/src/Cli/func/Azure.Functions.Cli.csproj : error NU1102:   - Found 3 version(s) in _nix [ Nearest version: 9.0.13 ]
/nix/var/nix/builds/nix-96351-267854959/source/src/Cli/func/Azure.Functions.Cli.csproj : error NU1102:   - Found 0 version(s) in /nix/store/qwkpfhhj41q6r4laybb0mzwzc4x0k15y-dotnet-sdk-10.0.201/share/dotnet/library-packs
/nix/var/nix/builds/nix-96351-267854959/source/src/Cli/func/Azure.Functions.Cli.csproj : error NU1102: Unable to find package Microsoft.NETCore.App.Runtime.osx-arm64 with version (= 8.0.25)
/nix/var/nix/builds/nix-96351-267854959/source/src/Cli/func/Azure.Functions.Cli.csproj : error NU1102:   - Found 3 version(s) in _nix [ Nearest version: 9.0.13 ]
/nix/var/nix/builds/nix-96351-267854959/source/src/Cli/func/Azure.Functions.Cli.csproj : error NU1102:   - Found 0 version(s) in /nix/store/qwkpfhhj41q6r4laybb0mzwzc4x0k15y-dotnet-sdk-10.0.201/share/dotnet/library-packs
/nix/var/nix/builds/nix-96351-267854959/source/src/Cli/func/Azure.Functions.Cli.csproj : error NU1102: Unable to find package Microsoft.AspNetCore.App.Ref with version (= 8.0.25)
/nix/var/nix/builds/nix-96351-267854959/source/src/Cli/func/Azure.Functions.Cli.csproj : error NU1102:   - Found 3 version(s) in _nix [ Nearest version: 9.0.13 ]
/nix/var/nix/builds/nix-96351-267854959/source/src/Cli/func/Azure.Functions.Cli.csproj : error NU1102:   - Found 0 version(s) in /nix/store/qwkpfhhj41q6r4laybb0mzwzc4x0k15y-dotnet-sdk-10.0.201/share/dotnet/library-packs
/nix/var/nix/builds/nix-96351-267854959/source/src/Cli/func/Azure.Functions.Cli.csproj : error NU1102: Unable to find package Microsoft.AspNetCore.App.Runtime.osx-arm64 with version (= 8.0.25)
/nix/var/nix/builds/nix-96351-267854959/source/src/Cli/func/Azure.Functions.Cli.csproj : error NU1102:   - Found 3 version(s) in _nix [ Nearest version: 9.0.13 ]
/nix/var/nix/builds/nix-96351-267854959/source/src/Cli/func/Azure.Functions.Cli.csproj : error NU1102:   - Found 0 version(s) in /nix/store/qwkpfhhj41q6r4laybb0mzwzc4x0k15y-dotnet-sdk-10.0.201/share/dotnet/library-packs
/nix/var/nix/builds/nix-96351-267854959/source/src/Cli/func/Azure.Functions.Cli.csproj : error NU1102: Unable to find package Microsoft.NETCore.App.Host.osx-arm64 with version (= 8.0.25)
/nix/var/nix/builds/nix-96351-267854959/source/src/Cli/func/Azure.Functions.Cli.csproj : error NU1102:   - Found 3 version(s) in _nix [ Nearest version: 9.0.13 ]
/nix/var/nix/builds/nix-96351-267854959/source/src/Cli/func/Azure.Functions.Cli.csproj : error NU1102:   - Found 0 version(s) in /nix/store/qwkpfhhj41q6r4laybb0mzwzc4x0k15y-dotnet-sdk-10.0.201/share/dotnet/library-packs
  Failed to restore /nix/var/nix/builds/nix-96351-267854959/source/src/Cli/func/Azure.Functions.Cli.csproj (in 760 ms).</pre>

jj-pre-push
<pre>│   106 │   &quot;&quot;&quot;Get the shell that the supplied pid or os.getpid() is running i │
│   107 │   pid = str(pid or os.getpid())                                      │
│ ❱ 108 │   for proc_args, _, _ in _iter_process_parents(pid, max_depth):      │
│   109 │   │   shell = _get_shell(*proc_args)                                 │
│   110 │   │   if shell:                                                      │
│   111 │   │   │   return shell                                               │
│                                                                              │
│ /nix/store/grhcsa8xmni83l9rxfi0x26zgyfgyk7m-python3.13-shellingham-1.5.4/lib │
│ /python3.13/site-packages/shellingham/posix/ps.py:20 in iter_process_parents │
│                                                                              │
│   17 │   except OSError as e:  # Python 2-compatible FileNotFoundError.      │
│   18 │   │   if e.errno != errno.ENOENT:                                     │
│   19 │   │   │   raise                                                       │
│ ❱ 20 │   │   raise PsNotAvailable(&quot;ps not found&quot;)                            │
│   21 │   except subprocess.CalledProcessError as e:                          │
│   22 │   │   # `ps` can return 1 if the process list is completely empty.    │
│   23 │   │   # (sarugaku/shellingham#15)                                     │
╰──────────────────────────────────────────────────────────────────────────────╯
PsNotAvailable: ps not found
ERROR: installShellCompletion: installShellCompletion: installed shell completion file `/nix/store/zp9pmla1idvlz58x86b33kkpghxcwlrb-jj-pre-push-0.3.4/share/bash-completion/completions/jj-pre-push.bash&#x27; does not exist or has zero size</pre>

libation
<pre>Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configureNuget
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configureNuget&quot; }
The command could not be loaded, possibly because:
  * You intended to execute a .NET application:
      The application &#x27;new&#x27; does not exist or is not a managed .dll or .exe.
  * You intended to execute a .NET SDK command:
      A compatible .NET SDK was not found.

Requested SDK version: 10.0.101
global.json file: /nix/var/nix/builds/nix-96351-267854962/source/global.json

Installed SDKs:
10.0.201 [/nix/store/qwkpfhhj41q6r4laybb0mzwzc4x0k15y-dotnet-sdk-10.0.201/share/dotnet/sdk]

Install the [10.0.101] .NET SDK or update [/nix/var/nix/builds/nix-96351-267854962/source/global.json] to match an installed SDK.

Learn about SDK resolution:
https://aka.ms/dotnet/sdk-not-found</pre>

lidarr
<pre>should_not_be_valid_if_child_of_windows_folder: windows specific test
14:10:54.6 Info: --- Start: NzbDrone.Core.Test.ValidationTests.SystemFolderValidatorFixture.should_not_be_valid_if_set_to_bin_folder ---
14:10:54.6 Info: --- End: NzbDrone.Core.Test.ValidationTests.SystemFolderValidatorFixture.should_not_be_valid_if_set_to_bin_folder ---

14:10:54.6 Info: --- Start: NzbDrone.Core.Test.ValidationTests.SystemFolderValidatorFixture.should_not_be_valid_if_set_to_windows_folder ---
14:10:54.6 Info: --- End: NzbDrone.Core.Test.ValidationTests.SystemFolderValidatorFixture.should_not_be_valid_if_set_to_windows_folder ---

should_not_be_valid_if_set_to_windows_folder: windows specific test
NUnit Adapter 5.1.0.0: Test execution complete
=  Skipped should_not_be_valid_if_child_of_windows_folder [&lt; 1 ms]
  Passed should_not_be_valid_if_set_to_bin_folder [&lt; 1 ms]
  Skipped should_not_be_valid_if_set_to_windows_folder [&lt; 1 ms]

Test Run Failed.
Total tests: 3052
     Passed: 3007
     Failed: 2
    Skipped: 43
 Total time: 27,1902 Seconds
=</pre>

tt-smi
<pre>adding &#x27;tt_smi/log.py&#x27;
adding &#x27;tt_smi/tt_smi.py&#x27;
adding &#x27;tt_smi/tt_smi_backend.py&#x27;
adding &#x27;tt_smi/tt_smi_style.css&#x27;
adding &#x27;tt_smi-3.0.30.dist-info/licenses/LICENSE&#x27;
adding &#x27;tt_smi-3.0.30.dist-info/licenses/LICENSE_understanding.txt&#x27;
adding &#x27;tt_smi-3.0.30.dist-info/METADATA&#x27;
adding &#x27;tt_smi-3.0.30.dist-info/WHEEL&#x27;
adding &#x27;tt_smi-3.0.30.dist-info/entry_points.txt&#x27;
adding &#x27;tt_smi-3.0.30.dist-info/top_level.txt&#x27;
adding &#x27;tt_smi-3.0.30.dist-info/RECORD&#x27;
removing build/bdist.macosx-14.0-arm64/wheel
Successfully built tt_smi-3.0.30-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for tt_smi-3.0.30-py3-none-any.whl
  - tt-tools-common==1.4.28 not satisfied by version 1.6.0</pre>
