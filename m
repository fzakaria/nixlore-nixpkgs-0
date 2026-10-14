From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] electron: allow use of suid sandbox
Date: Wed, 14 Oct 2026 17:20:11 +0000
Message-ID: <560945.c6174135292@nixpkgs.nixlore.dev>
In-Reply-To: <560945@nixpkgs.nixlore.dev>
References: <560945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560945#issuecomment-6174135292
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 560945`
Commit: `c068fb922fb524e611e5bafcbb37668c40d86c94`

---
### `x86_64-linux`

  ⏩ 14 packages marked as broken and skipped:

- cherry-studio
- electron_39
- electron_39-bin
- electron_40
- electron_40-bin
- electron_41
- electron_41-bin
- inav-configurator
- jitsi-meet-electron
- koodo-reader
- logseq
- openscreen
- solidtime-desktop
- redisinsight

  ❌ 3 packages failed to build:

- ddm
- silverfort-client
- teams-for-linux

  ✅ 158 packages built:

- bilibili
- bitwarden-directory-connector
- antares
- appium-inspector
- ariang-native
- breaktimer
- breitbandmessung
- camunda-modeler
- bruno
- caprine
- cheating-daddy
- deezer-desktop
- affine-bin
- affine
- dopamine
- aonsoku
- electron (electron_43)
- electron-bin (electron_43-bin)
- blockbench
- antimatter-dimensions
- electron_42-bin
- deltachat-desktop
- electron_44
- electron_44-bin
- awakened-poe-trade
- electron-fiddle
- equibop
- expresslrs-configurator
- fcast-receiver
- fastmail-desktop
- drawio-headless
- figma-linux
- filen-desktop
- chatd
- flaci
- drawio
- electron_42
- folia-major
- folo
- github-desktop
- gomuks-desktop
- goofcord
- google-chat-linux
- actual-client
- element-desktop
- ente-desktop
- gridtracker2
- headset
- freetube
- feishin
- headlamp
- gitify
- gdlauncher-carbon
- iptvnator
- isabelle
- isabelle-components.isabelle-linter
- kando
- knockoutcitylauncher
- goose-desktop
- kopia-ui
- kuro
- legcord
- httptoolkit
- lx-music-desktop
- losslesscut
- mattermost-desktop
- morgen
- mqtt-explorer
- mullvad-vpn
- mailspring
- netron
- nix-tour
- musicfree-desktop
- obsidian
- notion-electron
- opencode-desktop
- openfortivpn-webview
- pandoc-drawio-filter
- pear-desktop
- paseo-desktop
- penpot-desktop
- pocket-casts
- picgo
- bitwarden-desktop
- proton-pass
- protonmail-desktop
- pvzge
- bitfocus-companion
- python314Packages.mkdocs-drawio-exporter
- r2modman
- raindrop
- pritunl-client
- recordly
- ivpn-ui
- revolt-desktop
- ride
- marktext
- rocketchat-desktop
- anytype
- session-desktop
- graphest
- podman-desktop
- shogihome
- sieve-editor-gui
- shiru
- repath-studio
- slacky
- frama-c-gui
- siyuan
- signal-desktop
- sparkle
- standardnotes
- splayer-next
- stretchly
- sylk
- stoat-desktop
- super-productivity
- terra-station
- tetrio-desktop
- thorium-reader
- threema-desktop
- t3code
- trilium-desktop
- twinejs
- uhk-agent
- uhk-udev-rules
- tlaps
- uivonim
- vacuum-tube
- unofficial-homestuck-collection
- vesktop
- waypaper-engine
- webcord
- webcord-vencord
- webeep-sync
- webtorrent_desktop
- whatsapp-electron
- vrcx
- wire-desktop
- yandex-music
- python313Packages.mkdocs-drawio-exporter
- ytmdesktop
- z-library-desktop
- slimevr
- zepp-simulator
- zulip
- ytdownloader
- zennotes-desktop
- sharedown
- vikunja-desktop
- itch
- bs-manager
- voicevox
- winboat
- rstudio
- rstudioWrapper
- heroic
- heroic-unwrapped

---

teams-for-linux
<pre>✅ Release info ready for Linux publishing
   Release Name: 2.25.0
   Release Date: 2026-10-09
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
~/source/build/icons ~/source
~/source
Copying &#x27;/nix/store/n3cayjcp9jg1v03ljsmnr13bq5imr2qp-teams-for-linux.desktop/share/applications/teams-for-linux.desktop&#x27; into &#x27;/nix/store/5j4ghmiqxa9v2y8kgsqmykwpl985pl2k-teams-for-linux-2.25.0/share/applications&#x27;
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/5j4ghmiqxa9v2y8kgsqmykwpl985pl2k-teams-for-linux-2.25.0
checking for references to /build/ in /nix/store/5j4ghmiqxa9v2y8kgsqmykwpl985pl2k-teams-for-linux-2.25.0...
patching script interpreter paths in /nix/store/5j4ghmiqxa9v2y8kgsqmykwpl985pl2k-teams-for-linux-2.25.0
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
Did not find version 2.25.0 in the output of the command /nix/store/5j4ghmiqxa9v2y8kgsqmykwpl985pl2k-teams-for-linux-2.25.0/bin/teams-for-linux --version
[1085:1014/170149.274057:FATAL:sandbox/linux/suid/client/setuid_sandbox_host.cc:166] The SUID sandbox helper binary was found, but is not configured correctly. Rather than run without sandboxing I&#x27;m aborting now. You need to make sure that {{storeDir}}/libexec/electron/chrome-sandbox is owned by root and has mode 4755.
Did not find version 2.25.0 in the output of the command /nix/store/5j4ghmiqxa9v2y8kgsqmykwpl985pl2k-teams-for-linux-2.25.0/bin/teams-for-linux --help
[1094:1014/170149.427454:FATAL:sandbox/linux/suid/client/setuid_sandbox_host.cc:166] The SUID sandbox helper binary was found, but is not configured correctly. Rather than run without sandboxing I&#x27;m aborting now. You need to make sure that {{storeDir}}/libexec/electron/chrome-sandbox is owned by root and has mode 4755.</pre>

I can't apply the mullvad-vpn trick to teams-for-linux, as it require `--version` to display the version
