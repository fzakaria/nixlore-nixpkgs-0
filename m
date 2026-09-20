From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpm: fix version, modernize
Date: Sun, 20 Sep 2026 11:49:40 +0000
Message-ID: <555577.c5749609225@nixpkgs.nixlore.dev>
In-Reply-To: <555577@nixpkgs.nixlore.dev>
References: <555577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555577#issuecomment-5749609225
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 555577`
Commit: `4393fc9f34d1ef5fd57658808d57d54577be94db`

---
### `x86_64-linux`

  ⏩ 4 packages present in ofBorg's evaluation, but not found in the checkout:

- emacs30
- emacs30-gtk3
- emacs30-nox
- emacs30-pgtk

  ⏩ 1 package blacklisted:

- tests.nixos-functions.nixos-test

  ❌ 21 packages failed to build:

- alot
- astroid
- haskellPackages.notmuch
- lbdb
- lieer
- meli
- muchsync
- mujmap
- neomutt
- notmuch
- notmuch-addrlookup
- notmuch-mailmover
- notifymuch
- python313Packages.notmuch2
- afew
- python313Packages.notmuch
- python314Packages.notmuch
- python314Packages.notmuch2
- aerc
- vpp
- vimPlugins.notmuch-vim

  ✅ 202 packages built:

- agdaPackages.agda-prelude
- agdaPackages.agda2hs-base
- agdaPackages.agdarsec
- agdaPackages.cubical
- agdaPackages.cubical-mini
- agdaPackages.functional-linear-algebra
- agdaPackages.generics
- agdaPackages.standard-library
- apt
- auctex
- ayatana-indicator-bluetooth
- ayatana-indicator-datetime
- ayatana-indicator-display
- ayatana-indicator-power
- ayatana-indicator-session
- ayatana-indicator-sound
- cflow
- cp2k
- cscope
- dasht
- debian-devscripts
- dnsdist
- easycrypt
- elinks
- emacs (emacs31)
- emacs-gtk (emacs31-gtk3)
- emacs-lsp-booster
- emacs-nox (emacs31-nox)
- emacs-pgtk (emacs31-pgtk)
- emacspeak
- fbc
- fbterm
- fff
- frama-c
- frama-c-gui
- fte
- fzf-preview
- git-buildpackage
- gpm
- gpm-ncurses
- haskellPackages.Agda
- haskellPackages.agda2hs
- haskellPackages.trexio-hs
- idutils
- jed
- jupp
- knot-dns
- knot-resolver-manager_6
- knot-resolver_5
- knot-resolver_6
- libayatana-common
- links2
- lnav
- lomiri-qt6.lomiri-app-launch
- lomiri-qt6.lomiri-content-hub
- lomiri-qt6.lomiri-url-dispatcher
- lomiri-qt6.morph-browser
- lomiri.libusermetrics
- lomiri.lomiri
- lomiri.lomiri-app-launch
- lomiri.lomiri-calendar-app
- lomiri.lomiri-camera-app
- lomiri.lomiri-clock-app
- lomiri.lomiri-content-hub
- lomiri.lomiri-docviewer-app
- lomiri.lomiri-filemanager-app
- lomiri.lomiri-gallery-app
- lomiri.lomiri-indicator-datetime
- lomiri.lomiri-indicator-network
- lomiri.lomiri-mediaplayer-app
- lomiri.lomiri-music-app
- lomiri.lomiri-push-qml
- lomiri.lomiri-session
- lomiri.lomiri-system-settings
- lomiri.lomiri-system-settings-unwrapped
- lomiri.lomiri-telephony-service
- lomiri.lomiri-url-dispatcher
- lomiri.qtmir
- lomiri.teleports
- agda (agdaPackages.agda)
- mc
- mozart2
- mu
- macaulay2
- ocamlPackages.frama-c (ocamlPackages_latest.frama-c)
- ocamlPackages.frama-c-lannotate (ocamlPackages_latest.frama-c-lannotate)
- ocamlPackages.frama-c-luncov (ocamlPackages_latest.frama-c-luncov)
- ocamlPackages.lambdapi (ocamlPackages_latest.lambdapi)
- agdaPackages._1lab
- ovn
- prometheus-knot-exporter
- pycflow2dot
- python313Packages.libknot
- python314Packages.libknot
- python313Packages.python-apt
- python314Packages.python-apt
- rtags
- agdaPackages.agda-categories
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
- tests.hardeningFlags-clang.pieAlwaysEnabled
- tests.hardeningFlags-clang.relROExplicitEnabled
- tests.hardeningFlags-clang.sfa1EnabledEnvDoesntEnableSfa3
- tests.hardeningFlags-clang.sfa1StdenvUnsupp
- tests.hardeningFlags-clang.sfa1StdenvUnsuppUnsupportsSfa3
- tests.hardeningFlags-clang.sfa1explicitDisabled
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
- ranger
- tests.hardeningFlags-clang.stackProtectorUnsupportedEnabledEnv
- tests.hardeningFlags.allExplicitDisabledFortify (tests.hardeningFlags-gcc.allExplicitDisabledFortify)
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
- tests.hardeningFlags-clang.sfa1explicitDisabledDisablesSfa3
- tests.hardeningFlags.pieAlwaysEnabled (tests.hardeningFlags-gcc.pieAlwaysEnabled)
- tests.hardeningFlags.relROExplicitEnabled (tests.hardeningFlags-gcc.relROExplicitEnabled)
- tests.hardeningFlags.fortifyStdenvUnsuppUnsupportsFortify3 (tests.hardeningFlags-gcc.fortifyStdenvUnsuppUnsupportsFortify3)
- tests.hardeningFlags.sfa1EnabledEnvDoesntEnableSfa3 (tests.hardeningFlags-gcc.sfa1EnabledEnvDoesntEnableSfa3)
- tests.hardeningFlags.sfa1StdenvUnsupp (tests.hardeningFlags-gcc.sfa1StdenvUnsupp)
- tests.hardeningFlags.sfa1StdenvUnsuppUnsupportsSfa3 (tests.hardeningFlags-gcc.sfa1StdenvUnsuppUnsupportsSfa3)
- tests.hardeningFlags.sfa1explicitDisabled (tests.hardeningFlags-gcc.sfa1explicitDisabled)
- tests.hardeningFlags.sfa1explicitDisabledDisablesSfa3 (tests.hardeningFlags-gcc.sfa1explicitDisabledDisablesSfa3)
- tests.hardeningFlags.sfa1explicitEnabled (tests.hardeningFlags-gcc.sfa1explicitEnabled)
- tests.hardeningFlags.sfa1explicitEnabledDoesntProtectDefLen1 (tests.hardeningFlags-gcc.sfa1explicitEnabledDoesntProtectDefLen1)
- tests.hardeningFlags.sfa3EnabledEnvEnablesSfa1 (tests.hardeningFlags-gcc.sfa3EnabledEnvEnablesSfa1)
- tests.hardeningFlags.allExplicitDisabledBindNow (tests.hardeningFlags-gcc.allExplicitDisabledBindNow)
- tests.hardeningFlags.sfa3explicitDisabledDoesntDisableSfa1 (tests.hardeningFlags-gcc.sfa3explicitDisabledDoesntDisableSfa1)
- tests.hardeningFlags.sfa3explicitEnabledDoesntProtectCorrectFlex (tests.hardeningFlags-gcc.sfa3explicitEnabledDoesntProtectCorrectFlex)
- tests.hardeningFlags.sfa3StdenvUnsupp (tests.hardeningFlags-gcc.sfa3StdenvUnsupp)
- tests.hardeningFlags.sfa3explicitEnabledProtectsDefLen1 (tests.hardeningFlags-gcc.sfa3explicitEnabledProtectsDefLen1)
- tests.hardeningFlags.sfa3StdenvUnsuppDoesntUnsuppSfa1 (tests.hardeningFlags-gcc.sfa3StdenvUnsuppDoesntUnsuppSfa1)
- tests.hardeningFlags.stackClashProtectionExplicitDisabled (tests.hardeningFlags-gcc.stackClashProtectionExplicitDisabled)
- tests.hardeningFlags.stackClashProtectionExplicitEnabled (tests.hardeningFlags-gcc.stackClashProtectionExplicitEnabled)
- tests.hardeningFlags.stackProtectorExplicitDisabled (tests.hardeningFlags-gcc.stackProtectorExplicitDisabled)
- tests.hardeningFlags.stackProtectorExplicitEnabled (tests.hardeningFlags-gcc.stackProtectorExplicitEnabled)
- tests.hardeningFlags.stackProtectorRedisabledEnv (tests.hardeningFlags-gcc.stackProtectorRedisabledEnv)
- tests.hardeningFlags.stackProtectorReenabledEnv (tests.hardeningFlags-gcc.stackProtectorReenabledEnv)
- tests.hardeningFlags.stackProtectorReenabledFromAllEnv (tests.hardeningFlags-gcc.stackProtectorReenabledFromAllEnv)
- tests.hardeningFlags.stackClashProtectionStdenvUnsupp (tests.hardeningFlags-gcc.stackClashProtectionStdenvUnsupp)
- tests.hardeningFlags.stackProtectorStdenvUnsupp (tests.hardeningFlags-gcc.stackProtectorStdenvUnsupp)
- tests.hardeningFlags.stackProtectorUnsupportedEnabledEnv (tests.hardeningFlags-gcc.stackProtectorUnsupportedEnabledEnv)
- tmpmail
- trexio
- python313Packages.pycflow2dot
- python314Packages.pycflow2dot
- w3m (w3m-full)
- w3m-nographics
- w3m-nox
- timeloop
- why3find
- xdp-tools
- wikiman
- qodem
- supercollider_scel
- why3
- ubports-click

---

notmuch
<pre> PASS   init, configured location
 PASS   configured tag prefix
 PASS   default version is 1
 PASS   illegal version
 PASS   init version=0
 PASS   initial commit version=0
 PASS   second commit repo=0
 PASS   checkout repo=0
 PASS   init version=1
 PASS   initial commit version=1
 PASS   second commit repo=1
 PASS   checkout repo=1

Notmuch test suite complete.
1902/1914 tests passed.
11 broken tests failed as expected.
1 test failed.
All tests in 2 files skipped.
ERROR: some tests failed; first failed returned error code 1
make: *** [test/Makefile.local:75: test] Error 1</pre>

vpp
<pre>[ 90%] Linking C shared library ../../../lib/vpp_plugins/tracenode_plugin.so
[ 90%] Building C object CMakeFiles/plugins/sfdp_services/CMakeFiles/sfdp_services_plugin.dir/acl/acl_sample.c.o
[ 90%] Building C object CMakeFiles/plugins/sfdp_services/CMakeFiles/sfdp_services_plugin.dir/acl/cli.c.o
[ 90%] Built target tracenode_plugin
[ 90%] Building C object CMakeFiles/plugins/sfdp_services/CMakeFiles/sfdp_services_plugin.dir/acl/node.c.o
[ 90%] Building C object CMakeFiles/plugins/sfdp_services/CMakeFiles/sfdp_services_plugin.dir/dot1q/dot1q.c.o
[ 90%] Building C object CMakeFiles/plugins/sfdp_services/CMakeFiles/sfdp_services_plugin.dir/geneve/gateway.c.o
[ 90%] Building C object CMakeFiles/plugins/sfdp_services/CMakeFiles/sfdp_services_plugin.dir/geneve/cli.c.o
[ 90%] Building C object CMakeFiles/plugins/sfdp_services/CMakeFiles/sfdp_services_plugin.dir/geneve/api.c.o
[ 90%] Building C object CMakeFiles/plugins/sfdp_services/CMakeFiles/sfdp_services_plugin.dir/geneve/geneve_input/node.c.o
[ 90%] Building C object CMakeFiles/plugins/sfdp_services/CMakeFiles/sfdp_services_plugin.dir/geneve/geneve_output/node.c.o
[ 90%] Building C object CMakeFiles/plugins/sfdp_services/CMakeFiles/sfdp_services_plugin.dir/reass/reass.c.o
[ 90%] Building C object CMakeFiles/plugins/sfdp_services/CMakeFiles/sfdp_services_plugin.dir/reass/sv_reass_node.c.o
[ 90%] Linking C shared library ../../../lib/vpp_plugins/sfdp_services_plugin.so
[ 90%] Built target sfdp_services_plugin
[ 90%] Linking C shared library ../../../lib/vpp_plugins/acl_plugin.so
[ 90%] Built target acl_plugin
[ 90%] Linking C shared library ../../../lib/vpp_plugins/rdma_plugin.so
[ 90%] Built target rdma_plugin
make: *** [Makefile:136: all] Error 2</pre>
