From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] dotnet: october 2025 releases
Date: Wed, 15 Oct 2025 16:02:23 +0000
Message-ID: <452225.c3407205466@nixpkgs.nixlore.dev>
In-Reply-To: <452225@nixpkgs.nixlore.dev>
References: <452225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452225#issuecomment-3407205466
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 452225`
Commit: `773e08753817c39778a5c215d3cb94dd4eddabc3`

---
### `x86_64-linux`

  :fast_forward: 7 packages marked as broken and skipped:

- am2rlauncher
- python312Packages.pythonnet
- python312Packages.pythonnet.dist
- python313Packages.pythonnet
- python313Packages.pythonnet.dist
- renode
- renode-unstable

  :x: 11 packages failed to build:

- avalonia
- boogie (dotnetPackages.Boogie)
- eddie
- msbuild
- networkminer
- python312Packages.clr-loader
- python312Packages.clr-loader.dist
- python313Packages.clr-loader
- python313Packages.clr-loader.dist
- roslyn
- spotlight-downloader

  :white_check_mark: 215 packages built:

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
- bs-manager
- btcpayserver
- btcpayserver-altcoins
- cavalier
- celeste64
- certdump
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
- pre-commit
- pre-commit.dist
- prowlarr
- ps2patchelf
- ps3-disc-dumper
- pupdate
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
<pre>  Restored /build/source/samples/XEmbedSample/XEmbedSample.csproj (in 137 ms).
  Restored /build/source/src/Markup/Avalonia.Markup/Avalonia.Markup.csproj (in 62 ms).
  Restored /build/source/samples/ControlCatalog/ControlCatalog.csproj (in 143 ms).
  Restored /build/source/packages/Avalonia/Avalonia.csproj (in 134 ms).
  Restored /build/source/tests/Avalonia.LeakTests/Avalonia.LeakTests.csproj (in 328 ms).
  Failed to restore /build/source/samples/interop/WindowsInteropTest/WindowsInteropTest.csproj (in 205 ms).
  Restored /build/source/src/Markup/Avalonia.Markup.Xaml/Avalonia.Markup.Xaml.csproj (in 69 ms).
  Restored /build/source/src/Windows/Avalonia.Win32.Automation/Avalonia.Win32.Automation.csproj (in 122 ms).
  Restored /build/source/src/Headless/Avalonia.Headless/Avalonia.Headless.csproj (in 66 ms).
  Restored /build/source/samples/IntegrationTestApp/IntegrationTestApp.csproj (in 186 ms).
  Restored /build/source/tests/Avalonia.Markup.Xaml.UnitTests/Avalonia.Markup.Xaml.UnitTests.csproj (in 382 ms).
  Restored /build/source/src/Linux/Avalonia.LinuxFramebuffer/Avalonia.LinuxFramebuffer.csproj (in 98 ms).
  Restored /build/source/src/Headless/Avalonia.Headless.XUnit/Avalonia.Headless.XUnit.csproj (in 83 ms).
  Restored /build/source/samples/ControlCatalog.NetCore/ControlCatalog.NetCore.csproj (in 233 ms).
  Restored /build/source/src/Headless/Avalonia.Headless.Vnc/Avalonia.Headless.Vnc.csproj (in 633 ms).
  Restored /build/source/tests/Avalonia.IntegrationTests.Appium/Avalonia.IntegrationTests.Appium.csproj (in 570 ms).
  Restored /build/source/tests/Avalonia.Direct2D1.UnitTests/Avalonia.Direct2D1.UnitTests.csproj (in 551 ms).
  Restored /build/source/tests/Avalonia.Direct2D1.RenderTests/Avalonia.Direct2D1.RenderTests.csproj (in 578 ms).
  Restored /build/source/samples/GpuInterop/GpuInterop.csproj (in 502 ms).
  Restored /build/source/src/Windows/Avalonia.Direct2D1/Avalonia.Direct2D1.csproj (in 457 ms).</pre>

python312Packages.clr-loader
<pre>/nix/store/27fr7ynpilzb7rzmay73g905jbl8br4a-python3-3.12.11/lib/python3.12/multiprocessing/popen_spawn_posix.py:32: in __init__
    super().__init__(process_obj)
/nix/store/27fr7ynpilzb7rzmay73g905jbl8br4a-python3-3.12.11/lib/python3.12/multiprocessing/popen_fork.py:19: in __init__
    self._launch(process_obj)
/nix/store/27fr7ynpilzb7rzmay73g905jbl8br4a-python3-3.12.11/lib/python3.12/multiprocessing/popen_spawn_posix.py:47: in _launch
    reduction.dump(process_obj, fp)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

obj = &lt;SpawnProcess name=&#x27;SpawnProcess-1&#x27; parent=722 initial&gt;
file = &lt;_io.BytesIO object at 0x7ffff620a4d0&gt;, protocol = None

    def dump(obj, file, protocol=None):
        &#x27;&#x27;&#x27;Replacement for pickle.dump() using ForkingPickler.&#x27;&#x27;&#x27;
&gt;       ForkingPickler(file, protocol).dump(obj)
E       _pickle.PicklingError: Can&#x27;t pickle &lt;function example_netstandard at 0x7ffff6566ac0&gt;: it&#x27;s not the same object as test_common.example_netstandard

/nix/store/27fr7ynpilzb7rzmay73g905jbl8br4a-python3-3.12.11/lib/python3.12/multiprocessing/reduction.py:60: PicklingError
=========================== short test summary info ============================
FAILED tests/test_common.py::test_coreclr_properties - _pickle.PicklingError: Can&#x27;t pickle &lt;function example_netstandard at 0x7fff...
============= 1 failed, 2 passed, 3 skipped, 4 deselected in 3.69s =============</pre>

python313Packages.clr-loader
<pre>/nix/store/62fdlzq1x1ak2lsxp4ij7ip5k9nia3hc-python3-3.13.7/lib/python3.13/multiprocessing/popen_spawn_posix.py:32: in __init__
    super().__init__(process_obj)
/nix/store/62fdlzq1x1ak2lsxp4ij7ip5k9nia3hc-python3-3.13.7/lib/python3.13/multiprocessing/popen_fork.py:20: in __init__
    self._launch(process_obj)
/nix/store/62fdlzq1x1ak2lsxp4ij7ip5k9nia3hc-python3-3.13.7/lib/python3.13/multiprocessing/popen_spawn_posix.py:47: in _launch
    reduction.dump(process_obj, fp)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

obj = &lt;SpawnProcess name=&#x27;SpawnProcess-1&#x27; parent=723 initial&gt;
file = &lt;_io.BytesIO object at 0x7ffff6302660&gt;, protocol = None

    def dump(obj, file, protocol=None):
        &#x27;&#x27;&#x27;Replacement for pickle.dump() using ForkingPickler.&#x27;&#x27;&#x27;
&gt;       ForkingPickler(file, protocol).dump(obj)
E       _pickle.PicklingError: Can&#x27;t pickle &lt;function example_netstandard at 0x7ffff66572e0&gt;: it&#x27;s not the same object as test_common.example_netstandard

/nix/store/62fdlzq1x1ak2lsxp4ij7ip5k9nia3hc-python3-3.13.7/lib/python3.13/multiprocessing/reduction.py:60: PicklingError
=========================== short test summary info ============================
FAILED tests/test_common.py::test_coreclr_properties - _pickle.PicklingError: Can&#x27;t pickle &lt;function example_netstandard at 0x7fff...
============= 1 failed, 2 passed, 3 skipped, 4 deselected in 3.51s =============</pre>

roslyn
<pre>/build/source/src/Compilers/Core/MSBuildTask/Microsoft.Build.Tasks.CodeAnalysis.csproj : error NU1102:   - Found 2 version(s) in _nix [ Nearest version: 9.0.9 ] [/build/source/src/NuGet/Microsoft.Net.Compilers.Toolset/Framework/Microsoft.Net.Compilers.Toolset.Framework.Package.csproj]
/build/source/src/Scripting/CSharp/Microsoft.CodeAnalysis.CSharp.Scripting.csproj : error NU1102: Unable to find package Microsoft.WindowsDesktop.App.Ref with version (= 9.0.10) [/build/source/src/NuGet/Microsoft.Net.Compilers.Toolset/Framework/Microsoft.Net.Compilers.Toolset.Framework.Package.csproj]
/build/source/src/Scripting/CSharp/Microsoft.CodeAnalysis.CSharp.Scripting.csproj : error NU1102:   - Found 2 version(s) in _nix [ Nearest version: 9.0.9 ] [/build/source/src/NuGet/Microsoft.Net.Compilers.Toolset/Framework/Microsoft.Net.Compilers.Toolset.Framework.Package.csproj]
/build/source/src/Compilers/VisualBasic/Portable/Microsoft.CodeAnalysis.VisualBasic.vbproj : error NU1102: Unable to find package Microsoft.WindowsDesktop.App.Ref with version (= 9.0.10) [/build/source/src/NuGet/Microsoft.Net.Compilers.Toolset/Framework/Microsoft.Net.Compilers.Toolset.Framework.Package.csproj]
/build/source/src/Compilers/VisualBasic/Portable/Microsoft.CodeAnalysis.VisualBasic.vbproj : error NU1102:   - Found 2 version(s) in _nix [ Nearest version: 9.0.9 ] [/build/source/src/NuGet/Microsoft.Net.Compilers.Toolset/Framework/Microsoft.Net.Compilers.Toolset.Framework.Package.csproj]
/build/source/src/Compilers/Core/MSBuildTask/Microsoft.Build.Tasks.CodeAnalysis.csproj : error NU1102: Unable to find package Microsoft.WindowsDesktop.App.Ref with version (= 9.0.10) [/build/source/src/NuGet/Microsoft.Net.Compilers.Toolset/Framework/Microsoft.Net.Compilers.Toolset.Framework.Package.csproj]
/build/source/src/Compilers/Core/MSBuildTask/Microsoft.Build.Tasks.CodeAnalysis.csproj : error NU1102:   - Found 2 version(s) in _nix [ Nearest version: 9.0.9 ] [/build/source/src/NuGet/Microsoft.Net.Compilers.Toolset/Framework/Microsoft.Net.Compilers.Toolset.Framework.Package.csproj]
  Restored /build/source/src/NuGet/Microsoft.Net.Compilers.Toolset/Framework/Microsoft.Net.Compilers.Toolset.Framework.Package.csproj (in 261 ms).
  Failed to restore /build/source/src/Tools/ExternalAccess/RazorCompiler/Microsoft.CodeAnalysis.ExternalAccess.RazorCompiler.csproj (in 284 ms).
  Failed to restore /build/source/src/Compilers/Core/Portable/Microsoft.CodeAnalysis.csproj (in 275 ms).
  Failed to restore /build/source/src/Compilers/Core/MSBuildTask/Microsoft.Build.Tasks.CodeAnalysis.csproj (in 286 ms).
  Failed to restore /build/source/src/Tools/Source/CompilerGeneratorTools/Source/CSharpSyntaxGenerator/CSharpSyntaxGenerator.csproj (in 261 ms).
  Failed to restore /build/source/src/Compilers/CSharp/Portable/Microsoft.CodeAnalysis.CSharp.csproj (in 283 ms).
  Failed to restore /build/source/src/Compilers/CSharp/csc/AnyCpu/csc.csproj (in 282 ms).
  Failed to restore /build/source/src/Compilers/VisualBasic/vbc/AnyCpu/vbc.csproj (in 283 ms).
  Failed to restore /build/source/src/Scripting/Core/Microsoft.CodeAnalysis.Scripting.csproj (in 280 ms).
  Failed to restore /build/source/src/Compilers/VisualBasic/Portable/Microsoft.CodeAnalysis.VisualBasic.vbproj (in 280 ms).
  Failed to restore /build/source/src/Compilers/Server/VBCSCompiler/AnyCpu/VBCSCompiler.csproj (in 282 ms).
  Failed to restore /build/source/src/Scripting/CSharp/Microsoft.CodeAnalysis.CSharp.Scripting.csproj (in 283 ms).
  Failed to restore /build/source/src/Interactive/csi/csi.csproj (in 283 ms).</pre>
