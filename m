From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] electron_43: init at 43.1.0, electron-{bin,chromedriver}: drop x86_64-darwin support
Date: Wed, 15 Jul 2026 04:25:58 +0000
Message-ID: <537831.c4976852844@nixpkgs.nixlore.dev>
In-Reply-To: <537831@nixpkgs.nixlore.dev>
References: <537831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537831#issuecomment-4976852844
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 537831`
Commit: `d2aa23e87f2e8ad53169d7792e1857eecd6ff5bc`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- aonsoku
- cherry-studio

  :x: 7 packages failed to build:

- ddm
- electron_43
- rstudio
- rstudioWrapper
- session-desktop
- silverfort-client
- voicevox

  :white_check_mark: 148 packages built:

- affine
- affine-bin
- antares
- antimatter-dimensions
- anytype
- appium-inspector
- awakened-poe-trade
- bilibili
- bitfocus-companion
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
- electron (electron_41)
- electron-chromedriver_43
- electron-fiddle
- electron_40
- electron_42
- electron_43-bin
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
- freetube
- gclient2nix
- gdlauncher-carbon
- github-desktop
- gitify
- goofcord
- google-chat-linux
- graphest
- gridtracker2
- headlamp
- headset
- heroic
- heroic-unwrapped
- httptoolkit
- inav-configurator
- isabelle
- isabelle-components.isabelle-linter
- itch
- ivette
- ivpn-ui
- jitsi-meet-electron
- joplin-desktop
- kando
- koodo-reader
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
- musicfree-desktop
- netron
- nix-tour
- obsidian
- opencode-desktop
- openfortivpn-webview
- openscreen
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
- redisinsight
- repath-studio
- revolt-desktop
- ride
- rocketchat-desktop
- sharedown
- shiru
- shogihome
- sieve-editor-gui
- signal-desktop
- siyuan
- slacky
- slimevr
- solidtime-desktop
- sparkle
- splayer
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
- vrcx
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

rstudio
<pre>node_modules/@vscode/vsce/vsce: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/lnfxdsvvm1srsa9kk94s7jqw06yq1h2d-nodejs-24.18.0/bin/node&quot;
node_modules/@vscode/test-electron/killTree.sh: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/v8llyqw71lygr2llhmcc8ya5bdlzq45v-bash-5.3p9/bin/sh&quot;
node_modules/@vscode/test-electron/.husky/pre-commit: interpreter directive changed from &quot;#!/usr/bin/env sh&quot; to &quot;/nix/store/v8llyqw71lygr2llhmcc8ya5bdlzq45v-bash-5.3p9/bin/sh&quot;
node_modules/rimraf/bin.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/lnfxdsvvm1srsa9kk94s7jqw06yq1h2d-nodejs-24.18.0/bin/node&quot;
node_modules/pinyin/bin/pinyin: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/lnfxdsvvm1srsa9kk94s7jqw06yq1h2d-nodejs-24.18.0/bin/node&quot;
node_modules/nanoid/bin/nanoid.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/lnfxdsvvm1srsa9kk94s7jqw06yq1h2d-nodejs-24.18.0/bin/node&quot;
node_modules/http-server/bin/http-server: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/lnfxdsvvm1srsa9kk94s7jqw06yq1h2d-nodejs-24.18.0/bin/node&quot;
node_modules/concurrently/dist/bin/concurrently.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/lnfxdsvvm1srsa9kk94s7jqw06yq1h2d-nodejs-24.18.0/bin/node&quot;
node_modules/esbuild/bin/esbuild: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/lnfxdsvvm1srsa9kk94s7jqw06yq1h2d-nodejs-24.18.0/bin/node&quot;
node_modules/crc-32/bin/crc32.njs: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/lnfxdsvvm1srsa9kk94s7jqw06yq1h2d-nodejs-24.18.0/bin/node&quot;
node_modules/sentence-splitter/bin/cmd.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/lnfxdsvvm1srsa9kk94s7jqw06yq1h2d-nodejs-24.18.0/bin/node&quot;
node_modules/tree-kill/cli.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/lnfxdsvvm1srsa9kk94s7jqw06yq1h2d-nodejs-24.18.0/bin/node&quot;
node_modules/terser/bin/uglifyjs: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/lnfxdsvvm1srsa9kk94s7jqw06yq1h2d-nodejs-24.18.0/bin/node&quot;
node_modules/terser/bin/terser: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/lnfxdsvvm1srsa9kk94s7jqw06yq1h2d-nodejs-24.18.0/bin/node&quot;
node_modules/touch/bin/nodetouch.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/lnfxdsvvm1srsa9kk94s7jqw06yq1h2d-nodejs-24.18.0/bin/node&quot;
node_modules/acorn-jsx/node_modules/acorn/bin/acorn: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/lnfxdsvvm1srsa9kk94s7jqw06yq1h2d-nodejs-24.18.0/bin/node&quot;
node_modules/esbuild-windows-arm64/bin/esbuild: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/lnfxdsvvm1srsa9kk94s7jqw06yq1h2d-nodejs-24.18.0/bin/node&quot;
finished yarnConfigHook
/build/source
ln: failed to create symbolic link &#x27;dependencies/dictionaries/ru_RU.aff&#x27;: File exists</pre>

session-desktop
<pre>Progress: resolved 1254, reused 0, downloaded 0, added 0
Progress: resolved 1254, reused 905, downloaded 0, added 0
Progress: resolved 1254, reused 1249, downloaded 0, added 0
Progress: resolved 1254, reused 1253, downloaded 0, added 0
Progress: resolved 1254, reused 1254, downloaded 0, added 0
 ERR_PNPM_MISSING_TARBALL_INTEGRITY  Cannot install package &quot;@emoji-mart/data@https://github.com/session-foundation/session-emoji-mart/releases/download/v5.6.0/emoji-mart-data-v1.2.1.tgz&quot;: its lockfile entry has no &quot;integrity&quot; field, so pnpm cannot verify the downloaded tarball.

The lockfile may be corrupted or have been tampered with. Restore it from a trusted source, or delete it and re-run installation without --frozen-lockfile to regenerate.
Progress: resolved 1254, reused 1254, downloaded 0, added 0

ERROR: pnpm failed to install dependencies

If you see ERR_PNPM_NO_OFFLINE_TARBALL above this, follow these to fix the issue:
1. Set pnpmDeps.hash to &quot;&quot; (empty string)
2. Build the derivation and wait for it to fail with a hash mismatch
3. Copy the &#x27;got: sha256-&#x27; value back into the pnpmDeps.hash field

If you see ERR_PNPM_LOCKFILE_CONFIG_MISMATCH above this, try changing the pnpm version
Found &#x27;pnpm&#x27; with version &#x27;10.34.5&#x27;
</pre>
