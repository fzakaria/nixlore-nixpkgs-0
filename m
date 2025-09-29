From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [25.05] electron{,-bin,-chromedriver}: 35 -> 37
Date: Mon, 29 Sep 2025 21:08:56 +0000
Message-ID: <445475.c3349065923@nixpkgs.nixlore.dev>
In-Reply-To: <445475@nixpkgs.nixlore.dev>
References: <445475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445475#issuecomment-3349065923
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 445475`
Commit: `d8b0c67b9248ff811172311f01b5f75872e16891`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- cherry-studio
- ddm
- gfn-electron
- yandex-music

  :white_check_mark: 75 packages built:

- affine-bin
- antares
- antimatter-dimensions
- anytype
- bilibili
- bitwarden-directory-connector
- blockbench
- bruno
- bs-manager
- camunda-modeler
- caprine
- chatd
- drawio
- drawio-headless
- equibop
- fcast-receiver
- flaci
- follow
- freetube
- gdlauncher-carbon
- gitify
- goofcord
- google-chat-linux
- headset
- httptoolkit
- itch
- ivpn-ui
- jitsi-meet-electron
- kando
- koodo-reader
- kopia-ui
- kuro
- legcord
- logseq
- marktext
- morgen
- mqtt-explorer
- nix-tour
- obsidian
- openfortivpn-webview
- pandoc-drawio-filter
- pandoc-drawio-filter.dist
- pritunl-client
- proton-pass
- protonmail-desktop
- python312Packages.mkdocs-drawio-exporter
- python312Packages.mkdocs-drawio-exporter.dist
- python313Packages.mkdocs-drawio-exporter
- python313Packages.mkdocs-drawio-exporter.dist
- r2modman
- redisinsight
- revolt-desktop
- ride
- sharedown
- sieve-editor-gui
- siyuan
- standardnotes
- stretchly
- super-productivity
- terra-station
- tetrio-desktop
- thedesk
- threema-desktop
- uhk-agent
- uhk-udev-rules
- uivonim
- vesktop
- vieb
- voicevox
- webtorrent_desktop
- youtube-music
- ytdownloader
- ytmdesktop
- zap-chip-gui
- zepp-simulator

---

Error logs: `x86_64-linux`

cherry-studio
<pre>../../out/renderer/assets/wolfram-WfoEoTIe.js                                263.90 kB
../../out/renderer/assets/wasm-DDgzZJey.js                                   622.45 kB
../../out/renderer/assets/cpp-CRU8Scjr.js                                    632.01 kB
../../out/renderer/assets/emacs-lisp-Dxpoxoge.js                             782.12 kB
../../out/renderer/assets/index-DlpMadUm.js                                3,008.30 kB
../../out/renderer/assets/HomeWindow-DiF2Olfb.js                          11,561.50 kB
✓ built in 1m 10s
  • electron-builder  version=26.0.15 os=6.12.48
  • loaded configuration  file=/build/source/electron-builder.yml
  • writing effective config  file=dist/builder-effective-config.yaml
  • executing @electron/rebuild  electronVersion=37.5.1 arch=x64 buildFromSource=false appDir=./
  • installing native dependencies  arch=x64
  • preparing       moduleName=registry-js arch=x64
  ⨯ Could not detect abi for version 37.5.1 and runtime electron.  Updating "node-abi" might help solve this issue if it is a new release of electron  failedTask=build stackTrace=Error: Could not detect abi for version 37.5.1 and runtime electron.  Updating "node-abi" might help solve this issue if it is a new release of electron
    at Object.getAbi (/build/source/node_modules/node-abi/index.js:39:9)
    at get ABI (/build/source/node_modules/@electron/rebuild/lib/rebuild.js:89:39)
    at PrebuildInstall.prebuiltModuleExists (/build/source/node_modules/@electron/rebuild/lib/module-type/prebuild-install.js:61:179)
    at ModuleRebuilder.prebuildInstallNativeModuleExists (/build/source/node_modules/@electron/rebuild/lib/module-rebuilder.js:70:37)
    at Rebuilder.rebuildModuleAt (/build/source/node_modules/@electron/rebuild/lib/rebuild.js:146:35)
    at async Rebuilder.rebuild (/build/source/node_modules/@electron/rebuild/lib/rebuild.js:111:17)</pre>

gfn-electron
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
  • electron-builder  version=25.1.8 os=6.12.48
  • loaded configuration  file=package.json ("build" field)
  • writing effective config  file=dist/builder-effective-config.yaml
  • executing @electron/rebuild  electronVersion=37.5.1 arch=x64 buildFromSource=false appDir=./
  • installing native dependencies  arch=x64
  • preparing       moduleName=register-scheme arch=x64
  ⨯ Could not detect abi for version 37.5.1 and runtime electron.  Updating "node-abi" might help solve this issue if it is a new release of electron  failedTask=build stackTrace=Error: Could not detect abi for version 37.5.1 and runtime electron.  Updating "node-abi" might help solve this issue if it is a new release of electron
    at Object.getAbi (/build/source/node_modules/node-abi/index.js:39:9)
    at get ABI (/build/source/node_modules/@electron/rebuild/lib/rebuild.js:89:39)
    at PrebuildInstall.prebuiltModuleExists (/build/source/node_modules/@electron/rebuild/lib/module-type/prebuild-install.js:59:179)
    at ModuleRebuilder.prebuildInstallNativeModuleExists (/build/source/node_modules/@electron/rebuild/lib/module-rebuilder.js:70:37)
    at Rebuilder.rebuildModuleAt (/build/source/node_modules/@electron/rebuild/lib/rebuild.js:143:35)
    at async Rebuilder.rebuild (/build/source/node_modules/@electron/rebuild/lib/rebuild.js:115:17)</pre>
