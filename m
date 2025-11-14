From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] dotnet: november 2025 releases
Date: Fri, 14 Nov 2025 02:52:37 +0000
Message-ID: <461246.c3530596607@nixpkgs.nixlore.dev>
In-Reply-To: <461246@nixpkgs.nixlore.dev>
References: <461246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461246#issuecomment-3530596607
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 461246`
Commit: `634c1552b48d4ad3dc79692776c283661a1fd396`

---
### `x86_64-linux`

  :fast_forward: 6 packages marked as broken and skipped:

- python312Packages.pythonnet
- python312Packages.pythonnet.dist
- python313Packages.pythonnet
- python313Packages.pythonnet.dist
- renode
- renode-unstable

  :x: 11 packages failed to build:

- avalonia
- eddie
- msbuild
- networkminer
- python312Packages.clr-loader
- python312Packages.clr-loader.dist
- python313Packages.clr-loader
- python313Packages.clr-loader.dist
- roslyn
- spotlight-downloader
- wheelwizard

  :white_check_mark: 226 packages built:

- ArchiSteamFarm
- alttpr-opentracker
- assetripper
- audiothekar
- autoPatchcilHook (dotnetCorePackages.autoPatchcilHook)
- avalonia-ilspy
- avdump3
- azure-artifacts-credprovider
- azure-functions-core-tools
- bicep
- bicep-lsp
- bililiverecorder
- binary-object-scanner
- blendfarm
- bms-to-osu
- boogie (dotnetPackages.Boogie)
- bs-manager
- btcpayserver
- btcpayserver-altcoins
- cavalier
- celeste64
- certdump
- changedetection-io
- changedetection-io.dist
- ciderpress2
- clps2c-compiler
- csharp-ls
- csharpier
- csharprepl
- cyclonedx-cli
- dafny
- denaro
- dependency-track
- depotdownloader
- discordchatexporter-cli
- discordchatexporter-desktop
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
- dotnetCorePackages.dotnet_10.vmr.debug
- dotnetCorePackages.dotnet_10.vmr.man
- dotnetCorePackages.sdk_8_0_1xx (dotnetCorePackages.dotnet_8.sdk)
- dotnetCorePackages.sdk_8_0_1xx.man (dotnetCorePackages.dotnet_8.sdk.man)
- dotnetCorePackages.dotnet_8.vmr
- dotnetCorePackages.dotnet_8.vmr.debug
- dotnetCorePackages.dotnet_8.vmr.man
- dotnetCorePackages.sdk_9_0_1xx (dotnetCorePackages.dotnet_9.sdk)
- dotnetCorePackages.sdk_9_0_1xx.man (dotnetCorePackages.dotnet_9.sdk.man)
- dotnetCorePackages.dotnet_9.vmr
- dotnetCorePackages.dotnet_9.vmr.debug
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
- empire-compiler
- eventstore
- everest
- fable
- famistudio
- fantomas
- formula
- fsautocomplete
- galaxy-buds-client
- garnet
- gh-gei
- git-credential-manager
- github-runner
- godot-mono (godotPackages.godot-mono, godotPackages_4.godot-mono, godotPackages_4_5.godot-mono, godot_4-mono, godot_4_5-mono)
- godot-mono.debug (godotPackages.godot-mono.debug, godotPackages_4.godot-mono.debug, godotPackages_4_5.godot-mono.debug, godot_4-mono.debug, godot_4_5-mono.debug)
- godot-mono.man (godotPackages.godot-mono.man, godotPackages_4.godot-mono.man, godotPackages_4_5.godot-mono.man, godot_4-mono.man, godot_4_5-mono.man)
- godot3-mono
- godot3-mono-debug-server
- godot3-mono-export-templates
- godot3-mono-headless
- godot3-mono-headless.dev
- godot3-mono-headless.man
- godot3-mono-server
- godot3-mono.dev
- godot3-mono.man
- godot_4_3-mono (godotPackages_4_3.godot-mono)
- godot_4_3-mono.debug (godotPackages_4_3.godot-mono.debug)
- godot_4_3-mono.man (godotPackages_4_3.godot-mono.man)
- godot_4_4-mono (godotPackages_4_4.godot-mono)
- godot_4_4-mono.debug (godotPackages_4_4.godot-mono.debug)
- godot_4_4-mono.man (godotPackages_4_4.godot-mono.man)
- grayjay
- hedgemodmanager
- ilspycmd
- imewlconverter
- inklecate
- jackett
- jellyfin
- jetbrains.clion
- jetbrains.rider
- juniper
- kavita
- knossosnet
- kryptor
- libation
- liborbispkg-pkgtool
- lidarr
- lubelogger
- lumafly
- marksman
- mesen
- min-ed-launcher
- mqttmultimeter
- msbuild-structured-log-viewer
- msgraph-cli
- n-m3u8dl-re
- naps2
- nbxplorer
- netcoredbg
- nexusmods-app
- nexusmods-app-unfree
- obj2tiles
- olympus
- olympus-unwrapped
- omnisharp-roslyn
- opentabletdriver
- openutau
- osu-lazer
- pablodraw
- patchcil
- pbm
- pinta
- pixieditor
- pre-commit
- pre-commit.dist
- prowlarr
- ps2patchelf
- ps3-disc-dumper
- pupdate
- python312Packages.pyppeteer-ng
- python312Packages.pyppeteer-ng.dist
- python313Packages.pyppeteer-ng
- python313Packages.pyppeteer-ng.dist
- qbittorrent-cli
- radarr
- readarr
- recyclarr
- renode-bin
- renode-unstable-bin
- retrospy
- rockstarlang
- roslyn-ls
- ryubing
- rzls
- sbom-tool
- scarab
- seq-cli
- skeditor
- slsk-batchdl
- slskd
- smtp4dev
- sonarr
- sourcegit
- space-station-14-launcher
- steam-lancache-prefill
- tagger
- technitium-dns-server
- technitium-dns-server-library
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
- tt-system-tools
- undercut-f1
- upgrade-assistant
- v2rayn
- vintagestory
- vrcadvert
- vrcx
- vscode-extensions.ms-azuretools.vscode-bicep
- wasabibackend
- whisparr
- windmill
- wiseunpacker
- xivlauncher
- yafc-ce

---

Error logs: `x86_64-linux`

avalonia
<pre>  Restored /build/source/src/Avalonia.Build.Tasks/Avalonia.Build.Tasks.csproj (in 565 ms).
  Restored /build/source/tests/Avalonia.Markup.Xaml.UnitTests/Avalonia.Markup.Xaml.UnitTests.csproj (in 555 ms).
  Restored /build/source/src/Markup/Avalonia.Markup.Xaml.Loader/Avalonia.Markup.Xaml.Loader.csproj (in 95 ms).
  Restored /build/source/samples/ControlCatalog.NetCore/ControlCatalog.NetCore.csproj (in 366 ms).
  Restored /build/source/tests/Avalonia.Headless.NUnit.UnitTests/Avalonia.Headless.NUnit.UnitTests.csproj (in 225 ms).
  Restored /build/source/tests/Avalonia.LeakTests/Avalonia.LeakTests.csproj (in 377 ms).
  Restored /build/source/tests/Avalonia.Generators.Tests/Avalonia.Generators.Tests.csproj (in 212 ms).
  Restored /build/source/tests/Avalonia.DesignerSupport.TestApp/Avalonia.DesignerSupport.TestApp.csproj (in 59 ms).
  Restored /build/source/tests/Avalonia.Controls.UnitTests/Avalonia.Controls.UnitTests.csproj (in 71 ms).
  Restored /build/source/src/Windows/Avalonia.Win32/Avalonia.Win32.csproj (in 223 ms).
  Restored /build/source/src/tools/Avalonia.Analyzers/Avalonia.Analyzers.csproj (in 275 ms).
  Restored /build/source/src/Avalonia.ReactiveUI/Avalonia.ReactiveUI.csproj (in 389 ms).
  Restored /build/source/tests/Avalonia.Benchmarks/Avalonia.Benchmarks.csproj (in 292 ms).
  Restored /build/source/tests/Avalonia.Build.Tasks.UnitTest/Avalonia.Build.Tasks.UnitTest.csproj (in 133 ms).
  Restored /build/source/src/Headless/Avalonia.Headless.Vnc/Avalonia.Headless.Vnc.csproj (in 537 ms).
  Restored /build/source/tests/Avalonia.IntegrationTests.Appium/Avalonia.IntegrationTests.Appium.csproj (in 604 ms).
  Restored /build/source/tests/Avalonia.Direct2D1.UnitTests/Avalonia.Direct2D1.UnitTests.csproj (in 384 ms).
  Restored /build/source/tests/Avalonia.Direct2D1.RenderTests/Avalonia.Direct2D1.RenderTests.csproj (in 430 ms).
  Restored /build/source/samples/GpuInterop/GpuInterop.csproj (in 963 ms).
  Restored /build/source/src/Windows/Avalonia.Direct2D1/Avalonia.Direct2D1.csproj (in 570 ms).</pre>

python312Packages.clr-loader
<pre>/nix/store/mivp9xhnigjrjb0rfvlzhv80abnmp5jm-python3-3.12.12/lib/python3.12/multiprocessing/popen_spawn_posix.py:32: in __init__
    super().__init__(process_obj)
/nix/store/mivp9xhnigjrjb0rfvlzhv80abnmp5jm-python3-3.12.12/lib/python3.12/multiprocessing/popen_fork.py:19: in __init__
    self._launch(process_obj)
/nix/store/mivp9xhnigjrjb0rfvlzhv80abnmp5jm-python3-3.12.12/lib/python3.12/multiprocessing/popen_spawn_posix.py:47: in _launch
    reduction.dump(process_obj, fp)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

obj = &lt;SpawnProcess name=&#x27;SpawnProcess-1&#x27; parent=721 initial&gt;
file = &lt;_io.BytesIO object at 0x7ffff624e890&gt;, protocol = None

    def dump(obj, file, protocol=None):
        &#x27;&#x27;&#x27;Replacement for pickle.dump() using ForkingPickler.&#x27;&#x27;&#x27;
&gt;       ForkingPickler(file, protocol).dump(obj)
E       _pickle.PicklingError: Can&#x27;t pickle &lt;function example_netstandard at 0x7ffff6562c00&gt;: it&#x27;s not the same object as test_common.example_netstandard

/nix/store/mivp9xhnigjrjb0rfvlzhv80abnmp5jm-python3-3.12.12/lib/python3.12/multiprocessing/reduction.py:60: PicklingError
=========================== short test summary info ============================
FAILED tests/test_common.py::test_coreclr_properties - _pickle.PicklingError: Can&#x27;t pickle &lt;function example_netstandard at 0x7fff...
============= 1 failed, 2 passed, 3 skipped, 4 deselected in 3.74s =============</pre>

python313Packages.clr-loader
<pre>/nix/store/7gl4khq26h625mpqzkiiqsify3hclar1-python3-3.13.9/lib/python3.13/multiprocessing/popen_spawn_posix.py:32: in __init__
    super().__init__(process_obj)
/nix/store/7gl4khq26h625mpqzkiiqsify3hclar1-python3-3.13.9/lib/python3.13/multiprocessing/popen_fork.py:20: in __init__
    self._launch(process_obj)
/nix/store/7gl4khq26h625mpqzkiiqsify3hclar1-python3-3.13.9/lib/python3.13/multiprocessing/popen_spawn_posix.py:47: in _launch
    reduction.dump(process_obj, fp)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

obj = &lt;SpawnProcess name=&#x27;SpawnProcess-1&#x27; parent=726 initial&gt;
file = &lt;_io.BytesIO object at 0x7ffff6358c70&gt;, protocol = None

    def dump(obj, file, protocol=None):
        &#x27;&#x27;&#x27;Replacement for pickle.dump() using ForkingPickler.&#x27;&#x27;&#x27;
&gt;       ForkingPickler(file, protocol).dump(obj)
E       _pickle.PicklingError: Can&#x27;t pickle &lt;function example_netstandard at 0x7ffff665ef20&gt;: it&#x27;s not the same object as test_common.example_netstandard

/nix/store/7gl4khq26h625mpqzkiiqsify3hclar1-python3-3.13.9/lib/python3.13/multiprocessing/reduction.py:60: PicklingError
=========================== short test summary info ============================
FAILED tests/test_common.py::test_coreclr_properties - _pickle.PicklingError: Can&#x27;t pickle &lt;function example_netstandard at 0x7fff...
============= 1 failed, 2 passed, 3 skipped, 4 deselected in 3.63s =============</pre>

roslyn
<pre>/build/source/src/Compilers/Core/Portable/Microsoft.CodeAnalysis.csproj : error NU1102:   - Found 2 version(s) in _nix [ Nearest version: 9.0.10 ] [/build/source/src/NuGet/Microsoft.Net.Compilers.Toolset/Framework/Microsoft.Net.Compilers.Toolset.Framework.Package.csproj]
/build/source/src/Compilers/Core/Portable/Microsoft.CodeAnalysis.csproj : error NU1102: Unable to find package Microsoft.WindowsDesktop.App.Ref with version (= 9.0.11) [/build/source/src/NuGet/Microsoft.Net.Compilers.Toolset/Framework/Microsoft.Net.Compilers.Toolset.Framework.Package.csproj]
/build/source/src/Compilers/Core/Portable/Microsoft.CodeAnalysis.csproj : error NU1102:   - Found 2 version(s) in _nix [ Nearest version: 9.0.10 ] [/build/source/src/NuGet/Microsoft.Net.Compilers.Toolset/Framework/Microsoft.Net.Compilers.Toolset.Framework.Package.csproj]
/build/source/src/Compilers/CSharp/Portable/Microsoft.CodeAnalysis.CSharp.csproj : error NU1102: Unable to find package Microsoft.WindowsDesktop.App.Ref with version (= 8.0.22) [/build/source/src/NuGet/Microsoft.Net.Compilers.Toolset/Framework/Microsoft.Net.Compilers.Toolset.Framework.Package.csproj]
/build/source/src/Compilers/CSharp/Portable/Microsoft.CodeAnalysis.CSharp.csproj : error NU1102:   - Found 2 version(s) in _nix [ Nearest version: 9.0.10 ] [/build/source/src/NuGet/Microsoft.Net.Compilers.Toolset/Framework/Microsoft.Net.Compilers.Toolset.Framework.Package.csproj]
/build/source/src/Compilers/CSharp/Portable/Microsoft.CodeAnalysis.CSharp.csproj : error NU1102: Unable to find package Microsoft.WindowsDesktop.App.Ref with version (= 9.0.11) [/build/source/src/NuGet/Microsoft.Net.Compilers.Toolset/Framework/Microsoft.Net.Compilers.Toolset.Framework.Package.csproj]
/build/source/src/Compilers/CSharp/Portable/Microsoft.CodeAnalysis.CSharp.csproj : error NU1102:   - Found 2 version(s) in _nix [ Nearest version: 9.0.10 ] [/build/source/src/NuGet/Microsoft.Net.Compilers.Toolset/Framework/Microsoft.Net.Compilers.Toolset.Framework.Package.csproj]
  Restored /build/source/src/NuGet/Microsoft.Net.Compilers.Toolset/Framework/Microsoft.Net.Compilers.Toolset.Framework.Package.csproj (in 276 ms).
  Failed to restore /build/source/src/Compilers/CSharp/Portable/Microsoft.CodeAnalysis.CSharp.csproj (in 289 ms).
  Failed to restore /build/source/src/Compilers/Core/Portable/Microsoft.CodeAnalysis.csproj (in 287 ms).
  Failed to restore /build/source/src/Scripting/Core/Microsoft.CodeAnalysis.Scripting.csproj (in 296 ms).
  Failed to restore /build/source/src/Tools/Source/CompilerGeneratorTools/Source/CSharpSyntaxGenerator/CSharpSyntaxGenerator.csproj (in 278 ms).
  Failed to restore /build/source/src/Scripting/CSharp/Microsoft.CodeAnalysis.CSharp.Scripting.csproj (in 297 ms).
  Failed to restore /build/source/src/Compilers/Core/MSBuildTask/Microsoft.Build.Tasks.CodeAnalysis.csproj (in 301 ms).
  Failed to restore /build/source/src/Compilers/VisualBasic/Portable/Microsoft.CodeAnalysis.VisualBasic.vbproj (in 298 ms).
  Failed to restore /build/source/src/Tools/ExternalAccess/RazorCompiler/Microsoft.CodeAnalysis.ExternalAccess.RazorCompiler.csproj (in 297 ms).
  Failed to restore /build/source/src/Compilers/VisualBasic/vbc/AnyCpu/vbc.csproj (in 299 ms).
  Failed to restore /build/source/src/Compilers/CSharp/csc/AnyCpu/csc.csproj (in 290 ms).
  Failed to restore /build/source/src/Interactive/csi/csi.csproj (in 300 ms).
  Failed to restore /build/source/src/Compilers/Server/VBCSCompiler/AnyCpu/VBCSCompiler.csproj (in 289 ms).</pre>
