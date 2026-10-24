From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] libpng12: drop
Date: Sat, 24 Oct 2026 11:20:04 +0000
Message-ID: <577920.c6383577857@nixpkgs.nixlore.dev>
In-Reply-To: <577920@nixpkgs.nixlore.dev>
References: <577920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577920#issuecomment-6383577857
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No new failures!

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 577920`
Commit: `505c2b234f2833bcbaec1adbaa2a413cae52422c`

---
### `x86_64-linux`

  ⏩ 2 packages marked as broken and skipped:

- fspy
- teensyduino

  ⏩ 3 packages present in ofBorg's evaluation, but not found in the checkout:

- exrtools
- framesh
- libpng12

  ⏩ 1 package blacklisted:

- appimage-run-tests

  ❌ 5 packages failed to build:

- cisco-packet-tracer_9
- gearlever
- nosql-booster
- starc
- volanta

  ✅ 156 packages built:

- anki-bin
- altair
- archipelago
- archon-lite
- arduino-ide
- artisan
- artix-games-launcher
- badlion-client
- bazecor
- betterdiscord-installer
- beyond-all-reason
- bitcomet
- altus
- beeper
- appimage-run
- buckets
- bloomrpc
- bootstrap-studio
- buttercup-desktop
- cables
- caido-desktop
- caprine-bin
- capacities
- apidog
- chatzone-desktop
- chrysalis
- clash-nyanpasu
- clickup
- clockify
- codux
- cozy-drive
- crypto-org-wallet
- cubelify
- dbgate
- cura-appimage
- fbv
- deskreen
- electron-mail
- everdo
- fiddler-everywhere
- engauge-digitizer
- firefly-desktop
- fluent-reader
- freelens-bin
- ftb-app
- gdevelop
- gsender
- flexoptix-app
- hamrs
- hamrs-pro
- hamsket
- handheld-daemon-ui
- heynote
- hifile
- hoppscotch
- httpie-desktop
- hydralauncher
- insomnia
- irccloud
- jan
- jbrowse
- jet-pilot
- jetbrains-toolbox
- kchat
- keet
- kirimoto
- kmeet
- krunker
- labymod-launcher
- lbry
- ldtk
- lens
- ledger-live-desktop
- listen1
- lmath
- lmstudio
- lmstudio-bionic
- golden-cheetah-bin
- losslesscut-bin
- lunar-client
- lunatask
- lycheeslicer
- mathpix-snipping-tool
- mendeley
- mobilecoin-wallet
- mochi
- mockoon
- molotov
- motrix
- muffon
- mqttx
- mycrypto
- nosql-workbench
- notable
- notion-app-enhanced
- notesnook
- nuclear
- p3x-onenote
- osu-lazer-bin
- paperlib
- pinokio
- parsify
- pngtools
- plexamp
- protonup-qt
- proxyman
- pureref
- qidi-studio
- qidi-slicer-bin
- quba
- quiet
- railway-wallet
- rambox
- raven-reader
- redact
- remnote
- requestly
- saleae-logic-2
- simplenote
- simplex-chat-desktop
- sleek-todo
- snipaste
- sonixd
- speed-dreams
- sozi
- spinshare
- ssb-patchwork
- status-im
- steam-art-manager
- steam-rom-manager
- sunsama
- timeular
- todoist-electron
- transcribe
- trucky
- trezor-suite
- tusk
- tutanota-desktop
- upscayl
- via
- vial
- vita3k
- wechat
- wootility
- grafana-reporter
- xlights
- wowup-cf
- xnconvert
- xnviewmp
- quartus-prime-lite
- zecwallet-lite
- zoho-mail-desktop
- immersed
- ankama-launcher
- zettlr
- ucblogo

---

gearlever
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;dropIconThemeCache&quot; }
Removing /nix/store/rinbyic4rxwzy7bp2xba6yl10sf0bzw8-gearlever-3.4.7/share/icons/hicolor/icon-theme.cache
Running phase: mimeinfoPreFixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;mimeinfoPreFixupPhase&quot; }
Running phase: dropIconThemeCache
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;dropIconThemeCache&quot; }
Running phase: dropIconThemeCache
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;dropIconThemeCache&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/rinbyic4rxwzy7bp2xba6yl10sf0bzw8-gearlever-3.4.7
shrinking /nix/store/rinbyic4rxwzy7bp2xba6yl10sf0bzw8-gearlever-3.4.7/share/gearlever/gearlever/assets/demo.AppImage
checking for references to /build/ in /nix/store/rinbyic4rxwzy7bp2xba6yl10sf0bzw8-gearlever-3.4.7...
patching script interpreter paths in /nix/store/rinbyic4rxwzy7bp2xba6yl10sf0bzw8-gearlever-3.4.7
stripping (with command strip and flags -S -p) in /nix/store/rinbyic4rxwzy7bp2xba6yl10sf0bzw8-gearlever-3.4.7/bin
Rewriting #!/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3 to #!/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8
wrapping `/nix/store/rinbyic4rxwzy7bp2xba6yl10sf0bzw8-gearlever-3.4.7/bin/gearlever&#x27;...
&lt;stdin&gt;: In function ‘main’:
&lt;stdin&gt;:62:6: error: #error makeCWrapper: Unknown argument ${gappsWrapperArgs[@]}
&lt;stdin&gt;:63:6: error: #error makeCWrapper: Unknown argument --prefix PATH : /nix/store/3dl20ncpnlxr3ls3235smsg5ln849a1d-file-5.48/bin:/nix/store/90s57svwlkmix0pyd5wmz21ml95pzy2r-7zz-26.04/bin:/nix/store/bxaddvz98rw7pn24gcrjix69q6np2gq8-which-2.25/bin:/nix/store/mkx34clkqm7mqfv3yr7cg9zc5v1b2n4a-appimage-run-0/bin:/nix/store/5g57f895rw131qf8yrpkl536rxcc89yn-desktop-file-utils-0.28/bin:/nix/store/21x3h3vhp1rr6l2bzfwsia0a6bclvy4r-gtk4-4.22.4-dev/bin:/nix/store/0a584d1b9csvk900bdg4pf7vzkx1v7jl-binutils-wrapper-2.46/bin:/nix/store/hf9wcn7jhcynf4ihndzbscbknx97in30-libnotify-0.8.8/bin:/nix/store/31a8pm28j85pidb0wga6a09ljl3dz65q-dwarfs-0.15.8/bin:/nix/store/986sr0g2d92gsnrjn0kvb6gnxfmw8srg-squashfs-tools-4.7.5/bin</pre>
