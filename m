From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] [26.05] electron_{42,43,44}: updates
Date: Mon, 26 Oct 2026 19:22:55 +0000
Message-ID: <576479.c6425249563@nixpkgs.nixlore.dev>
In-Reply-To: <576479@nixpkgs.nixlore.dev>
References: <576479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576479#issuecomment-6425249563
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 576479`
Commit: `08cc5115aeac856fa751aa8bdeb4be9c7ae3c3f3`

---
### `x86_64-linux`

  ⏩ 3 packages marked as broken and skipped:

- sparkle
- slimevr
- redisinsight

  ❌ 5 packages failed to build:

- gitify
- fastmail-desktop
- ddm
- silverfort-client
- z-library-desktop

  ✅ 129 packages built:

- electron-chromedriver (electron-chromedriver_43)
- electron-chromedriver_42
- electron-chromedriver_44
- electron_44-bin
- electron-bin (electron_43-bin)
- electron_42-bin
- electron (electron_43)
- equibop
- affine-bin
- awakened-poe-trade
- antimatter-dimensions
- electron_44
- camunda-modeler
- flaci
- bilibili
- aonsoku
- figma-linux
- cheating-daddy
- deezer-desktop
- folo
- chatd
- google-chat-linux
- appium-inspector
- filen-desktop
- headset
- electron_42
- caprine
- fcast-receiver
- electron-fiddle
- bruno
- bitwarden-directory-connector
- freetube
- goofcord
- antares
- drawio
- gridtracker2
- legcord
- blockbench
- drawio-headless
- affine
- inav-configurator
- mattermost-desktop
- nix-tour
- kuro
- kando
- headlamp
- openfortivpn-webview
- httptoolkit
- kopia-ui
- marktext
- pandoc-drawio-filter
- picgo
- morgen
- protonmail-desktop
- expresslrs-configurator
- obsidian
- proton-pass
- lx-music-desktop
- breitbandmessung
- revolt-desktop
- pear-desktop
- penpot-desktop
- github-desktop
- mqtt-explorer
- pvzge
- ride
- sieve-editor-gui
- netron
- pocket-casts
- losslesscut
- element-desktop
- shogihome
- joplin-desktop
- slacky
- stretchly
- standardnotes
- terra-station
- tetrio-desktop
- pritunl-client
- sylk
- rocketchat-desktop
- twinejs
- teams-for-linux
- stoat-desktop
- uhk-agent
- thorium-reader
- uhk-udev-rules
- vacuum-tube
- uivonim
- session-desktop
- super-productivity
- unofficial-homestuck-collection
- threema-desktop
- whatsapp-electron
- yandex-music
- webtorrent_desktop
- ivpn-ui
- webeep-sync
- vesktop
- isabelle
- isabelle-components.isabelle-linter
- zap-chip-gui
- ytmdesktop
- tlaps
- graphest
- wire-desktop
- zepp-simulator
- zulip
- podman-desktop
- gdlauncher-carbon
- repath-studio
- signal-desktop
- vrcx
- feishin
- python313Packages.mkdocs-drawio-exporter
- ivette
- anytype
- python314Packages.mkdocs-drawio-exporter
- siyuan
- sharedown
- ytdownloader
- bitwarden-desktop
- r2modman
- vikunja-desktop
- voicevox
- itch
- heroic-unwrapped
- heroic
- bs-manager

---

gitify
<pre>  {
    &quot;name&quot;: &quot;gitify&quot;,
    &quot;version&quot;: &quot;6.20.0&quot;,
    &quot;path&quot;: &quot;/build/source&quot;,
                                       sampleEnd=      }
    }
  }
]

  ⨯ No JSON content found in output  failedTask=build stackTrace=Error: No JSON content found in output
    at PnpmNodeModulesCollector.extractJsonFromPollutedOutput (/build/source/node_modules/.pnpm/app-builder-lib@26.8.1_dmg-builder@26.8.1_electron-builder-squirrel-windows@26.8.1/node_modules/app-builder-lib/src/node-module-collector/nodeModulesCollector.ts:177:11)
    at PnpmNodeModulesCollector.parseDependenciesTree (/build/source/node_modules/.pnpm/app-builder-lib@26.8.1_dmg-builder@26.8.1_electron-builder-squirrel-windows@26.8.1/node_modules/app-builder-lib/src/node-module-collector/pnpmNodeModulesCollector.ts:77:51)
    at retries (/build/source/node_modules/.pnpm/app-builder-lib@26.8.1_dmg-builder@26.8.1_electron-builder-squirrel-windows@26.8.1/node_modules/app-builder-lib/src/node-module-collector/nodeModulesCollector.ts:100:51)
    at retry (/build/source/node_modules/.pnpm/builder-util-runtime@9.5.1/node_modules/builder-util-runtime/src/retry.ts:9:12)
    at PnpmNodeModulesCollector.getNodeModules (/build/source/node_modules/.pnpm/app-builder-lib@26.8.1_dmg-builder@26.8.1_electron-builder-squirrel-windows@26.8.1/node_modules/app-builder-lib/src/node-module-collector/nodeModulesCollector.ts:54:31)
    at collectNodeModulesWithLogging (/build/source/node_modules/.pnpm/app-builder-lib@26.8.1_dmg-builder@26.8.1_electron-builder-squirrel-windows@26.8.1/node_modules/app-builder-lib/src/util/appFileCopier.ts:225:14)
    at computeNodeModuleFileSets (/build/source/node_modules/.pnpm/app-builder-lib@26.8.1_dmg-builder@26.8.1_electron-builder-squirrel-windows@26.8.1/node_modules/app-builder-lib/src/util/appFileCopier.ts:182:16)
    at /build/source/node_modules/.pnpm/app-builder-lib@26.8.1_dmg-builder@26.8.1_electron-builder-squirrel-windows@26.8.1/node_modules/app-builder-lib/src/platformPackager.ts:493:34
    at async Promise.all (index 0)
    at AsyncTaskManager.awaitTasks (/build/source/node_modules/.pnpm/builder-util@26.8.1/node_modules/builder-util/src/asyncTaskManager.ts:65:25)</pre>
