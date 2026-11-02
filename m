From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] electron_{43,44,45}: updates
Date: Mon, 02 Nov 2026 12:29:35 +0000
Message-ID: <581928.c6577167151@nixpkgs.nixlore.dev>
In-Reply-To: <581928@nixpkgs.nixlore.dev>
References: <581928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581928#issuecomment-6577167151
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 581928`
Commit: `cfb29c7e2cbce3c7b38b3ab2004588424b18aed3`

---
### `x86_64-linux`

  ⏩ 1 package marked as broken and skipped:

- inav-configurator

  ❌ 38 packages failed to build:

- electron_44
- ddm
- freetube
- gitify
- gridtracker2
- breaktimer
- appium-inspector
- drawio
- lx-music-desktop
- netron
- notion-electron
- drawio-headless
- pandoc-drawio-filter
- pocket-casts
- legcord
- paseo-desktop
- gomuks-desktop
- element-desktop
- mailspring
- silverfort-client
- pvzge
- opencode-desktop
- pear-desktop
- super-productivity
- trilium-desktop
- isabelle
- python314Packages.mkdocs-drawio-exporter
- ivpn-ui
- isabelle-components.isabelle-linter
- vesktop
- tlaps
- zennotes-desktop
- zulip
- t3code
- podman-desktop
- vrcx
- signal-desktop
- python313Packages.mkdocs-drawio-exporter

  ✅ 121 packages built:

- electron-chromedriver (electron-chromedriver_43)
- electron-chromedriver_44
- electron-bin (electron_43-bin)
- electron (electron_43)
- awakened-poe-trade
- bitfocus-companion
- camunda-modeler
- affine-bin
- ariang-native
- cheating-daddy
- bitwarden-desktop
- affine
- electron_44-bin
- figma-linux
- caprine
- bilibili
- fcast-receiver
- chatd
- deezer-desktop
- bitwarden-directory-connector
- fastmail-desktop
- blockbench
- aonsoku
- expresslrs-configurator
- dopamine
- google-chat-linux
- filen-desktop
- electron-fiddle
- antimatter-dimensions
- equibop
- folo
- breitbandmessung
- flaci
- actual-client
- folia-major
- goofcord
- iptvnator
- bruno
- deltachat-desktop
- kando
- headset
- antares
- mattermost-desktop
- morgen
- ente-desktop
- kopia-ui
- joplin-desktop
- github-desktop
- knockoutcitylauncher
- nix-tour
- mqtt-explorer
- picgo
- openfortivpn-webview
- headlamp
- mullvad-vpn
- kuro
- proton-pass
- musicfree-desktop
- marktext
- obsidian
- revolt-desktop
- httptoolkit
- protonmail-desktop
- recordly
- ride
- raindrop
- shogihome
- pritunl-client
- rocketchat-desktop
- stoat-desktop
- sieve-editor-gui
- session-desktop
- r2modman
- stretchly
- graphest
- terra-station
- tetrio-desktop
- standardnotes
- teams-for-linux
- slacky
- thorium-reader
- uhk-agent
- uhk-udev-rules
- vacuum-tube
- sylk
- uivonim
- splayer-next
- unofficial-homestuck-collection
- vikunja-desktop
- webeep-sync
- sparkle
- yandex-music
- twinejs
- webtorrent_desktop
- whatsapp-electron
- ytmdesktop
- threema-desktop
- wire-desktop
- waypaper-engine
- z-library-desktop
- zepp-simulator
- winboat
- gdlauncher-carbon
- siyuan
- webcord-vencord
- webcord
- goose-desktop
- feishin
- repath-studio
- frama-c-gui
- voicevox
- ytdownloader
- sharedown
- anytype
- slimevr
- itch
- heroic-unwrapped
- heroic
- bs-manager
- rstudio
- rstudioWrapper

---

gridtracker2
<pre>npm warn Unknown env config &quot;arch&quot;. This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
  • electron-builder  version=26.1.0 os=6.18.57
  • artifacts will be published if draft release exists  reason=CI detected
  • loaded configuration  file=/build/source/electron-builder.yml
  • writing effective config  file=dist/builder-effective-config.yaml
  • skipped dependencies rebuild  reason=npmRebuild is set to false
  • packaging       platform=linux arch=x64 electron=43.8.6 appOutDir=dist/linux-unpacked
  • using custom unpacked Electron distribution  electronDist=/build/tmp.HdbX1spoJy
  • copying unpacked Electron  source=/build/tmp.HdbX1spoJy destination=/build/source/dist/linux-unpacked
  ⨯ Failed to parse dependencies tree: Expected double-quoted property name in JSON at position 786393 (line 16780 column 8). Use DEBUG=electron-builder env var to see the dependency query output.  failedTask=build stackTrace=Error: Failed to parse dependencies tree: Expected double-quoted property name in JSON at position 786393 (line 16780 column 8). Use DEBUG=electron-builder env var to see the dependency query output.
    at retries (/build/source/node_modules/app-builder-lib/src/node-module-collector/nodeModulesCollector.ts:62:17)
    at retry (/build/source/node_modules/builder-util/node_modules/builder-util-runtime/src/retry.ts:9:12)
    at NpmNodeModulesCollector.getNodeModules (/build/source/node_modules/app-builder-lib/src/node-module-collector/nodeModulesCollector.ts:24:21)
    at computeNodeModuleFileSets (/build/source/node_modules/app-builder-lib/src/util/appFileCopier.ts:186:14)
    at /build/source/node_modules/app-builder-lib/src/platformPackager.ts:490:34
    at async Promise.all (index 0)
    at AsyncTaskManager.awaitTasks (/build/source/node_modules/builder-util/src/asyncTaskManager.ts:65:25)
    at LinuxPackager.doPack (/build/source/node_modules/app-builder-lib/src/platformPackager.ts:307:5)
    at LinuxPackager.pack (/build/source/node_modules/app-builder-lib/src/platformPackager.ts:158:5)
    at Packager.doBuild (/build/source/node_modules/app-builder-lib/src/packager.ts:507:11)</pre>

isabelle
<pre>*** Solver z3: Solver terminated abnormally with error code 139
*** At command &quot;by&quot; (line 137 of &quot;~~/src/HOL/SMT_Examples/SMT_Tests.thy&quot;)
*** Solver z3: Solver terminated abnormally with error code 139
*** At command &quot;by&quot; (line 94 of &quot;~~/src/HOL/SMT_Examples/SMT_Tests.thy&quot;)
*** Solver z3: Solver terminated abnormally with error code 139
*** At command &quot;by&quot; (line 65 of &quot;~~/src/HOL/SMT_Examples/SMT_Tests.thy&quot;)
*** Solver z3: Solver terminated abnormally with error code 139
*** At command &quot;by&quot; (line 111 of &quot;~~/src/HOL/SMT_Examples/SMT_Tests.thy&quot;)
*** Solver z3: Solver terminated abnormally with error code 139
*** At command &quot;by&quot; (line 107 of &quot;~~/src/HOL/SMT_Examples/SMT_Tests.thy&quot;)
*** Solver z3: Solver terminated abnormally with error code 139
*** At command &quot;by&quot; (line 81 of &quot;~~/src/HOL/SMT_Examples/SMT_Tests.thy&quot;)
*** Solver z3: Solver terminated abnormally with error code 139
*** At command &quot;by&quot; (line 74 of &quot;~~/src/HOL/SMT_Examples/SMT_Tests.thy&quot;)
*** Solver z3: Solver terminated abnormally with error code 139
*** At command &quot;by&quot; (line 26 of &quot;~~/src/HOL/SMT_Examples/SMT_Tests.thy&quot;)
Unfinished session(s): HOL-SMT_Examples

Finished at Mon Nov 2 12:16:46 GMT 2026
0:02:03 elapsed time, 0:02:25 cpu time, factor 1.18</pre>
