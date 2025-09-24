From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dpkg: fix build on case-insensitive filesystems; add install check
Date: Wed, 24 Sep 2025 20:05:41 +0000
Message-ID: <445168.c3330495170@nixpkgs.nixlore.dev>
In-Reply-To: <445168@nixpkgs.nixlore.dev>
References: <445168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445168#issuecomment-3330495170
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 445168`
Commit: [`0169c4fe8f36cb577a31bc6b4fc25f563aa3215d`](https://github.com/NixOS/nixpkgs/commit/0169c4fe8f36cb577a31bc6b4fc25f563aa3215d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0169c4fe8f36cb577a31bc6b4fc25f563aa3215d..pull/445168/head))
Merge: [`4d68c7a8f33fcc567079296613b94d8d7a8f0ccc`](https://github.com/NixOS/nixpkgs/commit/4d68c7a8f33fcc567079296613b94d8d7a8f0ccc)

Logs: https://github.com/UlyssesZh/nixpkgs-review-gha/actions/runs/17968566124

---
### `x86_64-linux`

  :fast_forward: 10 packages marked as broken and skipped:

- beekeeper-studio
- bitcomet
- deltatouch
- gfie
- googleearth-pro
- holochain-launcher
- lomiri.morph-browser
- lomiri.morph-browser.doc
- runescape
- tonelib-zoom

  :x: 21 packages failed to build:

- ciscoPacketTracer7
- ciscoPacketTracer8
- hqplayer-desktop
- hqplayer-desktop.doc
- ideamaker
- jigasi
- mblock-mlink
- mullvad-vpn
- odafileconverter
- odoo16
- odoo16.dist
- odoo17
- odoo17.dist
- tests.buildFHSEnv.liblzma
- tests.buildFHSEnv.libtinfo
- tests.hardeningFlags-clang.allExplicitDisabledPie
- tests.hardeningFlags-clang.pieExplicitDisabled
- upwork
- wechat-uos
- wonderdraft
- xunlei-uos

  :white_check_mark: 364 packages built:

- airtame
- aja-desktop-software
- alfaview
- amdenc
- amf
- android-studio-for-platform (androidStudioForPlatformPackages.stable)
- androidStudioForPlatformPackages.canary
- ipscan (angryipscanner)
- apkg
- apkg.dist
- appgate-sdp
- apt
- apt.dev
- apt.doc
- apt.man
- aptakube
- aws-workspaces
- ayatana-indicator-bluetooth
- ayatana-indicator-datetime
- ayatana-indicator-display
- ayatana-indicator-power
- ayatana-indicator-session
- ayatana-indicator-sound
- bdf2psf
- beyond-identity
- bilibili
- bisq2
- bitscope.chart
- bitscope.console
- bitscope.display
- bitscope.dso
- bitscope.logic
- bitscope.meter
- bitscope.proto
- bitscope.server
- bitwig-studio (bitwig-studio5)
- bitwig-studio3
- bitwig-studio4
- bitwig-studio5-unwrapped
- blackfire
- brave
- breitbandmessung
- cargo-deb
- cato-client
- cider-2
- cloudflare-warp
- cozette
- cups-brother-dcp1610wlpr
- cups-brother-dcpl3550cdw
- cups-brother-dcpt310
- cups-brother-dcpt725dw
- cups-brother-hl1110
- cups-brother-hl1210w
- cups-brother-hl2260d
- cups-brother-hl3140cw
- cups-brother-hl3170cdw
- cups-brother-hll2340dw
- cups-brother-hll2350dw
- cups-brother-hll2375dw
- cups-brother-hll3230cdw
- cups-brother-mfcl2750dw
- cups-brother-mfcl2800dw
- dcp375cw-cupswrapper
- dcp375cwlpr
- dcp9020cdw-cupswrapper
- dcp9020cdwlpr
- debian-devscripts
- debootstrap
- debos
- deconz
- deezer-enhanced
- dell-command-configure
- distrobuilder
- dpkg
- easyroam-connect-desktop
- edgetpu-compiler
- eigenwallet
- enpass
- epson-alc1100
- eudic
- expressvpn
- feishu
- fflinuxprint
- flashprint
- fxlinuxprint
- fxlinuxprintutil
- gamepad-tool
- git-buildpackage
- git-buildpackage.dist
- gohufont
- greenfoot
- guymager
- hakuneko
- headset
- hydra
- hydra.doc
- insync
- insync-nautilus
- intune-portal
- jibri
- jicofo
- jitsi-meet-prosody
- jitsi-videobridge
- keeweb
- kodelife
- koreader
- lexmark-aex
- libayatana-common
- lightworks
- lomiri.libusermetrics
- lomiri.libusermetrics.dev
- lomiri.libusermetrics.doc
- lomiri.lomiri
- lomiri.lomiri-app-launch
- lomiri.lomiri-app-launch.dev
- lomiri.lomiri-app-launch.doc
- lomiri.lomiri-calculator-app
- lomiri.lomiri-calendar-app
- lomiri.lomiri-camera-app
- lomiri.lomiri-clock-app
- lomiri.lomiri-content-hub
- lomiri.lomiri-content-hub.dev
- lomiri.lomiri-content-hub.doc
- lomiri.lomiri-content-hub.examples
- lomiri.lomiri-docviewer-app
- lomiri.lomiri-filemanager-app
- lomiri.lomiri-gallery-app
- lomiri.lomiri-indicator-datetime
- lomiri.lomiri-indicator-network
- lomiri.lomiri-indicator-network.dev
- lomiri.lomiri-indicator-network.doc
- lomiri.lomiri-mediaplayer-app
- lomiri.lomiri-music-app
- lomiri.lomiri-push-qml
- lomiri.lomiri-session
- lomiri.lomiri-system-settings
- lomiri.lomiri-system-settings-unwrapped
- lomiri.lomiri-system-settings-unwrapped.dev
- lomiri.lomiri-telephony-service
- lomiri.lomiri-terminal-app
- lomiri.lomiri-ui-extras
- lomiri.lomiri-ui-toolkit
- lomiri.lomiri-ui-toolkit.dev
- lomiri.lomiri-ui-toolkit.doc
- lomiri.lomiri-url-dispatcher
- lomiri.lomiri-url-dispatcher.dev
- lomiri.lomiri-url-dispatcher.lib
- lomiri.qtmir
- lomiri.qtmir.dev
- lomiri.teleports
- lunacy
- m32edit
- mailspring
- marvin
- mfc465cncupswrapper
- mfc465cnlpr
- mfc5890cncupswrapper
- mfc5890cnlpr
- mfc9140cdncupswrapper
- mfc9140cdnlpr
- mfcj470dw-cupswrapper
- mfcj470dwlpr
- mfcj6510dw-cupswrapper
- mfcj6510dwlpr
- mfcj880dwcupswrapper
- mfcj880dwlpr
- mfcl2700dncupswrapper
- mfcl2720dwcupswrapper
- mfcl2720dwlpr
- mfcl2740dwcupswrapper
- mfcl2740dwlpr
- mfcl3770cdwcupswrapper
- mfcl3770cdwlpr
- mfcl5750dw
- mfcl8690cdwcupswrapper
- mfcl8690cdwlpr
- microsoft-edge
- microsoft-identity-broker
- molly-guard
- mongodb-compass
- morgen
- msalsdk-dbusclient
- multiviewer-for-f1
- museeks
- networkaudiod
- nxwitness-client
- ocenaudio
- odoo
- odoo.dist
- onlyoffice-desktopeditors
- onlyoffice-documentserver
- pantum-driver
- parsec-bin
- pcsc-safenet
- pdfstudio2021
- pdfstudio2022
- pdfstudio2023
- pdfstudio2024
- pdfstudioviewer
- pdftowrite
- pdftowrite.dist
- perl538Packages.pacup
- perlPackages.pacup (perl540Packages.pacup)
- picoscope
- pike
- pixeluvo
- plex
- plexRaw
- plexRaw.basedb
- polar-bookshelf
- polar-bookshelf1
- positron-bin
- proton-authenticator
- proton-pass
- protonmail-desktop
- protonvpn-gui
- protonvpn-gui.dist
- python312Packages.proton-vpn-network-manager
- python312Packages.proton-vpn-network-manager.dist
- python312Packages.python-apt
- python312Packages.python-apt.dist
- python313Packages.proton-vpn-network-manager
- python313Packages.proton-vpn-network-manager.dist
- python313Packages.python-apt
- python313Packages.python-apt.dist
- qq
- qqmusic
- reqable
- rescuetime
- roam-research
- rocmPackages.hsa-amd-aqlprofile-bin (rocmPackages_6.hsa-amd-aqlprofile-bin)
- slack
- spacedrive
- sparkle
- speedify
- spotube
- sslmate-agent
- standardnotes
- staruml
- synology-drive-client
- tana
- terra-station
- tests.auto-patchelf-hook.withStructuredAttrs
- tests.auto-patchelf-hook.withoutStructuredAttrs
- tests.hardeningFlags-clang.allExplicitDisabledBindNow
- tests.hardeningFlags-clang.allExplicitDisabledFortify
- tests.hardeningFlags-clang.allExplicitDisabledStackClashProtection
- tests.hardeningFlags-clang.allExplicitDisabledStackProtector
- tests.hardeningFlags-clang.bindNowExplicitDisabled
- tests.hardeningFlags-clang.bindNowExplicitEnabled
- tests.hardeningFlags-clang.fortify1ExplicitDisabledCmdlineEnabled
- tests.hardeningFlags-clang.fortify1ExplicitEnabledCmdlineDisabled
- tests.hardeningFlags-clang.fortify3EnabledEnvEnablesFortify1
- tests.hardeningFlags-clang.fortify3ExplicitDisabled
- tests.hardeningFlags-clang.fortify3ExplicitDisabledDoesntDisableFortify
- tests.hardeningFlags-clang.fortify3StdenvUnsupp
- tests.hardeningFlags-clang.fortify3StdenvUnsuppDoesntUnsuppFortify1
- tests.hardeningFlags-clang.fortifyEnabledEnvDoesntEnableFortify3
- tests.hardeningFlags-clang.fortifyExplicitDisabled
- tests.hardeningFlags-clang.fortifyExplicitDisabledDisablesFortify3
- tests.hardeningFlags-clang.fortifyExplicitEnabled
- tests.hardeningFlags-clang.fortifyStdenvUnsupp
- tests.hardeningFlags-clang.fortifyStdenvUnsuppUnsupportsFortify3
- tests.hardeningFlags-clang.pieExplicitEnabled
- tests.hardeningFlags-clang.pieExplicitEnabledStructuredAttrs
- tests.hardeningFlags-clang.relROExplicitEnabled
- tests.hardeningFlags-clang.sfa1EnabledEnvDoesntEnableSfa3
- tests.hardeningFlags-clang.sfa1StdenvUnsupp
- tests.hardeningFlags-clang.sfa1StdenvUnsuppUnsupportsSfa3
- tests.hardeningFlags-clang.sfa1explicitDisabled
- tests.hardeningFlags-clang.sfa1explicitDisabledDisablesSfa3
- tests.hardeningFlags-clang.sfa1explicitEnabled
- tests.hardeningFlags-clang.sfa1explicitEnabledDoesntProtectDefLen1
- tests.hardeningFlags-clang.sfa3EnabledEnvEnablesSfa1
- tests.hardeningFlags-clang.sfa3StdenvUnsupp
- tests.hardeningFlags-clang.sfa3StdenvUnsuppDoesntUnsuppSfa1
- tests.hardeningFlags-clang.sfa3explicitDisabledDoesntDisableSfa1
- tests.hardeningFlags-clang.sfa3explicitEnabledDoesntProtectCorrectFlex
- tests.hardeningFlags-clang.sfa3explicitEnabledProtectsDefLen1
- tests.hardeningFlags-clang.stackClashProtectionExplicitDisabled
- tests.hardeningFlags-clang.stackClashProtectionStdenvUnsupp
- tests.hardeningFlags-clang.stackProtectorExplicitDisabled
- tests.hardeningFlags-clang.stackProtectorExplicitEnabled
- tests.hardeningFlags-clang.stackProtectorRedisabledEnv
- tests.hardeningFlags-clang.stackProtectorReenabledEnv
- tests.hardeningFlags-clang.stackProtectorReenabledFromAllEnv
- tests.hardeningFlags-clang.stackProtectorStdenvUnsupp
- tests.hardeningFlags-clang.stackProtectorUnsupportedEnabledEnv
- tests.hardeningFlags.allExplicitDisabledBindNow (tests.hardeningFlags-gcc.allExplicitDisabledBindNow)
- tests.hardeningFlags.allExplicitDisabledFortify (tests.hardeningFlags-gcc.allExplicitDisabledFortify)
- tests.hardeningFlags.allExplicitDisabledPie (tests.hardeningFlags-gcc.allExplicitDisabledPie)
- tests.hardeningFlags.allExplicitDisabledStackClashProtection (tests.hardeningFlags-gcc.allExplicitDisabledStackClashProtection)
- tests.hardeningFlags.allExplicitDisabledStackProtector (tests.hardeningFlags-gcc.allExplicitDisabledStackProtector)
- tests.hardeningFlags.bindNowExplicitDisabled (tests.hardeningFlags-gcc.bindNowExplicitDisabled)
- tests.hardeningFlags.bindNowExplicitEnabled (tests.hardeningFlags-gcc.bindNowExplicitEnabled)
- tests.hardeningFlags.fortify1ExplicitDisabledCmdlineEnabled (tests.hardeningFlags-gcc.fortify1ExplicitDisabledCmdlineEnabled)
- tests.hardeningFlags.fortify1ExplicitEnabledCmdlineDisabled (tests.hardeningFlags-gcc.fortify1ExplicitEnabledCmdlineDisabled)
- tests.hardeningFlags.fortify3EnabledEnvEnablesFortify1 (tests.hardeningFlags-gcc.fortify3EnabledEnvEnablesFortify1)
- tests.hardeningFlags.fortify3ExplicitDisabled (tests.hardeningFlags-gcc.fortify3ExplicitDisabled)
- tests.hardeningFlags.fortify3ExplicitDisabledDoesntDisableFortify (tests.hardeningFlags-gcc.fortify3ExplicitDisabledDoesntDisableFortify)
- tests.hardeningFlags.fortify3ExplicitEnabled (tests.hardeningFlags-gcc.fortify3ExplicitEnabled)
- tests.hardeningFlags.fortify3StdenvUnsupp (tests.hardeningFlags-gcc.fortify3StdenvUnsupp)
- tests.hardeningFlags.fortify3StdenvUnsuppDoesntUnsuppFortify1 (tests.hardeningFlags-gcc.fortify3StdenvUnsuppDoesntUnsuppFortify1)
- tests.hardeningFlags.fortifyEnabledEnvDoesntEnableFortify3 (tests.hardeningFlags-gcc.fortifyEnabledEnvDoesntEnableFortify3)
- tests.hardeningFlags.fortifyExplicitDisabled (tests.hardeningFlags-gcc.fortifyExplicitDisabled)
- tests.hardeningFlags.fortifyExplicitDisabledDisablesFortify3 (tests.hardeningFlags-gcc.fortifyExplicitDisabledDisablesFortify3)
- tests.hardeningFlags.fortifyExplicitEnabled (tests.hardeningFlags-gcc.fortifyExplicitEnabled)
- tests.hardeningFlags.fortifyStdenvUnsupp (tests.hardeningFlags-gcc.fortifyStdenvUnsupp)
- tests.hardeningFlags.fortifyStdenvUnsuppUnsupportsFortify3 (tests.hardeningFlags-gcc.fortifyStdenvUnsuppUnsupportsFortify3)
- tests.hardeningFlags.pieExplicitDisabled (tests.hardeningFlags-gcc.pieExplicitDisabled)
- tests.hardeningFlags.pieExplicitEnabled (tests.hardeningFlags-gcc.pieExplicitEnabled)
- tests.hardeningFlags.pieExplicitEnabledStructuredAttrs (tests.hardeningFlags-gcc.pieExplicitEnabledStructuredAttrs)
- tests.hardeningFlags.relROExplicitEnabled (tests.hardeningFlags-gcc.relROExplicitEnabled)
- tests.hardeningFlags.sfa1EnabledEnvDoesntEnableSfa3 (tests.hardeningFlags-gcc.sfa1EnabledEnvDoesntEnableSfa3)
- tests.hardeningFlags.sfa1StdenvUnsupp (tests.hardeningFlags-gcc.sfa1StdenvUnsupp)
- tests.hardeningFlags.sfa1StdenvUnsuppUnsupportsSfa3 (tests.hardeningFlags-gcc.sfa1StdenvUnsuppUnsupportsSfa3)
- tests.hardeningFlags.sfa1explicitDisabled (tests.hardeningFlags-gcc.sfa1explicitDisabled)
- tests.hardeningFlags.sfa1explicitDisabledDisablesSfa3 (tests.hardeningFlags-gcc.sfa1explicitDisabledDisablesSfa3)
- tests.hardeningFlags.sfa1explicitEnabled (tests.hardeningFlags-gcc.sfa1explicitEnabled)
- tests.hardeningFlags.sfa1explicitEnabledDoesntProtectDefLen1 (tests.hardeningFlags-gcc.sfa1explicitEnabledDoesntProtectDefLen1)
- tests.hardeningFlags.sfa3EnabledEnvEnablesSfa1 (tests.hardeningFlags-gcc.sfa3EnabledEnvEnablesSfa1)
- tests.hardeningFlags.sfa3StdenvUnsupp (tests.hardeningFlags-gcc.sfa3StdenvUnsupp)
- tests.hardeningFlags.sfa3StdenvUnsuppDoesntUnsuppSfa1 (tests.hardeningFlags-gcc.sfa3StdenvUnsuppDoesntUnsuppSfa1)
- tests.hardeningFlags.sfa3explicitDisabledDoesntDisableSfa1 (tests.hardeningFlags-gcc.sfa3explicitDisabledDoesntDisableSfa1)
- tests.hardeningFlags.sfa3explicitEnabledDoesntProtectCorrectFlex (tests.hardeningFlags-gcc.sfa3explicitEnabledDoesntProtectCorrectFlex)
- tests.hardeningFlags.sfa3explicitEnabledProtectsDefLen1 (tests.hardeningFlags-gcc.sfa3explicitEnabledProtectsDefLen1)
- tests.hardeningFlags.stackClashProtectionExplicitDisabled (tests.hardeningFlags-gcc.stackClashProtectionExplicitDisabled)
- tests.hardeningFlags.stackClashProtectionExplicitEnabled (tests.hardeningFlags-gcc.stackClashProtectionExplicitEnabled)
- tests.hardeningFlags.stackClashProtectionStdenvUnsupp (tests.hardeningFlags-gcc.stackClashProtectionStdenvUnsupp)
- tests.hardeningFlags.stackProtectorExplicitDisabled (tests.hardeningFlags-gcc.stackProtectorExplicitDisabled)
- tests.hardeningFlags.stackProtectorExplicitEnabled (tests.hardeningFlags-gcc.stackProtectorExplicitEnabled)
- tests.hardeningFlags.stackProtectorRedisabledEnv (tests.hardeningFlags-gcc.stackProtectorRedisabledEnv)
- tests.hardeningFlags.stackProtectorReenabledEnv (tests.hardeningFlags-gcc.stackProtectorReenabledEnv)
- tests.hardeningFlags.stackProtectorReenabledFromAllEnv (tests.hardeningFlags-gcc.stackProtectorReenabledFromAllEnv)
- tests.hardeningFlags.stackProtectorStdenvUnsupp (tests.hardeningFlags-gcc.stackProtectorStdenvUnsupp)
- tests.hardeningFlags.stackProtectorUnsupportedEnabledEnv (tests.hardeningFlags-gcc.stackProtectorUnsupportedEnabledEnv)
- texturepacker
- thedesk
- ticktick
- todesk
- tonelib-gfx
- tonelib-jam
- tonelib-metal
- tonelib-noisereducer
- touchosc
- trillian-im
- twingate
- typora
- ubports-click
- unifi
- unigine-superposition
- unityhub
- unixODBCDrivers.msodbcsql17
- unixODBCDrivers.msodbcsql18
- unixODBCDrivers.redshift
- uw-ttyp0
- viber
- waveterm
- webull-desktop
- wemeet
- wkhtmltopdf
- x32edit
- xmind
- zepp-simulator

---

Error logs: `x86_64-linux`

jigasi
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
substituteStream() in derivation jigasi-1.1-311-g3de47d0: WARNING: &#x27;--replace&#x27; is deprecated, use --replace-{fail,warn,quiet}. (file &#x27;usr/share/jigasi/jigasi.sh&#x27;)
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/grj8623kys23dz3v5bgkf436yg8l9bry-jigasi-1.1-311-g3de47d0
checking for references to /build/ in /nix/store/grj8623kys23dz3v5bgkf436yg8l9bry-jigasi-1.1-311-g3de47d0...
patching script interpreter paths in /nix/store/grj8623kys23dz3v5bgkf436yg8l9bry-jigasi-1.1-311-g3de47d0
/nix/store/grj8623kys23dz3v5bgkf436yg8l9bry-jigasi-1.1-311-g3de47d0/share/jigasi/collect-dump-logs.sh: interpreter directive changed from &quot;#!/bin/bash&quot; to &quot;/nix/store/q7sqwn7i6w2b67adw0bmix29pxg85x3w-bash-5.3p3/bin/bash&quot;
/nix/store/grj8623kys23dz3v5bgkf436yg8l9bry-jigasi-1.1-311-g3de47d0/share/jigasi/graceful_shutdown.sh: interpreter directive changed from &quot;#!/bin/bash&quot; to &quot;/nix/store/q7sqwn7i6w2b67adw0bmix29pxg85x3w-bash-5.3p3/bin/bash&quot;
/nix/store/grj8623kys23dz3v5bgkf436yg8l9bry-jigasi-1.1-311-g3de47d0/share/jigasi/jigasi.sh: interpreter directive changed from &quot;#!/bin/bash&quot; to &quot;/nix/store/q7sqwn7i6w2b67adw0bmix29pxg85x3w-bash-5.3p3/bin/bash&quot;
/nix/store/grj8623kys23dz3v5bgkf436yg8l9bry-jigasi-1.1-311-g3de47d0/etc/init.d/jigasi: interpreter directive changed from &quot;#! /bin/sh&quot; to &quot;/nix/store/q7sqwn7i6w2b67adw0bmix29pxg85x3w-bash-5.3p3/bin/sh&quot;
stripping (with command strip and flags -S -p) in  /nix/store/grj8623kys23dz3v5bgkf436yg8l9bry-jigasi-1.1-311-g3de47d0/bin
ERROR: noBrokenSymlinks: the symlink /nix/store/grj8623kys23dz3v5bgkf436yg8l9bry-jigasi-1.1-311-g3de47d0/share/jigasi/lib/libunix-java.so points to a missing target: /nix/store/grj8623kys23dz3v5bgkf436yg8l9bry-jigasi-1.1-311-g3de47d0/share/jigasi/lib/libunix-0.5.1.so
ERROR: noBrokenSymlinks: found 1 dangling symlinks, 0 reflexive symlinks and 0 unreadable symlinks</pre>

mullvad-vpn
<pre>    libdbus-1.so.3 -&gt; found: /nix/store/wmaqf8a3d2hzljx92sckpa4ivzqh5dcm-dbus-1.14.10-lib/lib
    libgcc_s.so.1 -&gt; found: /nix/store/8zm936ys1dkqv2710j0w09r2mk0kj5n9-gcc-14.3.0-libgcc/lib
setting RPATH to: /nix/store/acjdidq41qig9khxcm7gx1d7brzjs249-systemd-257.8/lib:/nix/store/pgxicv9xgn7y4wlamnlwzh2frlcfi2f5-libglvnd-1.7.0/lib:/nix/store/g7q1nwk40gby2x5k4811r1m66d681pca-libnotify-0.8.6/lib:/nix/store/g1w363lk3x35fr1m12nkraxk1fsp4vrm-libappindicator-gtk3-12.10.1+20.10.20200706.1/lib:/nix/store/yb3bf4iyxzjhs51kgj3w7kw42ci9vx3n-wayland-1.24.0/lib:/nix/store/wmaqf8a3d2hzljx92sckpa4ivzqh5dcm-dbus-1.14.10-lib/lib:/nix/store/8zm936ys1dkqv2710j0w09r2mk0kj5n9-gcc-14.3.0-libgcc/lib
setting interpreter of /nix/store/13aygh7rvglnklw7fvccj5p73q6w1xi5-mullvad-vpn-2025.7/share/mullvad/resources/mullvad-setup
searching for dependencies of /nix/store/13aygh7rvglnklw7fvccj5p73q6w1xi5-mullvad-vpn-2025.7/share/mullvad/resources/mullvad-setup
    libgcc_s.so.1 -&gt; found: /nix/store/8zm936ys1dkqv2710j0w09r2mk0kj5n9-gcc-14.3.0-libgcc/lib
setting RPATH to: /nix/store/acjdidq41qig9khxcm7gx1d7brzjs249-systemd-257.8/lib:/nix/store/pgxicv9xgn7y4wlamnlwzh2frlcfi2f5-libglvnd-1.7.0/lib:/nix/store/g7q1nwk40gby2x5k4811r1m66d681pca-libnotify-0.8.6/lib:/nix/store/g1w363lk3x35fr1m12nkraxk1fsp4vrm-libappindicator-gtk3-12.10.1+20.10.20200706.1/lib:/nix/store/yb3bf4iyxzjhs51kgj3w7kw42ci9vx3n-wayland-1.24.0/lib:/nix/store/8zm936ys1dkqv2710j0w09r2mk0kj5n9-gcc-14.3.0-libgcc/lib
setting interpreter of /nix/store/13aygh7rvglnklw7fvccj5p73q6w1xi5-mullvad-vpn-2025.7/share/mullvad/resources/openvpn
searching for dependencies of /nix/store/13aygh7rvglnklw7fvccj5p73q6w1xi5-mullvad-vpn-2025.7/share/mullvad/resources/openvpn
setting RPATH to: /nix/store/acjdidq41qig9khxcm7gx1d7brzjs249-systemd-257.8/lib:/nix/store/pgxicv9xgn7y4wlamnlwzh2frlcfi2f5-libglvnd-1.7.0/lib:/nix/store/g7q1nwk40gby2x5k4811r1m66d681pca-libnotify-0.8.6/lib:/nix/store/g1w363lk3x35fr1m12nkraxk1fsp4vrm-libappindicator-gtk3-12.10.1+20.10.20200706.1/lib:/nix/store/yb3bf4iyxzjhs51kgj3w7kw42ci9vx3n-wayland-1.24.0/lib
auto-patchelf: 0 dependencies could not be satisfied
rewriting symlink /nix/store/13aygh7rvglnklw7fvccj5p73q6w1xi5-mullvad-vpn-2025.7/bin/mullvad-problem-report to be relative to /nix/store/13aygh7rvglnklw7fvccj5p73q6w1xi5-mullvad-vpn-2025.7
rewriting symlink /nix/store/13aygh7rvglnklw7fvccj5p73q6w1xi5-mullvad-vpn-2025.7/bin/.mullvad-vpn-wrapped to be relative to /nix/store/13aygh7rvglnklw7fvccj5p73q6w1xi5-mullvad-vpn-2025.7
rewriting symlink /nix/store/13aygh7rvglnklw7fvccj5p73q6w1xi5-mullvad-vpn-2025.7/bin/.mullvad-gui-wrapped to be relative to /nix/store/13aygh7rvglnklw7fvccj5p73q6w1xi5-mullvad-vpn-2025.7
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
versionCheckHook: Package `mullvad-vpn` does not have the `meta.mainProgram` attribute. We&#x27;ll assume that the main program has the same name for now, but this behavior is deprecated, because it leads to surprising errors when the assumption does not hold. If the package has a main program, please set `meta.mainProgram` in its definition to make this warning go away. Should the binary that outputs the intended version differ from `meta.mainProgram`, consider setting `versionCheckProgram` instead.
Did not find version 2025.7 in the output of the command /nix/store/13aygh7rvglnklw7fvccj5p73q6w1xi5-mullvad-vpn-2025.7/bin/mullvad-vpn --version
[253:0924/185015.719651:FATAL:setuid_sandbox_host.cc(163)] The SUID sandbox helper binary was found, but is not configured correctly. Rather than run without sandboxing I&#x27;m aborting now. You need to make sure that {{storeDir}}/share/mullvad/chrome-sandbox is owned by root and has mode 4755.</pre>

tests.buildFHSEnv.liblzma
<pre>original ldd output is:
ldd: $warning: you do not have execution permission for `/nix/store/1pli0ajw766zbgqc73hj2cq9i39516md-libxml2.so.2.9.14-fetcher&#x27;
	linux-vdso.so.1 (0x00007ffff7fc4000)
	libicuuc.so.72 =&gt; not found
	libz.so.1 =&gt; not found
	liblzma.so.5 =&gt; not found
	libm.so.6 =&gt; /nix/store/776irwlgfb65a782cxmyk61pck460fs9-glibc-2.40-66/lib/libm.so.6 (0x00007ffff7d2a000)
	libc.so.6 =&gt; /nix/store/776irwlgfb65a782cxmyk61pck460fs9-glibc-2.40-66/lib/libc.so.6 (0x00007ffff7a00000)
	/nix/store/776irwlgfb65a782cxmyk61pck460fs9-glibc-2.40-66/lib64/ld-linux-x86-64.so.2 (0x00007ffff7fc6000)
bwrap: setting up uid map: Permission denied</pre>

tests.hardeningFlags-clang.allExplicitDisabledPie
<pre>/nix/store/y1dlhiab9hp8031358p7wq83js8sxdmx-test-bin/bin/test-bin:
 Position Independent Executable: yes
 Stack protected: no, not found! (ignored)
 Fortify Source functions: no, only unprotected functions found! (ignored)
 Read-only relocations: yes
 Immediate binding: no, not found! (ignored)
 Stack clash protection: unknown, no -fstack-clash-protection instructions found
 Control flow integrity: no, not found! (ignored)
 Branch Protection: no, not found! (ignored)
ERROR: Expected hardening-check to fail, but it passed!</pre>

tests.hardeningFlags-clang.pieExplicitDisabled
<pre>/nix/store/amnw185bwa2ikj3y6xzqgqdyda4xmmdc-test-bin/bin/test-bin:
 Position Independent Executable: yes
 Stack protected: yes
 Fortify Source functions: yes
 Read-only relocations: yes
 Immediate binding: yes
 Stack clash protection: unknown, no -fstack-clash-protection instructions found
 Control flow integrity: no, not found! (ignored)
 Branch Protection: no, not found! (ignored)
ERROR: Expected hardening-check to fail, but it passed!</pre>

---
### `aarch64-linux`

  :fast_forward: 6 packages marked as broken and skipped:

- beekeeper-studio
- bitcomet
- deltatouch
- holochain-launcher
- lomiri.morph-browser
- lomiri.morph-browser.doc

  :x: 13 packages failed to build:

- hqplayer-desktop
- hqplayer-desktop.doc
- jigasi
- mullvad-vpn
- odoo16
- odoo16.dist
- odoo17
- odoo17.dist
- pike
- tests.hardeningFlags-clang.allExplicitDisabledPie
- tests.hardeningFlags-clang.pieExplicitDisabled
- wechat-uos
- xunlei-uos

  :white_check_mark: 226 packages built:

- airtame
- apkg
- apkg.dist
- appgate-sdp
- apt
- apt.dev
- apt.doc
- apt.man
- ayatana-indicator-bluetooth
- ayatana-indicator-datetime
- ayatana-indicator-display
- ayatana-indicator-power
- ayatana-indicator-session
- ayatana-indicator-sound
- bdf2psf
- bilibili
- bisq2
- blackfire
- brave
- cargo-deb
- cloudflare-warp
- cozette
- dcp375cw-cupswrapper
- dcp9020cdw-cupswrapper
- debian-devscripts
- debootstrap
- debos
- distrobuilder
- dpkg
- feishu
- fflinuxprint
- git-buildpackage
- git-buildpackage.dist
- gohufont
- greenfoot
- guymager
- hydra
- hydra.doc
- jibri
- jicofo
- jitsi-meet-prosody
- jitsi-videobridge
- kodelife
- koreader
- libayatana-common
- lomiri.libusermetrics
- lomiri.libusermetrics.dev
- lomiri.libusermetrics.doc
- lomiri.lomiri
- lomiri.lomiri-app-launch
- lomiri.lomiri-app-launch.dev
- lomiri.lomiri-app-launch.doc
- lomiri.lomiri-calculator-app
- lomiri.lomiri-calendar-app
- lomiri.lomiri-camera-app
- lomiri.lomiri-clock-app
- lomiri.lomiri-content-hub
- lomiri.lomiri-content-hub.dev
- lomiri.lomiri-content-hub.doc
- lomiri.lomiri-content-hub.examples
- lomiri.lomiri-docviewer-app
- lomiri.lomiri-filemanager-app
- lomiri.lomiri-gallery-app
- lomiri.lomiri-indicator-datetime
- lomiri.lomiri-indicator-network
- lomiri.lomiri-indicator-network.dev
- lomiri.lomiri-indicator-network.doc
- lomiri.lomiri-mediaplayer-app
- lomiri.lomiri-music-app
- lomiri.lomiri-push-qml
- lomiri.lomiri-session
- lomiri.lomiri-system-settings
- lomiri.lomiri-system-settings-unwrapped
- lomiri.lomiri-system-settings-unwrapped.dev
- lomiri.lomiri-telephony-service
- lomiri.lomiri-terminal-app
- lomiri.lomiri-ui-extras
- lomiri.lomiri-ui-toolkit
- lomiri.lomiri-ui-toolkit.dev
- lomiri.lomiri-ui-toolkit.doc
- lomiri.lomiri-url-dispatcher
- lomiri.lomiri-url-dispatcher.dev
- lomiri.lomiri-url-dispatcher.lib
- lomiri.qtmir
- lomiri.qtmir.dev
- lomiri.teleports
- lunacy
- m32edit
- marvin
- mlxbf-bootimages
- molly-guard
- networkaudiod
- odoo
- odoo.dist
- onlyoffice-documentserver
- parsec-bin
- pdfstudio2021
- pdfstudio2022
- pdfstudio2023
- pdfstudio2024
- pdfstudioviewer
- pdftowrite
- pdftowrite.dist
- perl538Packages.pacup
- perlPackages.pacup (perl540Packages.pacup)
- plex
- plexRaw
- plexRaw.basedb
- polar-bookshelf
- polar-bookshelf1
- positron-bin
- protonvpn-gui
- protonvpn-gui.dist
- python312Packages.proton-vpn-network-manager
- python312Packages.proton-vpn-network-manager.dist
- python312Packages.python-apt
- python312Packages.python-apt.dist
- python313Packages.proton-vpn-network-manager
- python313Packages.proton-vpn-network-manager.dist
- python313Packages.python-apt
- python313Packages.python-apt.dist
- qq
- sparkle
- spotube
- sslmate-agent
- standardnotes
- tana
- tests.hardeningFlags-clang.allExplicitDisabledBindNow
- tests.hardeningFlags-clang.allExplicitDisabledFortify
- tests.hardeningFlags-clang.allExplicitDisabledStackProtector
- tests.hardeningFlags-clang.bindNowExplicitDisabled
- tests.hardeningFlags-clang.bindNowExplicitEnabled
- tests.hardeningFlags-clang.fortify1ExplicitDisabledCmdlineEnabled
- tests.hardeningFlags-clang.fortify1ExplicitEnabledCmdlineDisabled
- tests.hardeningFlags-clang.fortify3EnabledEnvEnablesFortify1
- tests.hardeningFlags-clang.fortify3ExplicitDisabled
- tests.hardeningFlags-clang.fortify3ExplicitDisabledDoesntDisableFortify
- tests.hardeningFlags-clang.fortify3StdenvUnsupp
- tests.hardeningFlags-clang.fortify3StdenvUnsuppDoesntUnsuppFortify1
- tests.hardeningFlags-clang.fortifyEnabledEnvDoesntEnableFortify3
- tests.hardeningFlags-clang.fortifyExplicitDisabled
- tests.hardeningFlags-clang.fortifyExplicitDisabledDisablesFortify3
- tests.hardeningFlags-clang.fortifyExplicitEnabled
- tests.hardeningFlags-clang.fortifyStdenvUnsupp
- tests.hardeningFlags-clang.fortifyStdenvUnsuppUnsupportsFortify3
- tests.hardeningFlags-clang.pieExplicitEnabled
- tests.hardeningFlags-clang.pieExplicitEnabledStructuredAttrs
- tests.hardeningFlags-clang.relROExplicitEnabled
- tests.hardeningFlags-clang.sfa1EnabledEnvDoesntEnableSfa3
- tests.hardeningFlags-clang.sfa1StdenvUnsupp
- tests.hardeningFlags-clang.sfa1StdenvUnsuppUnsupportsSfa3
- tests.hardeningFlags-clang.sfa1explicitDisabled
- tests.hardeningFlags-clang.sfa1explicitDisabledDisablesSfa3
- tests.hardeningFlags-clang.sfa1explicitEnabled
- tests.hardeningFlags-clang.sfa1explicitEnabledDoesntProtectDefLen1
- tests.hardeningFlags-clang.sfa3EnabledEnvEnablesSfa1
- tests.hardeningFlags-clang.sfa3StdenvUnsupp
- tests.hardeningFlags-clang.sfa3StdenvUnsuppDoesntUnsuppSfa1
- tests.hardeningFlags-clang.sfa3explicitDisabledDoesntDisableSfa1
- tests.hardeningFlags-clang.sfa3explicitEnabledDoesntProtectCorrectFlex
- tests.hardeningFlags-clang.sfa3explicitEnabledProtectsDefLen1
- tests.hardeningFlags-clang.stackProtectorExplicitDisabled
- tests.hardeningFlags-clang.stackProtectorExplicitEnabled
- tests.hardeningFlags-clang.stackProtectorRedisabledEnv
- tests.hardeningFlags-clang.stackProtectorReenabledEnv
- tests.hardeningFlags-clang.stackProtectorReenabledFromAllEnv
- tests.hardeningFlags-clang.stackProtectorStdenvUnsupp
- tests.hardeningFlags-clang.stackProtectorUnsupportedEnabledEnv
- tests.hardeningFlags.allExplicitDisabledBindNow (tests.hardeningFlags-gcc.allExplicitDisabledBindNow)
- tests.hardeningFlags.allExplicitDisabledFortify (tests.hardeningFlags-gcc.allExplicitDisabledFortify)
- tests.hardeningFlags.allExplicitDisabledPie (tests.hardeningFlags-gcc.allExplicitDisabledPie)
- tests.hardeningFlags.allExplicitDisabledStackProtector (tests.hardeningFlags-gcc.allExplicitDisabledStackProtector)
- tests.hardeningFlags.bindNowExplicitDisabled (tests.hardeningFlags-gcc.bindNowExplicitDisabled)
- tests.hardeningFlags.bindNowExplicitEnabled (tests.hardeningFlags-gcc.bindNowExplicitEnabled)
- tests.hardeningFlags.fortify1ExplicitDisabledCmdlineEnabled (tests.hardeningFlags-gcc.fortify1ExplicitDisabledCmdlineEnabled)
- tests.hardeningFlags.fortify1ExplicitEnabledCmdlineDisabled (tests.hardeningFlags-gcc.fortify1ExplicitEnabledCmdlineDisabled)
- tests.hardeningFlags.fortify3EnabledEnvEnablesFortify1 (tests.hardeningFlags-gcc.fortify3EnabledEnvEnablesFortify1)
- tests.hardeningFlags.fortify3ExplicitDisabled (tests.hardeningFlags-gcc.fortify3ExplicitDisabled)
- tests.hardeningFlags.fortify3ExplicitDisabledDoesntDisableFortify (tests.hardeningFlags-gcc.fortify3ExplicitDisabledDoesntDisableFortify)
- tests.hardeningFlags.fortify3ExplicitEnabled (tests.hardeningFlags-gcc.fortify3ExplicitEnabled)
- tests.hardeningFlags.fortify3StdenvUnsupp (tests.hardeningFlags-gcc.fortify3StdenvUnsupp)
- tests.hardeningFlags.fortify3StdenvUnsuppDoesntUnsuppFortify1 (tests.hardeningFlags-gcc.fortify3StdenvUnsuppDoesntUnsuppFortify1)
- tests.hardeningFlags.fortifyEnabledEnvDoesntEnableFortify3 (tests.hardeningFlags-gcc.fortifyEnabledEnvDoesntEnableFortify3)
- tests.hardeningFlags.fortifyExplicitDisabled (tests.hardeningFlags-gcc.fortifyExplicitDisabled)
- tests.hardeningFlags.fortifyExplicitDisabledDisablesFortify3 (tests.hardeningFlags-gcc.fortifyExplicitDisabledDisablesFortify3)
- tests.hardeningFlags.fortifyExplicitEnabled (tests.hardeningFlags-gcc.fortifyExplicitEnabled)
- tests.hardeningFlags.fortifyStdenvUnsupp (tests.hardeningFlags-gcc.fortifyStdenvUnsupp)
- tests.hardeningFlags.fortifyStdenvUnsuppUnsupportsFortify3 (tests.hardeningFlags-gcc.fortifyStdenvUnsuppUnsupportsFortify3)
- tests.hardeningFlags.pieExplicitDisabled (tests.hardeningFlags-gcc.pieExplicitDisabled)
- tests.hardeningFlags.pieExplicitEnabled (tests.hardeningFlags-gcc.pieExplicitEnabled)
- tests.hardeningFlags.pieExplicitEnabledStructuredAttrs (tests.hardeningFlags-gcc.pieExplicitEnabledStructuredAttrs)
- tests.hardeningFlags.relROExplicitEnabled (tests.hardeningFlags-gcc.relROExplicitEnabled)
- tests.hardeningFlags.sfa1EnabledEnvDoesntEnableSfa3 (tests.hardeningFlags-gcc.sfa1EnabledEnvDoesntEnableSfa3)
- tests.hardeningFlags.sfa1StdenvUnsupp (tests.hardeningFlags-gcc.sfa1StdenvUnsupp)
- tests.hardeningFlags.sfa1StdenvUnsuppUnsupportsSfa3 (tests.hardeningFlags-gcc.sfa1StdenvUnsuppUnsupportsSfa3)
- tests.hardeningFlags.sfa1explicitDisabled (tests.hardeningFlags-gcc.sfa1explicitDisabled)
- tests.hardeningFlags.sfa1explicitDisabledDisablesSfa3 (tests.hardeningFlags-gcc.sfa1explicitDisabledDisablesSfa3)
- tests.hardeningFlags.sfa1explicitEnabled (tests.hardeningFlags-gcc.sfa1explicitEnabled)
- tests.hardeningFlags.sfa1explicitEnabledDoesntProtectDefLen1 (tests.hardeningFlags-gcc.sfa1explicitEnabledDoesntProtectDefLen1)
- tests.hardeningFlags.sfa3EnabledEnvEnablesSfa1 (tests.hardeningFlags-gcc.sfa3EnabledEnvEnablesSfa1)
- tests.hardeningFlags.sfa3StdenvUnsupp (tests.hardeningFlags-gcc.sfa3StdenvUnsupp)
- tests.hardeningFlags.sfa3StdenvUnsuppDoesntUnsuppSfa1 (tests.hardeningFlags-gcc.sfa3StdenvUnsuppDoesntUnsuppSfa1)
- tests.hardeningFlags.sfa3explicitDisabledDoesntDisableSfa1 (tests.hardeningFlags-gcc.sfa3explicitDisabledDoesntDisableSfa1)
- tests.hardeningFlags.sfa3explicitEnabledDoesntProtectCorrectFlex (tests.hardeningFlags-gcc.sfa3explicitEnabledDoesntProtectCorrectFlex)
- tests.hardeningFlags.sfa3explicitEnabledProtectsDefLen1 (tests.hardeningFlags-gcc.sfa3explicitEnabledProtectsDefLen1)
- tests.hardeningFlags.stackProtectorExplicitDisabled (tests.hardeningFlags-gcc.stackProtectorExplicitDisabled)
- tests.hardeningFlags.stackProtectorExplicitEnabled (tests.hardeningFlags-gcc.stackProtectorExplicitEnabled)
- tests.hardeningFlags.stackProtectorRedisabledEnv (tests.hardeningFlags-gcc.stackProtectorRedisabledEnv)
- tests.hardeningFlags.stackProtectorReenabledEnv (tests.hardeningFlags-gcc.stackProtectorReenabledEnv)
- tests.hardeningFlags.stackProtectorReenabledFromAllEnv (tests.hardeningFlags-gcc.stackProtectorReenabledFromAllEnv)
- tests.hardeningFlags.stackProtectorStdenvUnsupp (tests.hardeningFlags-gcc.stackProtectorStdenvUnsupp)
- tests.hardeningFlags.stackProtectorUnsupportedEnabledEnv (tests.hardeningFlags-gcc.stackProtectorUnsupportedEnabledEnv)
- ticktick
- touchosc
- ubports-click
- unifi
- unixODBCDrivers.msodbcsql17
- unixODBCDrivers.msodbcsql18
- unixODBCDrivers.redshift
- uw-ttyp0
- waveterm
- wemeet
- wkhtmltopdf
- x32edit
- xmind
- zepp-simulator

---

Error logs: `aarch64-linux`

jigasi
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
substituteStream() in derivation jigasi-1.1-311-g3de47d0: WARNING: &#x27;--replace&#x27; is deprecated, use --replace-{fail,warn,quiet}. (file &#x27;usr/share/jigasi/jigasi.sh&#x27;)
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/9kh1r038jw1yk22dlc6ml2zxfd4njgqn-jigasi-1.1-311-g3de47d0
checking for references to /build/ in /nix/store/9kh1r038jw1yk22dlc6ml2zxfd4njgqn-jigasi-1.1-311-g3de47d0...
patching script interpreter paths in /nix/store/9kh1r038jw1yk22dlc6ml2zxfd4njgqn-jigasi-1.1-311-g3de47d0
/nix/store/9kh1r038jw1yk22dlc6ml2zxfd4njgqn-jigasi-1.1-311-g3de47d0/share/jigasi/collect-dump-logs.sh: interpreter directive changed from &quot;#!/bin/bash&quot; to &quot;/nix/store/hxmi7d6vbdgbzklm4icfk2y83ncw8la9-bash-5.3p3/bin/bash&quot;
/nix/store/9kh1r038jw1yk22dlc6ml2zxfd4njgqn-jigasi-1.1-311-g3de47d0/share/jigasi/graceful_shutdown.sh: interpreter directive changed from &quot;#!/bin/bash&quot; to &quot;/nix/store/hxmi7d6vbdgbzklm4icfk2y83ncw8la9-bash-5.3p3/bin/bash&quot;
/nix/store/9kh1r038jw1yk22dlc6ml2zxfd4njgqn-jigasi-1.1-311-g3de47d0/share/jigasi/jigasi.sh: interpreter directive changed from &quot;#!/bin/bash&quot; to &quot;/nix/store/hxmi7d6vbdgbzklm4icfk2y83ncw8la9-bash-5.3p3/bin/bash&quot;
/nix/store/9kh1r038jw1yk22dlc6ml2zxfd4njgqn-jigasi-1.1-311-g3de47d0/etc/init.d/jigasi: interpreter directive changed from &quot;#! /bin/sh&quot; to &quot;/nix/store/hxmi7d6vbdgbzklm4icfk2y83ncw8la9-bash-5.3p3/bin/sh&quot;
stripping (with command strip and flags -S -p) in  /nix/store/9kh1r038jw1yk22dlc6ml2zxfd4njgqn-jigasi-1.1-311-g3de47d0/bin
ERROR: noBrokenSymlinks: the symlink /nix/store/9kh1r038jw1yk22dlc6ml2zxfd4njgqn-jigasi-1.1-311-g3de47d0/share/jigasi/lib/libunix-java.so points to a missing target: /nix/store/9kh1r038jw1yk22dlc6ml2zxfd4njgqn-jigasi-1.1-311-g3de47d0/share/jigasi/lib/libunix-0.5.1.so
ERROR: noBrokenSymlinks: found 1 dangling symlinks, 0 reflexive symlinks and 0 unreadable symlinks</pre>

mullvad-vpn
<pre>    libgcc_s.so.1 -&gt; found: /nix/store/3161xhazkr55b1vi5h0a43zk377kf4sq-gcc-14.3.0-libgcc/lib
setting RPATH to: /nix/store/psk3q50fzri1v50qigq5ffbmkcw67d1h-systemd-257.8/lib:/nix/store/wk994cq6kf682saqynadrkdbi8qa8vx1-libglvnd-1.7.0/lib:/nix/store/9mpqsbc039f1a320hc98hli3zbab5bnp-libnotify-0.8.6/lib:/nix/store/psk4sl6zfqbj18cpc86mz7r0sg925vig-libappindicator-gtk3-12.10.1+20.10.20200706.1/lib:/nix/store/vk20swk54pm6ra2w35ra9n8xjhhxh9r8-wayland-1.24.0/lib:/nix/store/g1dnz3bs3cvvihsmkjx9dnbw7gai0gz4-dbus-1.14.10-lib/lib:/nix/store/3161xhazkr55b1vi5h0a43zk377kf4sq-gcc-14.3.0-libgcc/lib
setting interpreter of /nix/store/n5i82w0cchnn4dcryrx0g5gir1y5y01f-mullvad-vpn-2025.7/share/mullvad/resources/mullvad-setup
searching for dependencies of /nix/store/n5i82w0cchnn4dcryrx0g5gir1y5y01f-mullvad-vpn-2025.7/share/mullvad/resources/mullvad-setup
    libgcc_s.so.1 -&gt; found: /nix/store/3161xhazkr55b1vi5h0a43zk377kf4sq-gcc-14.3.0-libgcc/lib
setting RPATH to: /nix/store/psk3q50fzri1v50qigq5ffbmkcw67d1h-systemd-257.8/lib:/nix/store/wk994cq6kf682saqynadrkdbi8qa8vx1-libglvnd-1.7.0/lib:/nix/store/9mpqsbc039f1a320hc98hli3zbab5bnp-libnotify-0.8.6/lib:/nix/store/psk4sl6zfqbj18cpc86mz7r0sg925vig-libappindicator-gtk3-12.10.1+20.10.20200706.1/lib:/nix/store/vk20swk54pm6ra2w35ra9n8xjhhxh9r8-wayland-1.24.0/lib:/nix/store/3161xhazkr55b1vi5h0a43zk377kf4sq-gcc-14.3.0-libgcc/lib
setting interpreter of /nix/store/n5i82w0cchnn4dcryrx0g5gir1y5y01f-mullvad-vpn-2025.7/share/mullvad/resources/openvpn
searching for dependencies of /nix/store/n5i82w0cchnn4dcryrx0g5gir1y5y01f-mullvad-vpn-2025.7/share/mullvad/resources/openvpn
setting RPATH to: /nix/store/psk3q50fzri1v50qigq5ffbmkcw67d1h-systemd-257.8/lib:/nix/store/wk994cq6kf682saqynadrkdbi8qa8vx1-libglvnd-1.7.0/lib:/nix/store/9mpqsbc039f1a320hc98hli3zbab5bnp-libnotify-0.8.6/lib:/nix/store/psk4sl6zfqbj18cpc86mz7r0sg925vig-libappindicator-gtk3-12.10.1+20.10.20200706.1/lib:/nix/store/vk20swk54pm6ra2w35ra9n8xjhhxh9r8-wayland-1.24.0/lib
auto-patchelf: 0 dependencies could not be satisfied
rewriting symlink /nix/store/n5i82w0cchnn4dcryrx0g5gir1y5y01f-mullvad-vpn-2025.7/bin/mullvad-problem-report to be relative to /nix/store/n5i82w0cchnn4dcryrx0g5gir1y5y01f-mullvad-vpn-2025.7
rewriting symlink /nix/store/n5i82w0cchnn4dcryrx0g5gir1y5y01f-mullvad-vpn-2025.7/bin/.mullvad-vpn-wrapped to be relative to /nix/store/n5i82w0cchnn4dcryrx0g5gir1y5y01f-mullvad-vpn-2025.7
rewriting symlink /nix/store/n5i82w0cchnn4dcryrx0g5gir1y5y01f-mullvad-vpn-2025.7/bin/.mullvad-gui-wrapped to be relative to /nix/store/n5i82w0cchnn4dcryrx0g5gir1y5y01f-mullvad-vpn-2025.7
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
versionCheckHook: Package `mullvad-vpn` does not have the `meta.mainProgram` attribute. We&#x27;ll assume that the main program has the same name for now, but this behavior is deprecated, because it leads to surprising errors when the assumption does not hold. If the package has a main program, please set `meta.mainProgram` in its definition to make this warning go away. Should the binary that outputs the intended version differ from `meta.mainProgram`, consider setting `versionCheckProgram` instead.
Did not find version 2025.7 in the output of the command /nix/store/n5i82w0cchnn4dcryrx0g5gir1y5y01f-mullvad-vpn-2025.7/bin/mullvad-vpn --version
[253:0924/183057.125046:FATAL:setuid_sandbox_host.cc(163)] The SUID sandbox helper binary was found, but is not configured correctly. Rather than run without sandboxing I&#x27;m aborting now. You need to make sure that {{storeDir}}/share/mullvad/chrome-sandbox is owned by root and has mode 4755.
[261:0924/183057.256522:ERROR:content_main_runner_impl.cc(473)] Failed to initialize cpuinfo</pre>

pike
<pre>./precompile.sh: line 135: /build/source/src/tpike: not found
precompile: /build/source/src/test-pike /build/source/bin/make_interpret_functions.pike /build/source/src/interpret_functions.h (method=QQQ)
./precompile.sh: line 135: /build/source/src/test-pike: not found
precompile: /build/source/src/pike -DNOT_INSTALLED -DPRECOMPILED_SEARCH_MORE -m/build/source/src/master.pike  /build/source/bin/make_interpret_functions.pike /build/source/src/interpret_functions.h (method=QQQQQ)
./precompile.sh: line 135: /build/source/src/pike: not found
precompile: /build/source/src/pike -DNOT_INSTALLED -DPRECOMPILED_SEARCH_MORE -m/build/source/src/master.pike  /build/source/bin/make_interpret_functions.pike /build/source/src/interpret_functions.h (method=QQQQQQ)
./precompile.sh: line 135: /build/source/src/pike: not found
precompile: /nix/store/alqyj8g5q760fc5iwhmyfsvncl482y1b-pike-bootstrap-8.0.1956/bin/pike /build/source/bin/make_interpret_functions.pike /build/source/src/interpret_functions.h (method=QQQQQQ)
precompile: /build/source/src/pike -DNOT_INSTALLED -DPRECOMPILED_SEARCH_MORE -m/build/source/src/master.pike  /build/source/bin/make_interpret_functions.pike /build/source/src/interpret_functions.h (method=Q)
./precompile.sh: line 135: /build/source/src/pike: not found
precompile: /build/source/src/tpike -DNOT_INSTALLED -DPRECOMPILED_SEARCH_MORE -m/build/source/src/master.pike  /build/source/bin/make_interpret_functions.pike /build/source/src/interpret_functions.h (method=QQ)
./precompile.sh: line 135: /build/source/src/tpike: not found
precompile: /build/source/src/test-pike /build/source/bin/make_interpret_functions.pike /build/source/src/interpret_functions.h (method=QQQ)
./precompile.sh: line 135: /build/source/src/test-pike: not found
precompile: /build/source/src/pike -DNOT_INSTALLED -DPRECOMPILED_SEARCH_MORE -m/build/source/src/master.pike  /build/source/bin/make_interpret_functions.pike /build/source/src/interpret_functions.h (method=QQQQQ)
./precompile.sh: line 135: /build/source/src/pike: not found
Failed to find a Pike executable that could run /build/source/bin/make_interpret_functions.pike.
make[1]: *** [Makefile:1273: /build/source/src/interpret_functions_fixed.h] Error 1
make[1]: Leaving directory &#x27;/build/source/src&#x27;
make: *** [Makefile:1202: module_objects] Error 2</pre>

tests.hardeningFlags-clang.allExplicitDisabledPie
<pre>/nix/store/7bzwlhvsmylgmgpjb0xa9xks6g776m55-test-bin/bin/test-bin:
 Position Independent Executable: yes
 Stack protected: no, not found! (ignored)
 Fortify Source functions: no, only unprotected functions found! (ignored)
 Read-only relocations: yes
 Immediate binding: no, not found! (ignored)
 Stack clash protection: unknown, no -fstack-clash-protection instructions found
 Control flow integrity: no, not found! (ignored)
 Branch Protection: no, not found! (ignored)
ERROR: Expected hardening-check to fail, but it passed!</pre>

tests.hardeningFlags-clang.pieExplicitDisabled
<pre>/nix/store/kaj0qixmi9zb85km2215dagd7sh9yvq4-test-bin/bin/test-bin:
 Position Independent Executable: yes
 Stack protected: yes
 Fortify Source functions: yes
 Read-only relocations: yes
 Immediate binding: yes
 Stack clash protection: unknown, no -fstack-clash-protection instructions found
 Control flow integrity: no, not found! (ignored)
 Branch Protection: no, not found! (ignored)
ERROR: Expected hardening-check to fail, but it passed!</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 14 packages failed to build:

- apkg
- apkg.dist
- bdf2psf
- cargo-deb
- cozette
- debian-devscripts
- dpkg
- git-buildpackage
- git-buildpackage.dist
- gohufont
- perl538Packages.pacup
- perlPackages.pacup (perl540Packages.pacup)
- sslmate-agent
- uw-ttyp0

  :white_check_mark: 1 package built:

- kochi-substitute

---

Error logs: `x86_64-darwin`

dpkg
<pre>
ERROR: 78 tests were run,
3 failed unexpectedly.
1 test was skipped.
## -------------------------- ##
## testsuite.log was created. ##
## -------------------------- ##

Please send &#x27;src/at/testsuite.log&#x27; and all information you think might help:

   To: &lt;debian-dpkg@lists.debian.org&gt;
   Subject: [dpkg 1.22.21] testsuite: 45 51 57 failed

You may investigate any problem if you feel able to do so, in which
case the test suite provides a good starting point.  Its output may
be found below &#x27;src/at/testsuite.dir&#x27;.

make[1]: *** [Makefile:1458: autotest-installcheck] Error 1
make[1]: Leaving directory &#x27;/nix/build/nix-14688-2909043042/dpkg/src&#x27;
make: *** [Makefile:769: installcheck-recursive] Error 1</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 14 packages failed to build:

- apkg
- apkg.dist
- bdf2psf
- cargo-deb
- cozette
- debian-devscripts
- dpkg
- git-buildpackage
- git-buildpackage.dist
- gohufont
- perl538Packages.pacup
- perlPackages.pacup (perl540Packages.pacup)
- sslmate-agent
- uw-ttyp0

  :white_check_mark: 1 package built:

- kochi-substitute

---

Error logs: `aarch64-darwin`

dpkg
<pre>
ERROR: 78 tests were run,
3 failed unexpectedly.
1 test was skipped.
## -------------------------- ##
## testsuite.log was created. ##
## -------------------------- ##

Please send &#x27;src/at/testsuite.log&#x27; and all information you think might help:

   To: &lt;debian-dpkg@lists.debian.org&gt;
   Subject: [dpkg 1.22.21] testsuite: 45 51 57 failed

You may investigate any problem if you feel able to do so, in which
case the test suite provides a good starting point.  Its output may
be found below &#x27;src/at/testsuite.dir&#x27;.

make[1]: *** [Makefile:1458: autotest-installcheck] Error 1
make[1]: Leaving directory &#x27;/nix/build/nix-8617-2631056047/dpkg/src&#x27;
make: *** [Makefile:769: installcheck-recursive] Error 1</pre>
