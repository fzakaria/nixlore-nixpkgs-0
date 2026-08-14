From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.05] python312: 3.12.13 -> 3.12.14
Date: Fri, 14 Aug 2026 11:05:25 +0000
Message-ID: <552393.c5292585095@nixpkgs.nixlore.dev>
In-Reply-To: <552393@nixpkgs.nixlore.dev>
References: <552393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552393#issuecomment-5292585095
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 552393`
Commit: `7e8abe3eb489cc5f69b410c37c38652561485994`

---
### `x86_64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- odoo19
- redisinsight
- snapmaker-luban

  :x: 29 packages failed to build:

- angr-management
- ao3downloader
- apostrophe
- ark-pixel-font
- ceph (ceph-client, ceph-dev, libceph)
- ceph-csi
- coconut
- coq-kernel
- cve-bin-tool
- dart_frog_cli
- dmarc-metrics-exporter
- google-cloud-sdk
- google-cloud-sdk-gce
- jaspr_cli
- mono_repo
- napari
- netexec
- odoo18
- picard
- planetary_annihilation
- qemu_full
- reno
- rucio
- sambaFull (samba4Full)
- sccmhunter
- spoolman
- tribler
- vanguards
- webdev

  :white_check_mark: 182 packages built:

- abracadabra
- adw-gtk3
- age-plugin-se
- ags
- akkoma-admin-fe
- almo
- ardopc
- ardour
- ardour_8
- asciidoc-full
- asciidoc-full-with-plugins
- aubio
- auto-multiple-choice
- bitwarden-desktop
- brutalmaze
- cgtcalc
- clevis
- cockpit
- cosmic-settings-daemon
- cubicsdr
- dart (dart-source)
- dart-sass
- dblatex
- dblatexFull
- deadbeef
- deadbeef-with-plugins
- deadbeefPlugins.headerbar-gtk3
- deadbeefPlugins.lyricbar
- deadbeefPlugins.mpris2
- deadbeefPlugins.musical-spectrum
- deadbeefPlugins.playlist-manager
- deadbeefPlugins.statusnotifier
- deadbeefPlugins.vgmstream
- deadbeefPlugins.waveform-seekbar
- denemo
- dia
- direwolf
- direwolf-unstable
- discourse
- discourseAllPlugins
- disorderfs
- domine
- dump1090-fa
- dumphfdl
- electron-fiddle
- envoy
- fldigi
- flutterPackages-source.v3_41 (flutterPackages-source.stable)
- flutterPackages-source.v3_32
- flutterPackages-source.v3_35
- flutterPackages-source.v3_38
- freedv
- frescobaldi
- fvm
- gitbutler
- gitlab
- gitlab-ee
- gnatPackages.gnatcoll-python3 (gnat13Packages.gnatcoll-python3)
- gnat14Packages.gnatcoll-python3
- gnat15Packages.gnatcoll-python3
- gnat16Packages.gnatcoll-python3
- gnome2.GConf
- gnss-sdr
- gnuradio
- gnuradioPackages.bladeRF
- gnuradioPackages.osmosdr
- godot3-mono
- godot3-mono-debug-server
- godot3-mono-export-templates
- godot3-mono-headless
- godot3-mono-server
- gqrx
- gqrx-gr-audio
- gqrx-portaudio
- grig
- hamlib (hamlib_3)
- hamlib_4
- homer
- hyprpanel
- j2cli
- jekyll
- js8call
- jsonnet
- jtdx
- jwm-settings-manager
- rep (kakounePlugins.rep)
- katawa-shoujo-re-engineered
- klog
- knobkraft-orm
- kohighlights
- libtorrent-rasterbar-1_2_x
- lilypond
- lilypond-unstable
- lilypond-unstable-with-fonts
- lilypond-with-fonts
- luksmeta
- macs2
- mealie
- melos
- misskey
- n8n
- nextpnr-xilinx
- nipap-cli
- openwebrx
- pana
- patray
- peertube
- performous
- pflotran
- pothos
- protoc-gen-dart
- protoc-gen-swift
- python311
- python312
- python313Packages.jianpu-ly
- python313Packages.soapysdr-with-plugins
- python314Packages.jianpu-ly
- python314Packages.soapysdr-with-plugins
- qlog
- qradiolink
- qsstv
- qtractor
- quarkdown
- quarto
- quartoMinimal
- r2modman
- renderdoc
- renpy
- renpyMinimal
- rstudio
- rstudio-server
- rstudioServerWrapper
- rstudioWrapper
- rtl_433
- rustdesk-flutter
- sapling
- sdrangel
- sdrpp
- serverpod_cli
- servo
- shadps4
- shadps4-qtlauncher
- shopware-cli
- sigdigger
- sl1-to-photon
- soapyaudio
- soapysdr-with-plugins
- solfege
- sourcekit-lsp (swiftPackages.sourcekit-lsp)
- srsran
- suscan
- swift (swiftPackages.swift)
- swiftPackages.Dispatch (swift-corelibs-libdispatch)
- swift-format (swiftPackages.swift-format)
- swiftPackages.Foundation
- swiftPackages.XCTest
- swiftPackages.swift-docc
- swiftPackages.swift-driver
- swiftPackages.swift-unwrapped
- swiftPackages.swiftNoSwiftDriver
- swiftpm (swiftPackages.swiftpm)
- swiften
- swiftformat
- tang
- tlf
- trunk-recorder
- tulip
- tuliprox
- unsure
- vaultwarden-webvault
- vikunja
- vikunja-desktop
- voicevox
- vscode-runner
- waagent
- welle-io
- windmill
- wsjtx
- wsjtz
- xlog
- yadm
- zammad

---

Error logs: `x86_64-linux`

dart_frog_cli
<pre>structuredAttrs is enabled
Using versionCheckHook
Running phase: unpackPhase
unpacking source archive /nix/store/l7089whs9yzijv4rkcghj1va45ary60s-source
source root is source/packages/dart_frog_cli
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
ln: failed to create symbolic link &#x27;pubspec.lock&#x27; -&gt; &#x27;&#x27;: No such file or directory</pre>

jaspr_cli
<pre>structuredAttrs is enabled
Using versionCheckHook
Running phase: unpackPhase
unpacking source archive /nix/store/289hnn056izfa6bb58pa1rm3jqykarfl-source
source root is source/packages/jaspr_cli
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
ln: failed to create symbolic link &#x27;pubspec.lock&#x27; -&gt; &#x27;&#x27;: No such file or directory</pre>

mono_repo
<pre>structuredAttrs is enabled
Using versionCheckHook
Running phase: unpackPhase
unpacking source archive /nix/store/f314rh41s9g3xgvazkc4fz9jfakiczwq-source
source root is source/mono_repo
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
ln: failed to create symbolic link &#x27;pubspec.lock&#x27; -&gt; &#x27;&#x27;: No such file or directory</pre>

webdev
<pre>structuredAttrs is enabled
Using versionCheckHook
Running phase: unpackPhase
unpacking source archive /nix/store/s39nc1p2ijs78f7f78wci9hlmky3lcj1-source
source root is source/webdev
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
ln: failed to create symbolic link &#x27;pubspec.lock&#x27; -&gt; &#x27;&#x27;: No such file or directory</pre>
