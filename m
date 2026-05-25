From: "corngood-bot" <corngood-bot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Backport 519768 to release 25.11
Date: Mon, 25 May 2026 16:19:35 +0000
Message-ID: <522311.c4535666191@nixpkgs.nixlore.dev>
In-Reply-To: <522311@nixpkgs.nixlore.dev>
References: <522311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522311#issuecomment-4535666191
X-GitHub-Login: corngood-bot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 522311`
Commit: `94b713302207228970f10a71a01beb66d4581397`

---
### `x86_64-linux`

  :fast_forward: 27 packages marked as broken and skipped:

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
- nexusmods-app
- nexusmods-app-unfree
- openra
- python312Packages.pythonnet
- python312Packages.pythonnet.dist
- python313Packages.pythonnet
- python313Packages.pythonnet.dist
- renode
- renode-unstable
- tshock

  :x: 4 packages failed to build:

- python312Packages.clr-loader
- python312Packages.clr-loader.dist
- python313Packages.clr-loader
- python313Packages.clr-loader.dist

  :white_check_mark: 266 packages built:

- alttpr-opentracker
- archisteamfarm
- assetripper
- audiothekar
- autoPatchcilHook (dotnetCorePackages.autoPatchcilHook)
- avalonia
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
- dotnet-aspnetcore_10 (dotnetCorePackages.aspnetcore_10_0, dotnetCorePackages.dotnet_10_0_3xx.aspnetcore)
- dotnet-aspnetcore_10.man (dotnetCorePackages.aspnetcore_10_0.man, dotnetCorePackages.dotnet_10_0_3xx.aspnetcore.man)
- dotnet-aspnetcore_11 (dotnetCorePackages.aspnetcore_11_0, dotnetCorePackages.dotnet_11.aspnetcore)
- dotnet-aspnetcore_11.man (dotnetCorePackages.aspnetcore_11_0.man, dotnetCorePackages.dotnet_11.aspnetcore.man)
- dotnet-aspnetcore_9 (dotnetCorePackages.aspnetcore_9_0, dotnetCorePackages.dotnet_9.aspnetcore)
- dotnet-aspnetcore_9.man (dotnetCorePackages.aspnetcore_9_0.man, dotnetCorePackages.dotnet_9.aspnetcore.man)
- dotnet-ef
- dotnet-outdated
- dotnet-repl
- dotnet-runtime (dotnet-runtime_8, dotnetCorePackages.dotnet_8.runtime, dotnetCorePackages.runtime_8_0)
- dotnet-runtime.man (dotnet-runtime_8.man, dotnetCorePackages.dotnet_8.runtime.man, dotnetCorePackages.runtime_8_0.man)
- dotnet-runtime_10 (dotnetCorePackages.dotnet_10_0_3xx.runtime, dotnetCorePackages.runtime_10_0)
- dotnet-runtime_10.man (dotnetCorePackages.dotnet_10_0_3xx.runtime.man, dotnetCorePackages.runtime_10_0.man)
- dotnet-runtime_11 (dotnetCorePackages.dotnet_11.runtime, dotnetCorePackages.runtime_11_0)
- dotnet-runtime_11.man (dotnetCorePackages.dotnet_11.runtime.man, dotnetCorePackages.runtime_11_0.man)
- dotnet-runtime_9 (dotnetCorePackages.dotnet_9.runtime, dotnetCorePackages.runtime_9_0)
- dotnet-runtime_9.man (dotnetCorePackages.dotnet_9.runtime.man, dotnetCorePackages.runtime_9_0.man)
- dotnet-sdk (dotnet-sdk_8, dotnetCorePackages.sdk_8_0, dotnetCorePackages.sdk_8_0_4xx)
- dotnet-sdk_10 (dotnetCorePackages.dotnet_10_0_3xx.sdk, dotnetCorePackages.sdk_10_0, dotnetCorePackages.sdk_10_0-source, dotnetCorePackages.sdk_10_0_3xx)
- dotnet-sdk_10.man (dotnetCorePackages.dotnet_10_0_3xx.sdk.man, dotnetCorePackages.sdk_10_0-source.man, dotnetCorePackages.sdk_10_0.man, dotnetCorePackages.sdk_10_0_3xx.man)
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
- dotnetCorePackages.dotnet_10.vmr.debug
- dotnetCorePackages.dotnet_10.vmr.man
- dotnetCorePackages.dotnet_10_0_2xx.aspnetcore
- dotnetCorePackages.dotnet_10_0_2xx.aspnetcore.man
- dotnetCorePackages.dotnet_10_0_2xx.runtime
- dotnetCorePackages.dotnet_10_0_2xx.runtime.man
- dotnetCorePackages.sdk_10_0_2xx (dotnetCorePackages.dotnet_10_0_2xx.sdk)
- dotnetCorePackages.sdk_10_0_2xx.man (dotnetCorePackages.dotnet_10_0_2xx.sdk.man)
- dotnetCorePackages.dotnet_10_0_2xx.vmr
- dotnetCorePackages.dotnet_10_0_2xx.vmr.debug
- dotnetCorePackages.dotnet_10_0_2xx.vmr.man
- dotnetCorePackages.dotnet_10_0_3xx.vmr
- dotnetCorePackages.dotnet_10_0_3xx.vmr.debug
- dotnetCorePackages.dotnet_10_0_3xx.vmr.man
- dotnetCorePackages.dotnet_11.vmr
- dotnetCorePackages.dotnet_11.vmr.debug
- dotnetCorePackages.dotnet_11.vmr.man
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
- eddie
- empire-compiler
- ersatztv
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
- godot_4_6-mono (godotPackages_4_6.godot-mono)
- godot_4_6-mono.debug (godotPackages_4_6.godot-mono.debug)
- godot_4_6-mono.man (godotPackages_4_6.godot-mono.man)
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
- msbuild
- msbuild-structured-log-viewer
- msgraph-cli
- n-m3u8dl-re
- naps2
- nbxplorer
- netcoredbg
- networkminer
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
- roslyn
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
- source2viewer-cli
- sourcegit
- space-station-14-launcher
- spotlight-downloader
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
- wheelwizard
- whisparr
- windmill
- wiseunpacker
- xivlauncher
- yafc-ce

---

Error logs: `x86_64-linux`

python312Packages.clr-loader
<pre>/nix/store/i19lgh9kqa94lgkw4l6ankyr639bjrf8-python3-3.12.13/lib/python3.12/multiprocessing/popen_spawn_posix.py:32: in __init__
    super().__init__(process_obj)
/nix/store/i19lgh9kqa94lgkw4l6ankyr639bjrf8-python3-3.12.13/lib/python3.12/multiprocessing/popen_fork.py:19: in __init__
    self._launch(process_obj)
/nix/store/i19lgh9kqa94lgkw4l6ankyr639bjrf8-python3-3.12.13/lib/python3.12/multiprocessing/popen_spawn_posix.py:47: in _launch
    reduction.dump(process_obj, fp)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

obj = &lt;SpawnProcess name=&#x27;SpawnProcess-1&#x27; parent=722 initial&gt;
file = &lt;_io.BytesIO object at 0x7ffff61cbbf0&gt;, protocol = None

    def dump(obj, file, protocol=None):
        &#x27;&#x27;&#x27;Replacement for pickle.dump() using ForkingPickler.&#x27;&#x27;&#x27;
&gt;       ForkingPickler(file, protocol).dump(obj)
E       _pickle.PicklingError: Can&#x27;t pickle &lt;function example_netstandard at 0x7ffff655ec00&gt;: it&#x27;s not the same object as test_common.example_netstandard

/nix/store/i19lgh9kqa94lgkw4l6ankyr639bjrf8-python3-3.12.13/lib/python3.12/multiprocessing/reduction.py:60: PicklingError
=========================== short test summary info ============================
FAILED tests/test_common.py::test_coreclr_properties - _pickle.PicklingError: Can&#x27;t pickle &lt;function example_netstandard at 0x7fff...
============= 1 failed, 2 passed, 3 skipped, 4 deselected in 3.55s =============</pre>

python313Packages.clr-loader
<pre>/nix/store/sdfysgb89zdysrknjavcr0crs4qxpk8r-python3-3.13.12/lib/python3.13/multiprocessing/popen_spawn_posix.py:32: in __init__
    super().__init__(process_obj)
/nix/store/sdfysgb89zdysrknjavcr0crs4qxpk8r-python3-3.13.12/lib/python3.13/multiprocessing/popen_fork.py:20: in __init__
    self._launch(process_obj)
/nix/store/sdfysgb89zdysrknjavcr0crs4qxpk8r-python3-3.13.12/lib/python3.13/multiprocessing/popen_spawn_posix.py:47: in _launch
    reduction.dump(process_obj, fp)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

obj = &lt;SpawnProcess name=&#x27;SpawnProcess-1&#x27; parent=735 initial&gt;
file = &lt;_io.BytesIO object at 0x7ffff634d300&gt;, protocol = None

    def dump(obj, file, protocol=None):
        &#x27;&#x27;&#x27;Replacement for pickle.dump() using ForkingPickler.&#x27;&#x27;&#x27;
&gt;       ForkingPickler(file, protocol).dump(obj)
E       _pickle.PicklingError: Can&#x27;t pickle &lt;function example_netstandard at 0x7ffff6652fc0&gt;: it&#x27;s not the same object as test_common.example_netstandard

/nix/store/sdfysgb89zdysrknjavcr0crs4qxpk8r-python3-3.13.12/lib/python3.13/multiprocessing/reduction.py:60: PicklingError
=========================== short test summary info ============================
FAILED tests/test_common.py::test_coreclr_properties - _pickle.PicklingError: Can&#x27;t pickle &lt;function example_netstandard at 0x7fff...
============= 1 failed, 2 passed, 3 skipped, 4 deselected in 3.48s =============</pre>
