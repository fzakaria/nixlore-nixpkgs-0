From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] electron{,-bin,-chromedriver}: 37 -> 38
Date: Tue, 23 Sep 2025 11:54:29 +0000
Message-ID: <445470.c3323686398@nixpkgs.nixlore.dev>
In-Reply-To: <445470@nixpkgs.nixlore.dev>
References: <445470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445470#issuecomment-3323686398
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 445470`
Commit: `1216c5fd958c1445c2c7aac46f9f806a5fd51af2`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- ddm
- penpot-desktop

  :white_check_mark: 78 packages built:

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
- figma-linux
- flaci
- folo
- freetube
- gdlauncher-carbon
- gitify
- goofcord
- google-chat-linux
- headset
- itch
- ivpn-ui
- jitsi-meet-electron
- kando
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
- slacky
- splayer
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
- vacuum-tube
- vesktop
- voicevox
- webtorrent_desktop
- whatsapp-electron
- yandex-music
- youtube-music
- ytdownloader
- ytmdesktop
- zap-chip-gui
- zepp-simulator

---

Error logs: `x86_64-linux`

penpot-desktop
<pre>node_modules/@npmcli/move-file/node_modules/mkdirp/bin/cmd.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/a83yhhb3dibglaj5s80pxsr19s05d071-nodejs-24.8.0/bin/node&quot;
node_modules/rimraf/bin.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/a83yhhb3dibglaj5s80pxsr19s05d071-nodejs-24.8.0/bin/node&quot;
node_modules/electron/cli.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/a83yhhb3dibglaj5s80pxsr19s05d071-nodejs-24.8.0/bin/node&quot;
node_modules/lint-staged/bin/lint-staged.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/a83yhhb3dibglaj5s80pxsr19s05d071-nodejs-24.8.0/bin/node&quot;
node_modules/extract-zip/cli.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/a83yhhb3dibglaj5s80pxsr19s05d071-nodejs-24.8.0/bin/node&quot;
npm warn Unknown env config &quot;nodedir&quot;. This will stop working in the next major version of npm.
npm warn Unknown env config &quot;platform&quot;. This will stop working in the next major version of npm.
npm warn Unknown env config &quot;arch&quot;. This will stop working in the next major version of npm.
rebuilt dependencies successfully
patching script interpreter paths in node_modules
Finished npmConfigHook
patchPhase completed in 1 minutes 47 seconds
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
ERROR: electron version mismatch</pre>
