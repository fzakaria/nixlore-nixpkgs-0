From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/43] electron_{41,42,43,44}: updates
Date: Fri, 25 Sep 2026 19:08:51 +0000
Message-ID: <563238.c5838092339@nixpkgs.nixlore.dev>
In-Reply-To: <563238@nixpkgs.nixlore.dev>
References: <563238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563238#issuecomment-5838092339
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 563238`
Commit: `7e947be4127c4f09888995147afa68ab7232c287`

---
### `x86_64-linux`

  :fast_forward: 8 packages marked as broken and skipped:

- electron_41
- electron_41-bin
- inav-configurator
- jitsi-meet-electron
- koodo-reader
- openscreen
- redisinsight
- solidtime-desktop

  :x: 3 packages failed to build:

- ddm
- netron
- silverfort-client

  :white_check_mark: 160 packages built:

- actual-client
- affine
- affine-bin
- antares
- antimatter-dimensions
- anytype
- aonsoku
- appium-inspector
- awakened-poe-trade
- bilibili
- bitfocus-companion
- bitwarden-desktop
- bitwarden-directory-connector
- blockbench
- breaktimer
- breitbandmessung
- bruno
- bs-manager
- camunda-modeler
- caprine
- chatd
- cheating-daddy
- deezer-desktop
- deltachat-desktop
- dopamine
- drawio
- drawio-headless
- electron (electron_43)
- electron-bin (electron_43-bin)
- electron-chromedriver (electron-chromedriver_43)
- electron-chromedriver_41
- electron-chromedriver_42
- electron-chromedriver_44
- electron-fiddle
- electron_42
- electron_42-bin
- electron_44
- electron_44-bin
- element-desktop
- ente-desktop
- equibop
- expresslrs-configurator
- fastmail-desktop
- fcast-receiver
- feishin
- figma-linux
- filen-desktop
- flaci
- folia-major
- folo
- frama-c-gui
- freetube
- gdlauncher-carbon
- github-desktop
- gitify
- gomuks-desktop
- goofcord
- google-chat-linux
- goose-desktop
- graphest
- gridtracker2
- headlamp
- headset
- heroic
- heroic-unwrapped
- httptoolkit
- iptvnator
- isabelle
- isabelle-components.isabelle-linter
- itch
- ivpn-ui
- joplin-desktop
- kando
- knockoutcitylauncher
- kopia-ui
- kuro
- legcord
- losslesscut
- lx-music-desktop
- mailspring
- marktext
- mattermost-desktop
- morgen
- mqtt-explorer
- mullvad-vpn
- musicfree-desktop
- nix-tour
- notion-electron
- obsidian
- opencode-desktop
- openfortivpn-webview
- pandoc-drawio-filter
- pear-desktop
- penpot-desktop
- picgo
- pocket-casts
- podman-desktop
- pritunl-client
- proton-pass
- protonmail-desktop
- pvzge
- python313Packages.mkdocs-drawio-exporter
- python314Packages.mkdocs-drawio-exporter
- r2modman
- raindrop
- repath-studio
- revolt-desktop
- ride
- rocketchat-desktop
- rstudio
- rstudioWrapper
- session-desktop
- sharedown
- shiru
- shogihome
- sieve-editor-gui
- signal-desktop
- siyuan
- slacky
- slimevr
- sparkle
- splayer-next
- standardnotes
- stoat-desktop
- stretchly
- super-productivity
- sylk
- t3code
- teams-for-linux
- terra-station
- tetrio-desktop
- thorium-reader
- threema-desktop
- tlaps
- trilium-desktop
- twinejs
- uhk-agent
- uhk-udev-rules
- uivonim
- unofficial-homestuck-collection
- vacuum-tube
- vesktop
- vikunja-desktop
- voicevox
- vrcx
- waypaper-engine
- webcord
- webcord-vencord
- webeep-sync
- webtorrent_desktop
- whatsapp-electron
- winboat
- wire-desktop
- yandex-music
- ytdownloader
- ytmdesktop
- z-library-desktop
- zennotes-desktop
- zepp-simulator
- zulip

---

netron
<pre>  &quot;version&quot;: &quot;9.0.9&quot;,
  &quot;name&quot;: &quot;netron&quot;,
  &quot;productName&quot;: &quot;Netron&quot;,
  &quot;author&quot;: {
                                       sampleEnd=      }
    }
  }
}

  ⨯ No JSON content found in output  failedTask=build stackTrace=Error: No JSON content found in output
    at NpmNodeModulesCollector.extractJsonFromPollutedOutput (/build/source/node_modules/app-builder-lib/src/node-module-collector/nodeModulesCollector.ts:177:11)
    at NpmNodeModulesCollector.parseDependenciesTree (/build/source/node_modules/app-builder-lib/src/node-module-collector/nodeModulesCollector.ts:150:17)
    at retries (/build/source/node_modules/app-builder-lib/src/node-module-collector/nodeModulesCollector.ts:100:51)
    at retry (/build/source/node_modules/builder-util-runtime/src/retry.ts:9:12)
    at NpmNodeModulesCollector.getNodeModules (/build/source/node_modules/app-builder-lib/src/node-module-collector/nodeModulesCollector.ts:54:31)
    at collectNodeModulesWithLogging (/build/source/node_modules/app-builder-lib/src/util/appFileCopier.ts:225:14)
    at computeNodeModuleFileSets (/build/source/node_modules/app-builder-lib/src/util/appFileCopier.ts:182:16)
    at /build/source/node_modules/app-builder-lib/src/platformPackager.ts:493:34
    at async Promise.all (index 0)
    at AsyncTaskManager.awaitTasks (/build/source/node_modules/builder-util/src/asyncTaskManager.ts:65:25)</pre>
