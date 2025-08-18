From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] p7zip: adjust to symlink to _7zz
Date: Mon, 18 Aug 2025 12:10:45 +0000
Message-ID: <433137.c3196397009@nixpkgs.nixlore.dev>
In-Reply-To: <433137@nixpkgs.nixlore.dev>
References: <433137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433137#issuecomment-3196397009
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: Trimmed the PR back to just the `p7zip` -> `_7zz` move + direct fixes related to `7z.so` now missing.
Running review

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 433137`

Logs: https://github.com/06kellyjac/nixpkgs-review-gha/actions/runs/17040163732

---
### `x86_64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :x: 32 packages failed to build:

- balatro
- briar-desktop
- datalad-gooey (python313Packages.datalad-gooey)
- datalad-gooey.dist (python313Packages.datalad-gooey.dist)
- dsq
- kinect-audio-setup
- linuxKernel.packages.linux_5_10.ply
- linuxPackages_5_10_hardened.ply (linuxKernel.packages.linux_5_10_hardened.ply)
- linuxKernel.packages.linux_5_15.ply
- linuxPackages_5_15_hardened.ply (linuxKernel.packages.linux_5_15_hardened.ply)
- linuxKernel.packages.linux_5_4.ply
- linuxPackages_5_4_hardened.ply (linuxKernel.packages.linux_5_4_hardened.ply)
- linuxKernel.packages.linux_6_1.ply
- linuxPackages.ply (linuxKernel.packages.linux_6_12.ply)
- linuxPackages_hardened.ply (linuxPackages_6_12_hardened.ply)
- linuxKernel.packages.linux_6_15.ply
- linuxPackages_latest.ply (linuxKernel.packages.linux_6_16.ply)
- linuxPackages_6_1_hardened.ply (linuxKernel.packages.linux_6_1_hardened.ply)
- linuxKernel.packages.linux_6_6.ply
- linuxPackages_6_6_hardened.ply (linuxKernel.packages.linux_6_6_hardened.ply)
- linuxPackages_latest-libre.ply (linuxKernel.packages.linux_latest_libre.ply)
- linuxPackages_latest-libre.prl-tools (linuxKernel.packages.linux_latest_libre.prl-tools)
- linuxPackages-libre.prl-tools (linuxKernel.packages.linux_libre.prl-tools)
- portmod
- portmod.dist
- python312Packages.datalad-gooey
- python312Packages.datalad-gooey.dist
- python312Packages.datalad-next
- python312Packages.datalad-next.dist
- python313Packages.datalad-next
- python313Packages.datalad-next.dist
- yandex-music

  :white_check_mark: 122 packages built:

- bink-player
- binwalk
- bitwuzla
- bottles
- bottles-unwrapped
- datalad (python313Packages.datalad)
- datalad.dist (python313Packages.datalad.dist)
- diffoscope
- diffoscope.dist
- diffoscope.man
- dtrx
- dtrx.dist
- eaglemode
- exactaudiocopy
- far2l
- figma-linux
- ghidra-extensions.ghidraninja-ghidra-scripts
- hostsblock
- jetbrains.idea-community (jetbrains.idea-community-src)
- jetbrains.pycharm-community (jetbrains.pycharm-community-src)
- kcc
- kcc.dist
- kissat
- kissat.dev
- kissat.lib
- libsForQt5.ark (plasma5Packages.ark)
- libsForQt5.ark.dev (plasma5Packages.ark.dev)
- lightburn
- linuxKernel.packages.linux_5_10.prl-tools
- linuxPackages_5_10_hardened.prl-tools (linuxKernel.packages.linux_5_10_hardened.prl-tools)
- linuxKernel.packages.linux_5_15.prl-tools
- linuxPackages_5_15_hardened.prl-tools (linuxKernel.packages.linux_5_15_hardened.prl-tools)
- linuxKernel.packages.linux_5_4.prl-tools
- linuxKernel.packages.linux_6_1.prl-tools
- linuxPackages.prl-tools (linuxKernel.packages.linux_6_12.prl-tools)
- linuxPackages_hardened.prl-tools (linuxPackages_6_12_hardened.prl-tools)
- linuxKernel.packages.linux_6_15.prl-tools
- linuxPackages_latest.prl-tools (linuxKernel.packages.linux_6_16.prl-tools)
- linuxPackages_6_1_hardened.prl-tools (linuxKernel.packages.linux_6_1_hardened.prl-tools)
- linuxKernel.packages.linux_6_6.prl-tools
- linuxPackages_6_6_hardened.prl-tools (linuxKernel.packages.linux_6_6_hardened.prl-tools)
- linuxPackages-libre.ply (linuxKernel.packages.linux_libre.ply)
- linuxPackages_lqx.ply (linuxKernel.packages.linux_lqx.ply)
- linuxPackages_lqx.prl-tools (linuxKernel.packages.linux_lqx.prl-tools)
- linuxPackages_xanmod.ply (linuxKernel.packages.linux_xanmod.ply)
- linuxPackages_xanmod.prl-tools (linuxKernel.packages.linux_xanmod.prl-tools)
- linuxPackages_xanmod_latest.ply (linuxKernel.packages.linux_xanmod_latest.ply, linuxPackages_xanmod_stable.ply)
- linuxPackages_xanmod_latest.prl-tools (linuxKernel.packages.linux_xanmod_latest.prl-tools, linuxPackages_xanmod_stable.prl-tools)
- linuxPackages_zen.ply (linuxKernel.packages.linux_zen.ply)
- linuxPackages_zen.prl-tools (linuxKernel.packages.linux_zen.prl-tools)
- lutris
- lutris-free
- lutris-unwrapped
- mcomix
- mcomix.dist
- nero-umu
- nixpkgs-manual
- p7zip
- p7zip-rar
- p7zip-rar.doc
- p7zip-rar.lib
- p7zip-rar.man
- p7zip.doc
- p7zip.lib
- p7zip.man
- patool (python313Packages.patool)
- patool.dist (python313Packages.patool.dist)
- playonlinux
- protontricks
- protontricks.dist
- python312Packages.datalad
- python312Packages.datalad.dist
- python312Packages.extractcode
- python312Packages.extractcode-7z
- python312Packages.extractcode-7z.dist
- python312Packages.extractcode.dist
- python312Packages.heudiconv
- python312Packages.heudiconv.dist
- python312Packages.patool
- python312Packages.patool.dist
- python312Packages.pyunpack
- python312Packages.pyunpack.dist
- python312Packages.scancode-toolkit
- python312Packages.scancode-toolkit.dist
- python313Packages.extractcode
- python313Packages.extractcode-7z
- python313Packages.extractcode-7z.dist
- python313Packages.extractcode.dist
- python313Packages.pyunpack
- python313Packages.pyunpack.dist
- python313Packages.scancode-toolkit
- python313Packages.scancode-toolkit.dist
- r2mod_cli
- rarcrack
- rounded-mgenplus
- sabnzbd
- shanggu-fonts
- shanggu-fonts.mono
- shanggu-fonts.round
- shanggu-fonts.sans
- shanggu-fonts.serif
- skyscraper
- svp
- sweethome3d.application
- sweethome3d.furniture-editor
- sweethome3d.textures-editor
- unblob
- unblob.dist
- unetbootin
- vinegar
- vk-cli
- vtfedit
- wargus
- warzone2100
- webex
- win-spice
- winetricks
- woeusb
- woeusb-ng
- woeusb-ng.dist
- xarchiver
- zdoom

---

Error logs: `x86_64-linux`

briar-desktop
<pre>
Add new data to archive: 1 file, 154 bytes (1 KiB)

Files read from disk: 1
Archive size: 267 bytes (1 KiB)
Everything is Ok

7-Zip (z) 25.01 (x64) : Copyright (c) 1999-2025 Igor Pavlov : 2025-08-03
 64-bit locale=C.UTF-8 Threads:4 OPEN_MAX:1048576

Error:
The file is read-only
/nix/store/8s48imc0gj6i9akaxz6dxvr69ax483xz-briar-desktop-0.6.3-beta/lib/briar-desktop.jar
errno=13 : Permission denied

System ERROR:
errno=13 : Permission denied</pre>

dsq
<pre>
STARTING: No number conversion, does alphabet ordering
  SUCCESS

STARTING: Number conversion, number ordering
  SUCCESS

STARTING: https://github.com/multiprocessio/dsq/issues/36
  SUCCESS

STARTING: https://github.com/multiprocessio/dsq/issues/36
  SUCCESS

STARTING: https://github.com/multiprocessio/dsq/issues/67
  SUCCESS

STARTING: https://github.com/multiprocessio/dsq/issues/74
  SUCCESS

50 of 51 succeeded.</pre>

linuxKernel.packages.linux_5_10.ply
<pre>ERROR: Dangerous link path was ignored : linux-5.10.240/tools/testing/selftests/powerpc/copyloops/copyuser_power7.S : ../../../../../arch/powerpc/lib/copyuser_power7.S
ERROR: Dangerous link path was ignored : linux-5.10.240/tools/testing/selftests/powerpc/copyloops/memcpy_64.S : ../../../../../arch/powerpc/lib/memcpy_64.S
ERROR: Dangerous link path was ignored : linux-5.10.240/tools/testing/selftests/powerpc/copyloops/memcpy_power7.S : ../../../../../arch/powerpc/lib/memcpy_power7.S
ERROR: Dangerous link path was ignored : linux-5.10.240/tools/testing/selftests/powerpc/nx-gzip/include/vas-api.h : ../../../../../../arch/powerpc/include/uapi/asm/vas-api.h
ERROR: Dangerous link path was ignored : linux-5.10.240/tools/testing/selftests/powerpc/primitives/asm/asm-compat.h : ../.././../../../../arch/powerpc/include/asm/asm-compat.h
ERROR: Dangerous link path was ignored : linux-5.10.240/tools/testing/selftests/powerpc/primitives/asm/asm-const.h : ../../../../../../arch/powerpc/include/asm/asm-const.h
ERROR: Dangerous link path was ignored : linux-5.10.240/tools/testing/selftests/powerpc/primitives/asm/feature-fixups.h : ../../../../../../arch/powerpc/include/asm/feature-fixups.h
ERROR: Dangerous link path was ignored : linux-5.10.240/tools/testing/selftests/powerpc/primitives/asm/ppc_asm.h : ../../../../../../arch/powerpc/include/asm/ppc_asm.h
ERROR: Dangerous link path was ignored : linux-5.10.240/tools/testing/selftests/powerpc/primitives/word-at-a-time.h : ../../../../../arch/powerpc/include/asm/word-at-a-time.h
ERROR: Dangerous link path was ignored : linux-5.10.240/tools/testing/selftests/powerpc/stringloops/memcmp_32.S : ../../../../../arch/powerpc/lib/memcmp_32.S
ERROR: Dangerous link path was ignored : linux-5.10.240/tools/testing/selftests/powerpc/stringloops/memcmp_64.S : ../../../../../arch/powerpc/lib/memcmp_64.S
ERROR: Dangerous link path was ignored : linux-5.10.240/tools/testing/selftests/powerpc/stringloops/strlen_32.S : ../../../../../arch/powerpc/lib/strlen_32.S
ERROR: Dangerous link path was ignored : linux-5.10.240/tools/testing/selftests/powerpc/vphn/asm/lppaca.h : ../../../../../../arch/powerpc/include/asm/lppaca.h
ERROR: Dangerous link path was ignored : linux-5.10.240/tools/testing/selftests/powerpc/vphn/vphn.c : ../../../../../arch/powerpc/platforms/pseries/vphn.c

Sub items Errors: 31

Archives with Errors: 1

Sub items Errors: 31</pre>

linuxPackages_5_10_hardened.ply
<pre>ERROR: Dangerous link path was ignored : linux-5.10.238/tools/testing/selftests/powerpc/copyloops/copyuser_power7.S : ../../../../../arch/powerpc/lib/copyuser_power7.S
ERROR: Dangerous link path was ignored : linux-5.10.238/tools/testing/selftests/powerpc/copyloops/memcpy_64.S : ../../../../../arch/powerpc/lib/memcpy_64.S
ERROR: Dangerous link path was ignored : linux-5.10.238/tools/testing/selftests/powerpc/copyloops/memcpy_power7.S : ../../../../../arch/powerpc/lib/memcpy_power7.S
ERROR: Dangerous link path was ignored : linux-5.10.238/tools/testing/selftests/powerpc/nx-gzip/include/vas-api.h : ../../../../../../arch/powerpc/include/uapi/asm/vas-api.h
ERROR: Dangerous link path was ignored : linux-5.10.238/tools/testing/selftests/powerpc/primitives/asm/asm-compat.h : ../.././../../../../arch/powerpc/include/asm/asm-compat.h
ERROR: Dangerous link path was ignored : linux-5.10.238/tools/testing/selftests/powerpc/primitives/asm/asm-const.h : ../../../../../../arch/powerpc/include/asm/asm-const.h
ERROR: Dangerous link path was ignored : linux-5.10.238/tools/testing/selftests/powerpc/primitives/asm/feature-fixups.h : ../../../../../../arch/powerpc/include/asm/feature-fixups.h
ERROR: Dangerous link path was ignored : linux-5.10.238/tools/testing/selftests/powerpc/primitives/asm/ppc_asm.h : ../../../../../../arch/powerpc/include/asm/ppc_asm.h
ERROR: Dangerous link path was ignored : linux-5.10.238/tools/testing/selftests/powerpc/primitives/word-at-a-time.h : ../../../../../arch/powerpc/include/asm/word-at-a-time.h
ERROR: Dangerous link path was ignored : linux-5.10.238/tools/testing/selftests/powerpc/stringloops/memcmp_32.S : ../../../../../arch/powerpc/lib/memcmp_32.S
ERROR: Dangerous link path was ignored : linux-5.10.238/tools/testing/selftests/powerpc/stringloops/memcmp_64.S : ../../../../../arch/powerpc/lib/memcmp_64.S
ERROR: Dangerous link path was ignored : linux-5.10.238/tools/testing/selftests/powerpc/stringloops/strlen_32.S : ../../../../../arch/powerpc/lib/strlen_32.S
ERROR: Dangerous link path was ignored : linux-5.10.238/tools/testing/selftests/powerpc/vphn/asm/lppaca.h : ../../../../../../arch/powerpc/include/asm/lppaca.h
ERROR: Dangerous link path was ignored : linux-5.10.238/tools/testing/selftests/powerpc/vphn/vphn.c : ../../../../../arch/powerpc/platforms/pseries/vphn.c

Sub items Errors: 31

Archives with Errors: 1

Sub items Errors: 31</pre>

linuxKernel.packages.linux_5_15.ply
<pre>ERROR: Dangerous link path was ignored : linux-5.15.189/tools/testing/selftests/powerpc/copyloops/memcpy_64.S : ../../../../../arch/powerpc/lib/memcpy_64.S
ERROR: Dangerous link path was ignored : linux-5.15.189/tools/testing/selftests/powerpc/copyloops/memcpy_power7.S : ../../../../../arch/powerpc/lib/memcpy_power7.S
ERROR: Dangerous link path was ignored : linux-5.15.189/tools/testing/selftests/powerpc/nx-gzip/include/vas-api.h : ../../../../../../arch/powerpc/include/uapi/asm/vas-api.h
ERROR: Dangerous link path was ignored : linux-5.15.189/tools/testing/selftests/powerpc/primitives/asm/asm-compat.h : ../.././../../../../arch/powerpc/include/asm/asm-compat.h
ERROR: Dangerous link path was ignored : linux-5.15.189/tools/testing/selftests/powerpc/primitives/asm/asm-const.h : ../../../../../../arch/powerpc/include/asm/asm-const.h
ERROR: Dangerous link path was ignored : linux-5.15.189/tools/testing/selftests/powerpc/primitives/asm/extable.h : ../../../../../../arch/powerpc/include/asm/extable.h
ERROR: Dangerous link path was ignored : linux-5.15.189/tools/testing/selftests/powerpc/primitives/asm/feature-fixups.h : ../../../../../../arch/powerpc/include/asm/feature-fixups.h
ERROR: Dangerous link path was ignored : linux-5.15.189/tools/testing/selftests/powerpc/primitives/asm/ppc_asm.h : ../../../../../../arch/powerpc/include/asm/ppc_asm.h
ERROR: Dangerous link path was ignored : linux-5.15.189/tools/testing/selftests/powerpc/primitives/word-at-a-time.h : ../../../../../arch/powerpc/include/asm/word-at-a-time.h
ERROR: Dangerous link path was ignored : linux-5.15.189/tools/testing/selftests/powerpc/stringloops/memcmp_32.S : ../../../../../arch/powerpc/lib/memcmp_32.S
ERROR: Dangerous link path was ignored : linux-5.15.189/tools/testing/selftests/powerpc/stringloops/memcmp_64.S : ../../../../../arch/powerpc/lib/memcmp_64.S
ERROR: Dangerous link path was ignored : linux-5.15.189/tools/testing/selftests/powerpc/stringloops/strlen_32.S : ../../../../../arch/powerpc/lib/strlen_32.S
ERROR: Dangerous link path was ignored : linux-5.15.189/tools/testing/selftests/powerpc/vphn/asm/lppaca.h : ../../../../../../arch/powerpc/include/asm/lppaca.h
ERROR: Dangerous link path was ignored : linux-5.15.189/tools/testing/selftests/powerpc/vphn/vphn.c : ../../../../../arch/powerpc/platforms/pseries/vphn.c

Sub items Errors: 31

Archives with Errors: 1

Sub items Errors: 31</pre>

linuxPackages_5_15_hardened.ply
<pre>ERROR: Dangerous link path was ignored : linux-5.15.185/tools/testing/selftests/powerpc/copyloops/memcpy_64.S : ../../../../../arch/powerpc/lib/memcpy_64.S
ERROR: Dangerous link path was ignored : linux-5.15.185/tools/testing/selftests/powerpc/copyloops/memcpy_power7.S : ../../../../../arch/powerpc/lib/memcpy_power7.S
ERROR: Dangerous link path was ignored : linux-5.15.185/tools/testing/selftests/powerpc/nx-gzip/include/vas-api.h : ../../../../../../arch/powerpc/include/uapi/asm/vas-api.h
ERROR: Dangerous link path was ignored : linux-5.15.185/tools/testing/selftests/powerpc/primitives/asm/asm-compat.h : ../.././../../../../arch/powerpc/include/asm/asm-compat.h
ERROR: Dangerous link path was ignored : linux-5.15.185/tools/testing/selftests/powerpc/primitives/asm/asm-const.h : ../../../../../../arch/powerpc/include/asm/asm-const.h
ERROR: Dangerous link path was ignored : linux-5.15.185/tools/testing/selftests/powerpc/primitives/asm/extable.h : ../../../../../../arch/powerpc/include/asm/extable.h
ERROR: Dangerous link path was ignored : linux-5.15.185/tools/testing/selftests/powerpc/primitives/asm/feature-fixups.h : ../../../../../../arch/powerpc/include/asm/feature-fixups.h
ERROR: Dangerous link path was ignored : linux-5.15.185/tools/testing/selftests/powerpc/primitives/asm/ppc_asm.h : ../../../../../../arch/powerpc/include/asm/ppc_asm.h
ERROR: Dangerous link path was ignored : linux-5.15.185/tools/testing/selftests/powerpc/primitives/word-at-a-time.h : ../../../../../arch/powerpc/include/asm/word-at-a-time.h
ERROR: Dangerous link path was ignored : linux-5.15.185/tools/testing/selftests/powerpc/stringloops/memcmp_32.S : ../../../../../arch/powerpc/lib/memcmp_32.S
ERROR: Dangerous link path was ignored : linux-5.15.185/tools/testing/selftests/powerpc/stringloops/memcmp_64.S : ../../../../../arch/powerpc/lib/memcmp_64.S
ERROR: Dangerous link path was ignored : linux-5.15.185/tools/testing/selftests/powerpc/stringloops/strlen_32.S : ../../../../../arch/powerpc/lib/strlen_32.S
ERROR: Dangerous link path was ignored : linux-5.15.185/tools/testing/selftests/powerpc/vphn/asm/lppaca.h : ../../../../../../arch/powerpc/include/asm/lppaca.h
ERROR: Dangerous link path was ignored : linux-5.15.185/tools/testing/selftests/powerpc/vphn/vphn.c : ../../../../../arch/powerpc/platforms/pseries/vphn.c

Sub items Errors: 31

Archives with Errors: 1

Sub items Errors: 31</pre>

linuxKernel.packages.linux_5_4.ply
<pre>ERROR: Dangerous link path was ignored : linux-5.4.296/tools/testing/selftests/powerpc/copyloops/copyuser_power7.S : ../../../../../arch/powerpc/lib/copyuser_power7.S
ERROR: Dangerous link path was ignored : linux-5.4.296/tools/testing/selftests/powerpc/copyloops/memcpy_64.S : ../../../../../arch/powerpc/lib/memcpy_64.S
ERROR: Dangerous link path was ignored : linux-5.4.296/tools/testing/selftests/powerpc/copyloops/memcpy_mcsafe_64.S : ../../../../../arch/powerpc/lib/memcpy_mcsafe_64.S
ERROR: Dangerous link path was ignored : linux-5.4.296/tools/testing/selftests/powerpc/copyloops/memcpy_power7.S : ../../../../../arch/powerpc/lib/memcpy_power7.S
ERROR: Dangerous link path was ignored : linux-5.4.296/tools/testing/selftests/powerpc/primitives/asm/asm-compat.h : ../.././../../../../arch/powerpc/include/asm/asm-compat.h
ERROR: Dangerous link path was ignored : linux-5.4.296/tools/testing/selftests/powerpc/primitives/asm/asm-const.h : ../../../../../../arch/powerpc/include/asm/asm-const.h
ERROR: Dangerous link path was ignored : linux-5.4.296/tools/testing/selftests/powerpc/primitives/asm/feature-fixups.h : ../../../../../../arch/powerpc/include/asm/feature-fixups.h
ERROR: Dangerous link path was ignored : linux-5.4.296/tools/testing/selftests/powerpc/primitives/asm/ppc_asm.h : ../../../../../../arch/powerpc/include/asm/ppc_asm.h
ERROR: Dangerous link path was ignored : linux-5.4.296/tools/testing/selftests/powerpc/primitives/word-at-a-time.h : ../../../../../arch/powerpc/include/asm/word-at-a-time.h
ERROR: Dangerous link path was ignored : linux-5.4.296/tools/testing/selftests/powerpc/stringloops/memcmp_32.S : ../../../../../arch/powerpc/lib/memcmp_32.S
ERROR: Dangerous link path was ignored : linux-5.4.296/tools/testing/selftests/powerpc/stringloops/memcmp_64.S : ../../../../../arch/powerpc/lib/memcmp_64.S
ERROR: Dangerous link path was ignored : linux-5.4.296/tools/testing/selftests/powerpc/stringloops/strlen_32.S : ../../../../../arch/powerpc/lib/strlen_32.S
ERROR: Dangerous link path was ignored : linux-5.4.296/tools/testing/selftests/powerpc/vphn/asm/lppaca.h : ../../../../../../arch/powerpc/include/asm/lppaca.h
ERROR: Dangerous link path was ignored : linux-5.4.296/tools/testing/selftests/powerpc/vphn/vphn.c : ../../../../../arch/powerpc/platforms/pseries/vphn.c

Sub items Errors: 30

Archives with Errors: 1

Sub items Errors: 30</pre>

linuxPackages_5_4_hardened.ply
<pre>ERROR: Dangerous link path was ignored : linux-5.4.294/tools/testing/selftests/powerpc/copyloops/copyuser_power7.S : ../../../../../arch/powerpc/lib/copyuser_power7.S
ERROR: Dangerous link path was ignored : linux-5.4.294/tools/testing/selftests/powerpc/copyloops/memcpy_64.S : ../../../../../arch/powerpc/lib/memcpy_64.S
ERROR: Dangerous link path was ignored : linux-5.4.294/tools/testing/selftests/powerpc/copyloops/memcpy_mcsafe_64.S : ../../../../../arch/powerpc/lib/memcpy_mcsafe_64.S
ERROR: Dangerous link path was ignored : linux-5.4.294/tools/testing/selftests/powerpc/copyloops/memcpy_power7.S : ../../../../../arch/powerpc/lib/memcpy_power7.S
ERROR: Dangerous link path was ignored : linux-5.4.294/tools/testing/selftests/powerpc/primitives/asm/asm-compat.h : ../.././../../../../arch/powerpc/include/asm/asm-compat.h
ERROR: Dangerous link path was ignored : linux-5.4.294/tools/testing/selftests/powerpc/primitives/asm/asm-const.h : ../../../../../../arch/powerpc/include/asm/asm-const.h
ERROR: Dangerous link path was ignored : linux-5.4.294/tools/testing/selftests/powerpc/primitives/asm/feature-fixups.h : ../../../../../../arch/powerpc/include/asm/feature-fixups.h
ERROR: Dangerous link path was ignored : linux-5.4.294/tools/testing/selftests/powerpc/primitives/asm/ppc_asm.h : ../../../../../../arch/powerpc/include/asm/ppc_asm.h
ERROR: Dangerous link path was ignored : linux-5.4.294/tools/testing/selftests/powerpc/primitives/word-at-a-time.h : ../../../../../arch/powerpc/include/asm/word-at-a-time.h
ERROR: Dangerous link path was ignored : linux-5.4.294/tools/testing/selftests/powerpc/stringloops/memcmp_32.S : ../../../../../arch/powerpc/lib/memcmp_32.S
ERROR: Dangerous link path was ignored : linux-5.4.294/tools/testing/selftests/powerpc/stringloops/memcmp_64.S : ../../../../../arch/powerpc/lib/memcmp_64.S
ERROR: Dangerous link path was ignored : linux-5.4.294/tools/testing/selftests/powerpc/stringloops/strlen_32.S : ../../../../../arch/powerpc/lib/strlen_32.S
ERROR: Dangerous link path was ignored : linux-5.4.294/tools/testing/selftests/powerpc/vphn/asm/lppaca.h : ../../../../../../arch/powerpc/include/asm/lppaca.h
ERROR: Dangerous link path was ignored : linux-5.4.294/tools/testing/selftests/powerpc/vphn/vphn.c : ../../../../../arch/powerpc/platforms/pseries/vphn.c

Sub items Errors: 30

Archives with Errors: 1

Sub items Errors: 30</pre>

linuxKernel.packages.linux_6_1.ply
<pre>ERROR: Dangerous link path was ignored : linux-6.1.148/tools/testing/selftests/powerpc/copyloops/memcpy_power7.S : ../../../../../arch/powerpc/lib/memcpy_power7.S
ERROR: Dangerous link path was ignored : linux-6.1.148/tools/testing/selftests/powerpc/mce/vas-api.h : ../../../../../arch/powerpc/include/uapi/asm/vas-api.h
ERROR: Dangerous link path was ignored : linux-6.1.148/tools/testing/selftests/powerpc/nx-gzip/include/vas-api.h : ../../../../../../arch/powerpc/include/uapi/asm/vas-api.h
ERROR: Dangerous link path was ignored : linux-6.1.148/tools/testing/selftests/powerpc/primitives/asm/asm-compat.h : ../.././../../../../arch/powerpc/include/asm/asm-compat.h
ERROR: Dangerous link path was ignored : linux-6.1.148/tools/testing/selftests/powerpc/primitives/asm/asm-const.h : ../../../../../../arch/powerpc/include/asm/asm-const.h
ERROR: Dangerous link path was ignored : linux-6.1.148/tools/testing/selftests/powerpc/primitives/asm/extable.h : ../../../../../../arch/powerpc/include/asm/extable.h
ERROR: Dangerous link path was ignored : linux-6.1.148/tools/testing/selftests/powerpc/primitives/asm/feature-fixups.h : ../../../../../../arch/powerpc/include/asm/feature-fixups.h
ERROR: Dangerous link path was ignored : linux-6.1.148/tools/testing/selftests/powerpc/primitives/asm/ppc_asm.h : ../../../../../../arch/powerpc/include/asm/ppc_asm.h
ERROR: Dangerous link path was ignored : linux-6.1.148/tools/testing/selftests/powerpc/primitives/word-at-a-time.h : ../../../../../arch/powerpc/include/asm/word-at-a-time.h
ERROR: Dangerous link path was ignored : linux-6.1.148/tools/testing/selftests/powerpc/stringloops/memcmp_32.S : ../../../../../arch/powerpc/lib/memcmp_32.S
ERROR: Dangerous link path was ignored : linux-6.1.148/tools/testing/selftests/powerpc/stringloops/memcmp_64.S : ../../../../../arch/powerpc/lib/memcmp_64.S
ERROR: Dangerous link path was ignored : linux-6.1.148/tools/testing/selftests/powerpc/stringloops/strlen_32.S : ../../../../../arch/powerpc/lib/strlen_32.S
ERROR: Dangerous link path was ignored : linux-6.1.148/tools/testing/selftests/powerpc/vphn/asm/lppaca.h : ../../../../../../arch/powerpc/include/asm/lppaca.h
ERROR: Dangerous link path was ignored : linux-6.1.148/tools/testing/selftests/powerpc/vphn/vphn.c : ../../../../../arch/powerpc/platforms/pseries/vphn.c

Sub items Errors: 47

Archives with Errors: 1

Sub items Errors: 47</pre>

linuxPackages.ply
<pre>ERROR: Dangerous link path was ignored : linux-6.12.42/tools/testing/selftests/powerpc/mce/vas-api.h : ../../../../../arch/powerpc/include/uapi/asm/vas-api.h
ERROR: Dangerous link path was ignored : linux-6.12.42/tools/testing/selftests/powerpc/nx-gzip/include/vas-api.h : ../../../../../../arch/powerpc/include/uapi/asm/vas-api.h
ERROR: Dangerous link path was ignored : linux-6.12.42/tools/testing/selftests/powerpc/primitives/asm/asm-compat.h : ../.././../../../../arch/powerpc/include/asm/asm-compat.h
ERROR: Dangerous link path was ignored : linux-6.12.42/tools/testing/selftests/powerpc/primitives/asm/asm-const.h : ../../../../../../arch/powerpc/include/asm/asm-const.h
ERROR: Dangerous link path was ignored : linux-6.12.42/tools/testing/selftests/powerpc/primitives/asm/extable.h : ../../../../../../arch/powerpc/include/asm/extable.h
ERROR: Dangerous link path was ignored : linux-6.12.42/tools/testing/selftests/powerpc/primitives/asm/feature-fixups.h : ../../../../../../arch/powerpc/include/asm/feature-fixups.h
ERROR: Dangerous link path was ignored : linux-6.12.42/tools/testing/selftests/powerpc/primitives/asm/ppc_asm.h : ../../../../../../arch/powerpc/include/asm/ppc_asm.h
ERROR: Dangerous link path was ignored : linux-6.12.42/tools/testing/selftests/powerpc/primitives/linux/wordpart.h : ../../../../../../include/linux/wordpart.h
ERROR: Dangerous link path was ignored : linux-6.12.42/tools/testing/selftests/powerpc/primitives/word-at-a-time.h : ../../../../../arch/powerpc/include/asm/word-at-a-time.h
ERROR: Dangerous link path was ignored : linux-6.12.42/tools/testing/selftests/powerpc/stringloops/memcmp_32.S : ../../../../../arch/powerpc/lib/memcmp_32.S
ERROR: Dangerous link path was ignored : linux-6.12.42/tools/testing/selftests/powerpc/stringloops/memcmp_64.S : ../../../../../arch/powerpc/lib/memcmp_64.S
ERROR: Dangerous link path was ignored : linux-6.12.42/tools/testing/selftests/powerpc/stringloops/strlen_32.S : ../../../../../arch/powerpc/lib/strlen_32.S
ERROR: Dangerous link path was ignored : linux-6.12.42/tools/testing/selftests/powerpc/vphn/asm/vphn.h : ../../../../../../arch/powerpc/include/asm/vphn.h
ERROR: Dangerous link path was ignored : linux-6.12.42/tools/testing/selftests/powerpc/vphn/vphn.c : ../../../../../arch/powerpc/platforms/pseries/vphn.c

Sub items Errors: 41

Archives with Errors: 1

Sub items Errors: 41</pre>

linuxPackages_hardened.ply
<pre>ERROR: Dangerous link path was ignored : linux-6.12.34/tools/testing/selftests/powerpc/mce/vas-api.h : ../../../../../arch/powerpc/include/uapi/asm/vas-api.h
ERROR: Dangerous link path was ignored : linux-6.12.34/tools/testing/selftests/powerpc/nx-gzip/include/vas-api.h : ../../../../../../arch/powerpc/include/uapi/asm/vas-api.h
ERROR: Dangerous link path was ignored : linux-6.12.34/tools/testing/selftests/powerpc/primitives/asm/asm-compat.h : ../.././../../../../arch/powerpc/include/asm/asm-compat.h
ERROR: Dangerous link path was ignored : linux-6.12.34/tools/testing/selftests/powerpc/primitives/asm/asm-const.h : ../../../../../../arch/powerpc/include/asm/asm-const.h
ERROR: Dangerous link path was ignored : linux-6.12.34/tools/testing/selftests/powerpc/primitives/asm/extable.h : ../../../../../../arch/powerpc/include/asm/extable.h
ERROR: Dangerous link path was ignored : linux-6.12.34/tools/testing/selftests/powerpc/primitives/asm/feature-fixups.h : ../../../../../../arch/powerpc/include/asm/feature-fixups.h
ERROR: Dangerous link path was ignored : linux-6.12.34/tools/testing/selftests/powerpc/primitives/asm/ppc_asm.h : ../../../../../../arch/powerpc/include/asm/ppc_asm.h
ERROR: Dangerous link path was ignored : linux-6.12.34/tools/testing/selftests/powerpc/primitives/linux/wordpart.h : ../../../../../../include/linux/wordpart.h
ERROR: Dangerous link path was ignored : linux-6.12.34/tools/testing/selftests/powerpc/primitives/word-at-a-time.h : ../../../../../arch/powerpc/include/asm/word-at-a-time.h
ERROR: Dangerous link path was ignored : linux-6.12.34/tools/testing/selftests/powerpc/stringloops/memcmp_32.S : ../../../../../arch/powerpc/lib/memcmp_32.S
ERROR: Dangerous link path was ignored : linux-6.12.34/tools/testing/selftests/powerpc/stringloops/memcmp_64.S : ../../../../../arch/powerpc/lib/memcmp_64.S
ERROR: Dangerous link path was ignored : linux-6.12.34/tools/testing/selftests/powerpc/stringloops/strlen_32.S : ../../../../../arch/powerpc/lib/strlen_32.S
ERROR: Dangerous link path was ignored : linux-6.12.34/tools/testing/selftests/powerpc/vphn/asm/vphn.h : ../../../../../../arch/powerpc/include/asm/vphn.h
ERROR: Dangerous link path was ignored : linux-6.12.34/tools/testing/selftests/powerpc/vphn/vphn.c : ../../../../../arch/powerpc/platforms/pseries/vphn.c

Sub items Errors: 41

Archives with Errors: 1

Sub items Errors: 41</pre>

linuxKernel.packages.linux_6_15.ply
<pre>ERROR: Dangerous link path was ignored : linux-6.15.10/tools/testing/selftests/powerpc/mce/vas-api.h : ../../../../../arch/powerpc/include/uapi/asm/vas-api.h
ERROR: Dangerous link path was ignored : linux-6.15.10/tools/testing/selftests/powerpc/nx-gzip/include/vas-api.h : ../../../../../../arch/powerpc/include/uapi/asm/vas-api.h
ERROR: Dangerous link path was ignored : linux-6.15.10/tools/testing/selftests/powerpc/primitives/asm/asm-compat.h : ../.././../../../../arch/powerpc/include/asm/asm-compat.h
ERROR: Dangerous link path was ignored : linux-6.15.10/tools/testing/selftests/powerpc/primitives/asm/asm-const.h : ../../../../../../arch/powerpc/include/asm/asm-const.h
ERROR: Dangerous link path was ignored : linux-6.15.10/tools/testing/selftests/powerpc/primitives/asm/extable.h : ../../../../../../arch/powerpc/include/asm/extable.h
ERROR: Dangerous link path was ignored : linux-6.15.10/tools/testing/selftests/powerpc/primitives/asm/feature-fixups.h : ../../../../../../arch/powerpc/include/asm/feature-fixups.h
ERROR: Dangerous link path was ignored : linux-6.15.10/tools/testing/selftests/powerpc/primitives/asm/ppc_asm.h : ../../../../../../arch/powerpc/include/asm/ppc_asm.h
ERROR: Dangerous link path was ignored : linux-6.15.10/tools/testing/selftests/powerpc/primitives/linux/wordpart.h : ../../../../../../include/linux/wordpart.h
ERROR: Dangerous link path was ignored : linux-6.15.10/tools/testing/selftests/powerpc/primitives/word-at-a-time.h : ../../../../../arch/powerpc/include/asm/word-at-a-time.h
ERROR: Dangerous link path was ignored : linux-6.15.10/tools/testing/selftests/powerpc/stringloops/memcmp_32.S : ../../../../../arch/powerpc/lib/memcmp_32.S
ERROR: Dangerous link path was ignored : linux-6.15.10/tools/testing/selftests/powerpc/stringloops/memcmp_64.S : ../../../../../arch/powerpc/lib/memcmp_64.S
ERROR: Dangerous link path was ignored : linux-6.15.10/tools/testing/selftests/powerpc/stringloops/strlen_32.S : ../../../../../arch/powerpc/lib/strlen_32.S
ERROR: Dangerous link path was ignored : linux-6.15.10/tools/testing/selftests/powerpc/vphn/asm/vphn.h : ../../../../../../arch/powerpc/include/asm/vphn.h
ERROR: Dangerous link path was ignored : linux-6.15.10/tools/testing/selftests/powerpc/vphn/vphn.c : ../../../../../arch/powerpc/platforms/pseries/vphn.c

Sub items Errors: 57

Archives with Errors: 1

Sub items Errors: 57</pre>

linuxPackages_latest.ply
<pre>ERROR: Dangerous link path was ignored : linux-6.16.1/tools/testing/selftests/powerpc/mce/vas-api.h : ../../../../../arch/powerpc/include/uapi/asm/vas-api.h
ERROR: Dangerous link path was ignored : linux-6.16.1/tools/testing/selftests/powerpc/nx-gzip/include/vas-api.h : ../../../../../../arch/powerpc/include/uapi/asm/vas-api.h
ERROR: Dangerous link path was ignored : linux-6.16.1/tools/testing/selftests/powerpc/primitives/asm/asm-compat.h : ../.././../../../../arch/powerpc/include/asm/asm-compat.h
ERROR: Dangerous link path was ignored : linux-6.16.1/tools/testing/selftests/powerpc/primitives/asm/asm-const.h : ../../../../../../arch/powerpc/include/asm/asm-const.h
ERROR: Dangerous link path was ignored : linux-6.16.1/tools/testing/selftests/powerpc/primitives/asm/extable.h : ../../../../../../arch/powerpc/include/asm/extable.h
ERROR: Dangerous link path was ignored : linux-6.16.1/tools/testing/selftests/powerpc/primitives/asm/feature-fixups.h : ../../../../../../arch/powerpc/include/asm/feature-fixups.h
ERROR: Dangerous link path was ignored : linux-6.16.1/tools/testing/selftests/powerpc/primitives/asm/ppc_asm.h : ../../../../../../arch/powerpc/include/asm/ppc_asm.h
ERROR: Dangerous link path was ignored : linux-6.16.1/tools/testing/selftests/powerpc/primitives/linux/wordpart.h : ../../../../../../include/linux/wordpart.h
ERROR: Dangerous link path was ignored : linux-6.16.1/tools/testing/selftests/powerpc/primitives/word-at-a-time.h : ../../../../../arch/powerpc/include/asm/word-at-a-time.h
ERROR: Dangerous link path was ignored : linux-6.16.1/tools/testing/selftests/powerpc/stringloops/memcmp_32.S : ../../../../../arch/powerpc/lib/memcmp_32.S
ERROR: Dangerous link path was ignored : linux-6.16.1/tools/testing/selftests/powerpc/stringloops/memcmp_64.S : ../../../../../arch/powerpc/lib/memcmp_64.S
ERROR: Dangerous link path was ignored : linux-6.16.1/tools/testing/selftests/powerpc/stringloops/strlen_32.S : ../../../../../arch/powerpc/lib/strlen_32.S
ERROR: Dangerous link path was ignored : linux-6.16.1/tools/testing/selftests/powerpc/vphn/asm/vphn.h : ../../../../../../arch/powerpc/include/asm/vphn.h
ERROR: Dangerous link path was ignored : linux-6.16.1/tools/testing/selftests/powerpc/vphn/vphn.c : ../../../../../arch/powerpc/platforms/pseries/vphn.c

Sub items Errors: 57

Archives with Errors: 1

Sub items Errors: 57</pre>

linuxPackages_6_1_hardened.ply
<pre>ERROR: Dangerous link path was ignored : linux-6.1.141/tools/testing/selftests/powerpc/copyloops/memcpy_power7.S : ../../../../../arch/powerpc/lib/memcpy_power7.S
ERROR: Dangerous link path was ignored : linux-6.1.141/tools/testing/selftests/powerpc/mce/vas-api.h : ../../../../../arch/powerpc/include/uapi/asm/vas-api.h
ERROR: Dangerous link path was ignored : linux-6.1.141/tools/testing/selftests/powerpc/nx-gzip/include/vas-api.h : ../../../../../../arch/powerpc/include/uapi/asm/vas-api.h
ERROR: Dangerous link path was ignored : linux-6.1.141/tools/testing/selftests/powerpc/primitives/asm/asm-compat.h : ../.././../../../../arch/powerpc/include/asm/asm-compat.h
ERROR: Dangerous link path was ignored : linux-6.1.141/tools/testing/selftests/powerpc/primitives/asm/asm-const.h : ../../../../../../arch/powerpc/include/asm/asm-const.h
ERROR: Dangerous link path was ignored : linux-6.1.141/tools/testing/selftests/powerpc/primitives/asm/extable.h : ../../../../../../arch/powerpc/include/asm/extable.h
ERROR: Dangerous link path was ignored : linux-6.1.141/tools/testing/selftests/powerpc/primitives/asm/feature-fixups.h : ../../../../../../arch/powerpc/include/asm/feature-fixups.h
ERROR: Dangerous link path was ignored : linux-6.1.141/tools/testing/selftests/powerpc/primitives/asm/ppc_asm.h : ../../../../../../arch/powerpc/include/asm/ppc_asm.h
ERROR: Dangerous link path was ignored : linux-6.1.141/tools/testing/selftests/powerpc/primitives/word-at-a-time.h : ../../../../../arch/powerpc/include/asm/word-at-a-time.h
ERROR: Dangerous link path was ignored : linux-6.1.141/tools/testing/selftests/powerpc/stringloops/memcmp_32.S : ../../../../../arch/powerpc/lib/memcmp_32.S
ERROR: Dangerous link path was ignored : linux-6.1.141/tools/testing/selftests/powerpc/stringloops/memcmp_64.S : ../../../../../arch/powerpc/lib/memcmp_64.S
ERROR: Dangerous link path was ignored : linux-6.1.141/tools/testing/selftests/powerpc/stringloops/strlen_32.S : ../../../../../arch/powerpc/lib/strlen_32.S
ERROR: Dangerous link path was ignored : linux-6.1.141/tools/testing/selftests/powerpc/vphn/asm/lppaca.h : ../../../../../../arch/powerpc/include/asm/lppaca.h
ERROR: Dangerous link path was ignored : linux-6.1.141/tools/testing/selftests/powerpc/vphn/vphn.c : ../../../../../arch/powerpc/platforms/pseries/vphn.c

Sub items Errors: 47

Archives with Errors: 1

Sub items Errors: 47</pre>

linuxKernel.packages.linux_6_6.ply
<pre>ERROR: Dangerous link path was ignored : linux-6.6.102/tools/testing/selftests/powerpc/copyloops/memcpy_power7.S : ../../../../../arch/powerpc/lib/memcpy_power7.S
ERROR: Dangerous link path was ignored : linux-6.6.102/tools/testing/selftests/powerpc/mce/vas-api.h : ../../../../../arch/powerpc/include/uapi/asm/vas-api.h
ERROR: Dangerous link path was ignored : linux-6.6.102/tools/testing/selftests/powerpc/nx-gzip/include/vas-api.h : ../../../../../../arch/powerpc/include/uapi/asm/vas-api.h
ERROR: Dangerous link path was ignored : linux-6.6.102/tools/testing/selftests/powerpc/primitives/asm/asm-compat.h : ../.././../../../../arch/powerpc/include/asm/asm-compat.h
ERROR: Dangerous link path was ignored : linux-6.6.102/tools/testing/selftests/powerpc/primitives/asm/asm-const.h : ../../../../../../arch/powerpc/include/asm/asm-const.h
ERROR: Dangerous link path was ignored : linux-6.6.102/tools/testing/selftests/powerpc/primitives/asm/extable.h : ../../../../../../arch/powerpc/include/asm/extable.h
ERROR: Dangerous link path was ignored : linux-6.6.102/tools/testing/selftests/powerpc/primitives/asm/feature-fixups.h : ../../../../../../arch/powerpc/include/asm/feature-fixups.h
ERROR: Dangerous link path was ignored : linux-6.6.102/tools/testing/selftests/powerpc/primitives/asm/ppc_asm.h : ../../../../../../arch/powerpc/include/asm/ppc_asm.h
ERROR: Dangerous link path was ignored : linux-6.6.102/tools/testing/selftests/powerpc/primitives/word-at-a-time.h : ../../../../../arch/powerpc/include/asm/word-at-a-time.h
ERROR: Dangerous link path was ignored : linux-6.6.102/tools/testing/selftests/powerpc/stringloops/memcmp_32.S : ../../../../../arch/powerpc/lib/memcmp_32.S
ERROR: Dangerous link path was ignored : linux-6.6.102/tools/testing/selftests/powerpc/stringloops/memcmp_64.S : ../../../../../arch/powerpc/lib/memcmp_64.S
ERROR: Dangerous link path was ignored : linux-6.6.102/tools/testing/selftests/powerpc/stringloops/strlen_32.S : ../../../../../arch/powerpc/lib/strlen_32.S
ERROR: Dangerous link path was ignored : linux-6.6.102/tools/testing/selftests/powerpc/vphn/asm/vphn.h : ../../../../../../arch/powerpc/include/asm/vphn.h
ERROR: Dangerous link path was ignored : linux-6.6.102/tools/testing/selftests/powerpc/vphn/vphn.c : ../../../../../arch/powerpc/platforms/pseries/vphn.c

Sub items Errors: 53

Archives with Errors: 1

Sub items Errors: 53</pre>

linuxPackages_6_6_hardened.ply
<pre>ERROR: Dangerous link path was ignored : linux-6.6.94/tools/testing/selftests/powerpc/copyloops/memcpy_power7.S : ../../../../../arch/powerpc/lib/memcpy_power7.S
ERROR: Dangerous link path was ignored : linux-6.6.94/tools/testing/selftests/powerpc/mce/vas-api.h : ../../../../../arch/powerpc/include/uapi/asm/vas-api.h
ERROR: Dangerous link path was ignored : linux-6.6.94/tools/testing/selftests/powerpc/nx-gzip/include/vas-api.h : ../../../../../../arch/powerpc/include/uapi/asm/vas-api.h
ERROR: Dangerous link path was ignored : linux-6.6.94/tools/testing/selftests/powerpc/primitives/asm/asm-compat.h : ../.././../../../../arch/powerpc/include/asm/asm-compat.h
ERROR: Dangerous link path was ignored : linux-6.6.94/tools/testing/selftests/powerpc/primitives/asm/asm-const.h : ../../../../../../arch/powerpc/include/asm/asm-const.h
ERROR: Dangerous link path was ignored : linux-6.6.94/tools/testing/selftests/powerpc/primitives/asm/extable.h : ../../../../../../arch/powerpc/include/asm/extable.h
ERROR: Dangerous link path was ignored : linux-6.6.94/tools/testing/selftests/powerpc/primitives/asm/feature-fixups.h : ../../../../../../arch/powerpc/include/asm/feature-fixups.h
ERROR: Dangerous link path was ignored : linux-6.6.94/tools/testing/selftests/powerpc/primitives/asm/ppc_asm.h : ../../../../../../arch/powerpc/include/asm/ppc_asm.h
ERROR: Dangerous link path was ignored : linux-6.6.94/tools/testing/selftests/powerpc/primitives/word-at-a-time.h : ../../../../../arch/powerpc/include/asm/word-at-a-time.h
ERROR: Dangerous link path was ignored : linux-6.6.94/tools/testing/selftests/powerpc/stringloops/memcmp_32.S : ../../../../../arch/powerpc/lib/memcmp_32.S
ERROR: Dangerous link path was ignored : linux-6.6.94/tools/testing/selftests/powerpc/stringloops/memcmp_64.S : ../../../../../arch/powerpc/lib/memcmp_64.S
ERROR: Dangerous link path was ignored : linux-6.6.94/tools/testing/selftests/powerpc/stringloops/strlen_32.S : ../../../../../arch/powerpc/lib/strlen_32.S
ERROR: Dangerous link path was ignored : linux-6.6.94/tools/testing/selftests/powerpc/vphn/asm/vphn.h : ../../../../../../arch/powerpc/include/asm/vphn.h
ERROR: Dangerous link path was ignored : linux-6.6.94/tools/testing/selftests/powerpc/vphn/vphn.c : ../../../../../arch/powerpc/platforms/pseries/vphn.c

Sub items Errors: 53

Archives with Errors: 1

Sub items Errors: 53</pre>

portmod
<pre>FAILED test/test_vfs.py::test_find_file - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
FAILED test/test_vfs.py::test_local_vfs - assert (None)
FAILED test/test_vfs.py::test_remove_vfs - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_prefix_cli.py::test_validate - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_prefix_cli.py::test_info[True] - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_prefix_cli.py::test_info[False] - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_prefix_cli.py::test_search - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_prefix_cli.py::test_use - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_prefix_cli.py::test_mirror - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_use.py::test_add_remove_global - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_use.py::test_disable_global - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_use.py::test_disable_reenable_global - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_use.py::test_add_remove_mod - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_use.py::test_add_remove_global_mod - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_use.py::test_disable_modflags - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_use.py::test_disable_global_on_modflags - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_use.py::test_disable_reenable_modflags - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_use.py::test_disable_reenable_global_modflags - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_use.py::test_texture_size_override - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
= 45 failed, 116 passed, 4 skipped, 11 deselected, 1 xfailed, 16 errors in 61.94s (0:01:01) =</pre>

python312Packages.datalad-next
<pre>    json_out["return_val"] = hook(**hook_input["kwargs"])
                             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/r3v4bhq9dgz39bin1wi164w5qzxzr0xq-python3.12-pyproject-hooks-1.2.0/lib/python3.12/site-packages/pyproject_hooks/_in_process/_in_process.py", line 143, in get_requires_for_build_wheel
    return hook(config_settings)
           ^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/5jkw5dxdv41mjmqgh7nn643hlby6w7vs-python3.12-setuptools-80.7.1/lib/python3.12/site-packages/setuptools/build_meta.py", line 331, in get_requires_for_build_wheel
    return self._get_build_requires(config_settings, requirements=[])
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/5jkw5dxdv41mjmqgh7nn643hlby6w7vs-python3.12-setuptools-80.7.1/lib/python3.12/site-packages/setuptools/build_meta.py", line 301, in _get_build_requires
    self.run_setup()
  File "/nix/store/5jkw5dxdv41mjmqgh7nn643hlby6w7vs-python3.12-setuptools-80.7.1/lib/python3.12/site-packages/setuptools/build_meta.py", line 512, in run_setup
    super().run_setup(setup_script=setup_script)
  File "/nix/store/5jkw5dxdv41mjmqgh7nn643hlby6w7vs-python3.12-setuptools-80.7.1/lib/python3.12/site-packages/setuptools/build_meta.py", line 317, in run_setup
    exec(code, locals())
  File "<string>", line 7, in <module>
  File "/build/source/_datalad_buildsupport/setup.py", line 16, in <module>
    from setuptools import Command, DistutilsOptionError
ImportError: cannot import name 'DistutilsOptionError' from 'setuptools' (/nix/store/5jkw5dxdv41mjmqgh7nn643hlby6w7vs-python3.12-setuptools-80.7.1/lib/python3.12/site-packages/setuptools/__init__.py)

ERROR Backend subprocess exited when trying to invoke get_requires_for_build_wheel</pre>

python313Packages.datalad-next
<pre>  File "/nix/store/v876mv91d99rryq08wldavpvfkk9mj41-python3.13-pyproject-hooks-1.2.0/lib/python3.13/site-packages/pyproject_hooks/_in_process/_in_process.py", line 143, in get_requires_for_build_wheel
    return hook(config_settings)
  File "/nix/store/jmwzwlfxngxjb7d15wdajh1ffl0bcjsn-python3.13-setuptools-80.7.1/lib/python3.13/site-packages/setuptools/build_meta.py", line 331, in get_requires_for_build_wheel
    return self._get_build_requires(config_settings, requirements=[])
           ~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/jmwzwlfxngxjb7d15wdajh1ffl0bcjsn-python3.13-setuptools-80.7.1/lib/python3.13/site-packages/setuptools/build_meta.py", line 301, in _get_build_requires
    self.run_setup()
    ~~~~~~~~~~~~~~^^
  File "/nix/store/jmwzwlfxngxjb7d15wdajh1ffl0bcjsn-python3.13-setuptools-80.7.1/lib/python3.13/site-packages/setuptools/build_meta.py", line 512, in run_setup
    super().run_setup(setup_script=setup_script)
    ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/jmwzwlfxngxjb7d15wdajh1ffl0bcjsn-python3.13-setuptools-80.7.1/lib/python3.13/site-packages/setuptools/build_meta.py", line 317, in run_setup
    exec(code, locals())
    ~~~~^^^^^^^^^^^^^^^^
  File "<string>", line 7, in <module>
  File "/build/source/_datalad_buildsupport/setup.py", line 16, in <module>
    from setuptools import Command, DistutilsOptionError
ImportError: cannot import name 'DistutilsOptionError' from 'setuptools' (/nix/store/jmwzwlfxngxjb7d15wdajh1ffl0bcjsn-python3.13-setuptools-80.7.1/lib/python3.13/site-packages/setuptools/__init__.py)

ERROR Backend subprocess exited when trying to invoke get_requires_for_build_wheel</pre>

---
### `aarch64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :x: 33 packages failed to build:

- datalad-gooey (python313Packages.datalad-gooey)
- datalad-gooey.dist (python313Packages.datalad-gooey.dist)
- jetbrains.idea-community-src
- jetbrains.pycharm-community (jetbrains.pycharm-community-src)
- kinect-audio-setup
- linuxKernel.packages.linux_5_10.ply
- linuxPackages_5_10_hardened.ply (linuxKernel.packages.linux_5_10_hardened.ply)
- linuxKernel.packages.linux_5_15.ply
- linuxPackages_5_15_hardened.ply (linuxKernel.packages.linux_5_15_hardened.ply)
- linuxKernel.packages.linux_5_4.ply
- linuxKernel.packages.linux_5_4.prl-tools
- linuxPackages_5_4_hardened.ply (linuxKernel.packages.linux_5_4_hardened.ply)
- linuxKernel.packages.linux_6_1.ply
- linuxPackages.ply (linuxKernel.packages.linux_6_12.ply)
- linuxPackages_hardened.ply (linuxPackages_6_12_hardened.ply)
- linuxKernel.packages.linux_6_15.ply
- linuxPackages_latest.ply (linuxKernel.packages.linux_6_16.ply)
- linuxPackages_6_1_hardened.ply (linuxKernel.packages.linux_6_1_hardened.ply)
- linuxKernel.packages.linux_6_6.ply
- linuxPackages_6_6_hardened.ply (linuxKernel.packages.linux_6_6_hardened.ply)
- linuxPackages_latest-libre.ply (linuxKernel.packages.linux_latest_libre.ply)
- linuxPackages_latest-libre.prl-tools (linuxKernel.packages.linux_latest_libre.prl-tools)
- linuxPackages-libre.prl-tools (linuxKernel.packages.linux_libre.prl-tools)
- portmod
- portmod.dist
- python312Packages.datalad-gooey
- python312Packages.datalad-gooey.dist
- python312Packages.datalad-next
- python312Packages.datalad-next.dist
- python313Packages.datalad-next
- python313Packages.datalad-next.dist
- yandex-music
- zdoom

  :white_check_mark: 92 packages built:

- binwalk
- bitwuzla
- bottles
- bottles-unwrapped
- datalad (python313Packages.datalad)
- datalad.dist (python313Packages.datalad.dist)
- dsq
- dtrx
- dtrx.dist
- eaglemode
- far2l
- figma-linux
- ghidra-extensions.ghidraninja-ghidra-scripts
- hostsblock
- kcc
- kcc.dist
- kissat
- kissat.dev
- kissat.lib
- libsForQt5.ark (plasma5Packages.ark)
- libsForQt5.ark.dev (plasma5Packages.ark.dev)
- linuxKernel.packages.linux_5_10.prl-tools
- linuxPackages_5_10_hardened.prl-tools (linuxKernel.packages.linux_5_10_hardened.prl-tools)
- linuxKernel.packages.linux_5_15.prl-tools
- linuxPackages_5_15_hardened.prl-tools (linuxKernel.packages.linux_5_15_hardened.prl-tools)
- linuxKernel.packages.linux_6_1.prl-tools
- linuxPackages.prl-tools (linuxKernel.packages.linux_6_12.prl-tools)
- linuxPackages_hardened.prl-tools (linuxPackages_6_12_hardened.prl-tools)
- linuxKernel.packages.linux_6_15.prl-tools
- linuxPackages_latest.prl-tools (linuxKernel.packages.linux_6_16.prl-tools)
- linuxPackages_6_1_hardened.prl-tools (linuxKernel.packages.linux_6_1_hardened.prl-tools)
- linuxKernel.packages.linux_6_6.prl-tools
- linuxPackages_6_6_hardened.prl-tools (linuxKernel.packages.linux_6_6_hardened.prl-tools)
- linuxPackages-libre.ply (linuxKernel.packages.linux_libre.ply)
- linuxPackages_lqx.ply (linuxKernel.packages.linux_lqx.ply)
- linuxPackages_xanmod.ply (linuxKernel.packages.linux_xanmod.ply)
- linuxPackages_xanmod_latest.ply (linuxKernel.packages.linux_xanmod_latest.ply, linuxPackages_xanmod_stable.ply)
- linuxPackages_zen.ply (linuxKernel.packages.linux_zen.ply)
- mcomix
- mcomix.dist
- nixpkgs-manual
- p7zip
- p7zip-rar
- p7zip-rar.doc
- p7zip-rar.lib
- p7zip-rar.man
- p7zip.doc
- p7zip.lib
- p7zip.man
- patool (python313Packages.patool)
- patool.dist (python313Packages.patool.dist)
- python312Packages.datalad
- python312Packages.datalad.dist
- python312Packages.extractcode
- python312Packages.extractcode-7z
- python312Packages.extractcode-7z.dist
- python312Packages.extractcode.dist
- python312Packages.heudiconv
- python312Packages.heudiconv.dist
- python312Packages.patool
- python312Packages.patool.dist
- python312Packages.pyunpack
- python312Packages.pyunpack.dist
- python312Packages.scancode-toolkit
- python312Packages.scancode-toolkit.dist
- python313Packages.extractcode
- python313Packages.extractcode-7z
- python313Packages.extractcode-7z.dist
- python313Packages.extractcode.dist
- python313Packages.pyunpack
- python313Packages.pyunpack.dist
- python313Packages.scancode-toolkit
- python313Packages.scancode-toolkit.dist
- r2mod_cli
- rarcrack
- rounded-mgenplus
- sabnzbd
- shanggu-fonts
- shanggu-fonts.mono
- shanggu-fonts.round
- shanggu-fonts.sans
- shanggu-fonts.serif
- skyscraper
- unblob
- unblob.dist
- wargus
- warzone2100
- win-spice
- winetricks
- woeusb-ng
- woeusb-ng.dist
- xarchiver

---

Error logs: `aarch64-linux`

linuxKernel.packages.linux_5_10.ply
<pre>ERROR: Dangerous link path was ignored : linux-5.10.240/tools/testing/selftests/powerpc/copyloops/copyuser_power7.S : ../../../../../arch/powerpc/lib/copyuser_power7.S
ERROR: Dangerous link path was ignored : linux-5.10.240/tools/testing/selftests/powerpc/copyloops/memcpy_64.S : ../../../../../arch/powerpc/lib/memcpy_64.S
ERROR: Dangerous link path was ignored : linux-5.10.240/tools/testing/selftests/powerpc/copyloops/memcpy_power7.S : ../../../../../arch/powerpc/lib/memcpy_power7.S
ERROR: Dangerous link path was ignored : linux-5.10.240/tools/testing/selftests/powerpc/nx-gzip/include/vas-api.h : ../../../../../../arch/powerpc/include/uapi/asm/vas-api.h
ERROR: Dangerous link path was ignored : linux-5.10.240/tools/testing/selftests/powerpc/primitives/asm/asm-compat.h : ../.././../../../../arch/powerpc/include/asm/asm-compat.h
ERROR: Dangerous link path was ignored : linux-5.10.240/tools/testing/selftests/powerpc/primitives/asm/asm-const.h : ../../../../../../arch/powerpc/include/asm/asm-const.h
ERROR: Dangerous link path was ignored : linux-5.10.240/tools/testing/selftests/powerpc/primitives/asm/feature-fixups.h : ../../../../../../arch/powerpc/include/asm/feature-fixups.h
ERROR: Dangerous link path was ignored : linux-5.10.240/tools/testing/selftests/powerpc/primitives/asm/ppc_asm.h : ../../../../../../arch/powerpc/include/asm/ppc_asm.h
ERROR: Dangerous link path was ignored : linux-5.10.240/tools/testing/selftests/powerpc/primitives/word-at-a-time.h : ../../../../../arch/powerpc/include/asm/word-at-a-time.h
ERROR: Dangerous link path was ignored : linux-5.10.240/tools/testing/selftests/powerpc/stringloops/memcmp_32.S : ../../../../../arch/powerpc/lib/memcmp_32.S
ERROR: Dangerous link path was ignored : linux-5.10.240/tools/testing/selftests/powerpc/stringloops/memcmp_64.S : ../../../../../arch/powerpc/lib/memcmp_64.S
ERROR: Dangerous link path was ignored : linux-5.10.240/tools/testing/selftests/powerpc/stringloops/strlen_32.S : ../../../../../arch/powerpc/lib/strlen_32.S
ERROR: Dangerous link path was ignored : linux-5.10.240/tools/testing/selftests/powerpc/vphn/asm/lppaca.h : ../../../../../../arch/powerpc/include/asm/lppaca.h
ERROR: Dangerous link path was ignored : linux-5.10.240/tools/testing/selftests/powerpc/vphn/vphn.c : ../../../../../arch/powerpc/platforms/pseries/vphn.c

Sub items Errors: 31

Archives with Errors: 1

Sub items Errors: 31</pre>

linuxPackages_5_10_hardened.ply
<pre>ERROR: Dangerous link path was ignored : linux-5.10.238/tools/testing/selftests/powerpc/copyloops/copyuser_power7.S : ../../../../../arch/powerpc/lib/copyuser_power7.S
ERROR: Dangerous link path was ignored : linux-5.10.238/tools/testing/selftests/powerpc/copyloops/memcpy_64.S : ../../../../../arch/powerpc/lib/memcpy_64.S
ERROR: Dangerous link path was ignored : linux-5.10.238/tools/testing/selftests/powerpc/copyloops/memcpy_power7.S : ../../../../../arch/powerpc/lib/memcpy_power7.S
ERROR: Dangerous link path was ignored : linux-5.10.238/tools/testing/selftests/powerpc/nx-gzip/include/vas-api.h : ../../../../../../arch/powerpc/include/uapi/asm/vas-api.h
ERROR: Dangerous link path was ignored : linux-5.10.238/tools/testing/selftests/powerpc/primitives/asm/asm-compat.h : ../.././../../../../arch/powerpc/include/asm/asm-compat.h
ERROR: Dangerous link path was ignored : linux-5.10.238/tools/testing/selftests/powerpc/primitives/asm/asm-const.h : ../../../../../../arch/powerpc/include/asm/asm-const.h
ERROR: Dangerous link path was ignored : linux-5.10.238/tools/testing/selftests/powerpc/primitives/asm/feature-fixups.h : ../../../../../../arch/powerpc/include/asm/feature-fixups.h
ERROR: Dangerous link path was ignored : linux-5.10.238/tools/testing/selftests/powerpc/primitives/asm/ppc_asm.h : ../../../../../../arch/powerpc/include/asm/ppc_asm.h
ERROR: Dangerous link path was ignored : linux-5.10.238/tools/testing/selftests/powerpc/primitives/word-at-a-time.h : ../../../../../arch/powerpc/include/asm/word-at-a-time.h
ERROR: Dangerous link path was ignored : linux-5.10.238/tools/testing/selftests/powerpc/stringloops/memcmp_32.S : ../../../../../arch/powerpc/lib/memcmp_32.S
ERROR: Dangerous link path was ignored : linux-5.10.238/tools/testing/selftests/powerpc/stringloops/memcmp_64.S : ../../../../../arch/powerpc/lib/memcmp_64.S
ERROR: Dangerous link path was ignored : linux-5.10.238/tools/testing/selftests/powerpc/stringloops/strlen_32.S : ../../../../../arch/powerpc/lib/strlen_32.S
ERROR: Dangerous link path was ignored : linux-5.10.238/tools/testing/selftests/powerpc/vphn/asm/lppaca.h : ../../../../../../arch/powerpc/include/asm/lppaca.h
ERROR: Dangerous link path was ignored : linux-5.10.238/tools/testing/selftests/powerpc/vphn/vphn.c : ../../../../../arch/powerpc/platforms/pseries/vphn.c

Sub items Errors: 31

Archives with Errors: 1

Sub items Errors: 31</pre>

linuxKernel.packages.linux_5_15.ply
<pre>ERROR: Dangerous link path was ignored : linux-5.15.189/tools/testing/selftests/powerpc/copyloops/memcpy_64.S : ../../../../../arch/powerpc/lib/memcpy_64.S
ERROR: Dangerous link path was ignored : linux-5.15.189/tools/testing/selftests/powerpc/copyloops/memcpy_power7.S : ../../../../../arch/powerpc/lib/memcpy_power7.S
ERROR: Dangerous link path was ignored : linux-5.15.189/tools/testing/selftests/powerpc/nx-gzip/include/vas-api.h : ../../../../../../arch/powerpc/include/uapi/asm/vas-api.h
ERROR: Dangerous link path was ignored : linux-5.15.189/tools/testing/selftests/powerpc/primitives/asm/asm-compat.h : ../.././../../../../arch/powerpc/include/asm/asm-compat.h
ERROR: Dangerous link path was ignored : linux-5.15.189/tools/testing/selftests/powerpc/primitives/asm/asm-const.h : ../../../../../../arch/powerpc/include/asm/asm-const.h
ERROR: Dangerous link path was ignored : linux-5.15.189/tools/testing/selftests/powerpc/primitives/asm/extable.h : ../../../../../../arch/powerpc/include/asm/extable.h
ERROR: Dangerous link path was ignored : linux-5.15.189/tools/testing/selftests/powerpc/primitives/asm/feature-fixups.h : ../../../../../../arch/powerpc/include/asm/feature-fixups.h
ERROR: Dangerous link path was ignored : linux-5.15.189/tools/testing/selftests/powerpc/primitives/asm/ppc_asm.h : ../../../../../../arch/powerpc/include/asm/ppc_asm.h
ERROR: Dangerous link path was ignored : linux-5.15.189/tools/testing/selftests/powerpc/primitives/word-at-a-time.h : ../../../../../arch/powerpc/include/asm/word-at-a-time.h
ERROR: Dangerous link path was ignored : linux-5.15.189/tools/testing/selftests/powerpc/stringloops/memcmp_32.S : ../../../../../arch/powerpc/lib/memcmp_32.S
ERROR: Dangerous link path was ignored : linux-5.15.189/tools/testing/selftests/powerpc/stringloops/memcmp_64.S : ../../../../../arch/powerpc/lib/memcmp_64.S
ERROR: Dangerous link path was ignored : linux-5.15.189/tools/testing/selftests/powerpc/stringloops/strlen_32.S : ../../../../../arch/powerpc/lib/strlen_32.S
ERROR: Dangerous link path was ignored : linux-5.15.189/tools/testing/selftests/powerpc/vphn/asm/lppaca.h : ../../../../../../arch/powerpc/include/asm/lppaca.h
ERROR: Dangerous link path was ignored : linux-5.15.189/tools/testing/selftests/powerpc/vphn/vphn.c : ../../../../../arch/powerpc/platforms/pseries/vphn.c

Sub items Errors: 31

Archives with Errors: 1

Sub items Errors: 31</pre>

linuxPackages_5_15_hardened.ply
<pre>ERROR: Dangerous link path was ignored : linux-5.15.185/tools/testing/selftests/powerpc/copyloops/memcpy_64.S : ../../../../../arch/powerpc/lib/memcpy_64.S
ERROR: Dangerous link path was ignored : linux-5.15.185/tools/testing/selftests/powerpc/copyloops/memcpy_power7.S : ../../../../../arch/powerpc/lib/memcpy_power7.S
ERROR: Dangerous link path was ignored : linux-5.15.185/tools/testing/selftests/powerpc/nx-gzip/include/vas-api.h : ../../../../../../arch/powerpc/include/uapi/asm/vas-api.h
ERROR: Dangerous link path was ignored : linux-5.15.185/tools/testing/selftests/powerpc/primitives/asm/asm-compat.h : ../.././../../../../arch/powerpc/include/asm/asm-compat.h
ERROR: Dangerous link path was ignored : linux-5.15.185/tools/testing/selftests/powerpc/primitives/asm/asm-const.h : ../../../../../../arch/powerpc/include/asm/asm-const.h
ERROR: Dangerous link path was ignored : linux-5.15.185/tools/testing/selftests/powerpc/primitives/asm/extable.h : ../../../../../../arch/powerpc/include/asm/extable.h
ERROR: Dangerous link path was ignored : linux-5.15.185/tools/testing/selftests/powerpc/primitives/asm/feature-fixups.h : ../../../../../../arch/powerpc/include/asm/feature-fixups.h
ERROR: Dangerous link path was ignored : linux-5.15.185/tools/testing/selftests/powerpc/primitives/asm/ppc_asm.h : ../../../../../../arch/powerpc/include/asm/ppc_asm.h
ERROR: Dangerous link path was ignored : linux-5.15.185/tools/testing/selftests/powerpc/primitives/word-at-a-time.h : ../../../../../arch/powerpc/include/asm/word-at-a-time.h
ERROR: Dangerous link path was ignored : linux-5.15.185/tools/testing/selftests/powerpc/stringloops/memcmp_32.S : ../../../../../arch/powerpc/lib/memcmp_32.S
ERROR: Dangerous link path was ignored : linux-5.15.185/tools/testing/selftests/powerpc/stringloops/memcmp_64.S : ../../../../../arch/powerpc/lib/memcmp_64.S
ERROR: Dangerous link path was ignored : linux-5.15.185/tools/testing/selftests/powerpc/stringloops/strlen_32.S : ../../../../../arch/powerpc/lib/strlen_32.S
ERROR: Dangerous link path was ignored : linux-5.15.185/tools/testing/selftests/powerpc/vphn/asm/lppaca.h : ../../../../../../arch/powerpc/include/asm/lppaca.h
ERROR: Dangerous link path was ignored : linux-5.15.185/tools/testing/selftests/powerpc/vphn/vphn.c : ../../../../../arch/powerpc/platforms/pseries/vphn.c

Sub items Errors: 31

Archives with Errors: 1

Sub items Errors: 31</pre>

linuxKernel.packages.linux_5_4.ply
<pre>ERROR: Dangerous link path was ignored : linux-5.4.296/tools/testing/selftests/powerpc/copyloops/copyuser_power7.S : ../../../../../arch/powerpc/lib/copyuser_power7.S
ERROR: Dangerous link path was ignored : linux-5.4.296/tools/testing/selftests/powerpc/copyloops/memcpy_64.S : ../../../../../arch/powerpc/lib/memcpy_64.S
ERROR: Dangerous link path was ignored : linux-5.4.296/tools/testing/selftests/powerpc/copyloops/memcpy_mcsafe_64.S : ../../../../../arch/powerpc/lib/memcpy_mcsafe_64.S
ERROR: Dangerous link path was ignored : linux-5.4.296/tools/testing/selftests/powerpc/copyloops/memcpy_power7.S : ../../../../../arch/powerpc/lib/memcpy_power7.S
ERROR: Dangerous link path was ignored : linux-5.4.296/tools/testing/selftests/powerpc/primitives/asm/asm-compat.h : ../.././../../../../arch/powerpc/include/asm/asm-compat.h
ERROR: Dangerous link path was ignored : linux-5.4.296/tools/testing/selftests/powerpc/primitives/asm/asm-const.h : ../../../../../../arch/powerpc/include/asm/asm-const.h
ERROR: Dangerous link path was ignored : linux-5.4.296/tools/testing/selftests/powerpc/primitives/asm/feature-fixups.h : ../../../../../../arch/powerpc/include/asm/feature-fixups.h
ERROR: Dangerous link path was ignored : linux-5.4.296/tools/testing/selftests/powerpc/primitives/asm/ppc_asm.h : ../../../../../../arch/powerpc/include/asm/ppc_asm.h
ERROR: Dangerous link path was ignored : linux-5.4.296/tools/testing/selftests/powerpc/primitives/word-at-a-time.h : ../../../../../arch/powerpc/include/asm/word-at-a-time.h
ERROR: Dangerous link path was ignored : linux-5.4.296/tools/testing/selftests/powerpc/stringloops/memcmp_32.S : ../../../../../arch/powerpc/lib/memcmp_32.S
ERROR: Dangerous link path was ignored : linux-5.4.296/tools/testing/selftests/powerpc/stringloops/memcmp_64.S : ../../../../../arch/powerpc/lib/memcmp_64.S
ERROR: Dangerous link path was ignored : linux-5.4.296/tools/testing/selftests/powerpc/stringloops/strlen_32.S : ../../../../../arch/powerpc/lib/strlen_32.S
ERROR: Dangerous link path was ignored : linux-5.4.296/tools/testing/selftests/powerpc/vphn/asm/lppaca.h : ../../../../../../arch/powerpc/include/asm/lppaca.h
ERROR: Dangerous link path was ignored : linux-5.4.296/tools/testing/selftests/powerpc/vphn/vphn.c : ../../../../../arch/powerpc/platforms/pseries/vphn.c

Sub items Errors: 30

Archives with Errors: 1

Sub items Errors: 30</pre>

linuxPackages_5_4_hardened.ply
<pre>ERROR: Dangerous link path was ignored : linux-5.4.294/tools/testing/selftests/powerpc/copyloops/copyuser_power7.S : ../../../../../arch/powerpc/lib/copyuser_power7.S
ERROR: Dangerous link path was ignored : linux-5.4.294/tools/testing/selftests/powerpc/copyloops/memcpy_64.S : ../../../../../arch/powerpc/lib/memcpy_64.S
ERROR: Dangerous link path was ignored : linux-5.4.294/tools/testing/selftests/powerpc/copyloops/memcpy_mcsafe_64.S : ../../../../../arch/powerpc/lib/memcpy_mcsafe_64.S
ERROR: Dangerous link path was ignored : linux-5.4.294/tools/testing/selftests/powerpc/copyloops/memcpy_power7.S : ../../../../../arch/powerpc/lib/memcpy_power7.S
ERROR: Dangerous link path was ignored : linux-5.4.294/tools/testing/selftests/powerpc/primitives/asm/asm-compat.h : ../.././../../../../arch/powerpc/include/asm/asm-compat.h
ERROR: Dangerous link path was ignored : linux-5.4.294/tools/testing/selftests/powerpc/primitives/asm/asm-const.h : ../../../../../../arch/powerpc/include/asm/asm-const.h
ERROR: Dangerous link path was ignored : linux-5.4.294/tools/testing/selftests/powerpc/primitives/asm/feature-fixups.h : ../../../../../../arch/powerpc/include/asm/feature-fixups.h
ERROR: Dangerous link path was ignored : linux-5.4.294/tools/testing/selftests/powerpc/primitives/asm/ppc_asm.h : ../../../../../../arch/powerpc/include/asm/ppc_asm.h
ERROR: Dangerous link path was ignored : linux-5.4.294/tools/testing/selftests/powerpc/primitives/word-at-a-time.h : ../../../../../arch/powerpc/include/asm/word-at-a-time.h
ERROR: Dangerous link path was ignored : linux-5.4.294/tools/testing/selftests/powerpc/stringloops/memcmp_32.S : ../../../../../arch/powerpc/lib/memcmp_32.S
ERROR: Dangerous link path was ignored : linux-5.4.294/tools/testing/selftests/powerpc/stringloops/memcmp_64.S : ../../../../../arch/powerpc/lib/memcmp_64.S
ERROR: Dangerous link path was ignored : linux-5.4.294/tools/testing/selftests/powerpc/stringloops/strlen_32.S : ../../../../../arch/powerpc/lib/strlen_32.S
ERROR: Dangerous link path was ignored : linux-5.4.294/tools/testing/selftests/powerpc/vphn/asm/lppaca.h : ../../../../../../arch/powerpc/include/asm/lppaca.h
ERROR: Dangerous link path was ignored : linux-5.4.294/tools/testing/selftests/powerpc/vphn/vphn.c : ../../../../../arch/powerpc/platforms/pseries/vphn.c

Sub items Errors: 30

Archives with Errors: 1

Sub items Errors: 30</pre>

linuxKernel.packages.linux_6_1.ply
<pre>ERROR: Dangerous link path was ignored : linux-6.1.148/tools/testing/selftests/powerpc/copyloops/memcpy_power7.S : ../../../../../arch/powerpc/lib/memcpy_power7.S
ERROR: Dangerous link path was ignored : linux-6.1.148/tools/testing/selftests/powerpc/mce/vas-api.h : ../../../../../arch/powerpc/include/uapi/asm/vas-api.h
ERROR: Dangerous link path was ignored : linux-6.1.148/tools/testing/selftests/powerpc/nx-gzip/include/vas-api.h : ../../../../../../arch/powerpc/include/uapi/asm/vas-api.h
ERROR: Dangerous link path was ignored : linux-6.1.148/tools/testing/selftests/powerpc/primitives/asm/asm-compat.h : ../.././../../../../arch/powerpc/include/asm/asm-compat.h
ERROR: Dangerous link path was ignored : linux-6.1.148/tools/testing/selftests/powerpc/primitives/asm/asm-const.h : ../../../../../../arch/powerpc/include/asm/asm-const.h
ERROR: Dangerous link path was ignored : linux-6.1.148/tools/testing/selftests/powerpc/primitives/asm/extable.h : ../../../../../../arch/powerpc/include/asm/extable.h
ERROR: Dangerous link path was ignored : linux-6.1.148/tools/testing/selftests/powerpc/primitives/asm/feature-fixups.h : ../../../../../../arch/powerpc/include/asm/feature-fixups.h
ERROR: Dangerous link path was ignored : linux-6.1.148/tools/testing/selftests/powerpc/primitives/asm/ppc_asm.h : ../../../../../../arch/powerpc/include/asm/ppc_asm.h
ERROR: Dangerous link path was ignored : linux-6.1.148/tools/testing/selftests/powerpc/primitives/word-at-a-time.h : ../../../../../arch/powerpc/include/asm/word-at-a-time.h
ERROR: Dangerous link path was ignored : linux-6.1.148/tools/testing/selftests/powerpc/stringloops/memcmp_32.S : ../../../../../arch/powerpc/lib/memcmp_32.S
ERROR: Dangerous link path was ignored : linux-6.1.148/tools/testing/selftests/powerpc/stringloops/memcmp_64.S : ../../../../../arch/powerpc/lib/memcmp_64.S
ERROR: Dangerous link path was ignored : linux-6.1.148/tools/testing/selftests/powerpc/stringloops/strlen_32.S : ../../../../../arch/powerpc/lib/strlen_32.S
ERROR: Dangerous link path was ignored : linux-6.1.148/tools/testing/selftests/powerpc/vphn/asm/lppaca.h : ../../../../../../arch/powerpc/include/asm/lppaca.h
ERROR: Dangerous link path was ignored : linux-6.1.148/tools/testing/selftests/powerpc/vphn/vphn.c : ../../../../../arch/powerpc/platforms/pseries/vphn.c

Sub items Errors: 47

Archives with Errors: 1

Sub items Errors: 47</pre>

linuxPackages.ply
<pre>ERROR: Dangerous link path was ignored : linux-6.12.42/tools/testing/selftests/powerpc/mce/vas-api.h : ../../../../../arch/powerpc/include/uapi/asm/vas-api.h
ERROR: Dangerous link path was ignored : linux-6.12.42/tools/testing/selftests/powerpc/nx-gzip/include/vas-api.h : ../../../../../../arch/powerpc/include/uapi/asm/vas-api.h
ERROR: Dangerous link path was ignored : linux-6.12.42/tools/testing/selftests/powerpc/primitives/asm/asm-compat.h : ../.././../../../../arch/powerpc/include/asm/asm-compat.h
ERROR: Dangerous link path was ignored : linux-6.12.42/tools/testing/selftests/powerpc/primitives/asm/asm-const.h : ../../../../../../arch/powerpc/include/asm/asm-const.h
ERROR: Dangerous link path was ignored : linux-6.12.42/tools/testing/selftests/powerpc/primitives/asm/extable.h : ../../../../../../arch/powerpc/include/asm/extable.h
ERROR: Dangerous link path was ignored : linux-6.12.42/tools/testing/selftests/powerpc/primitives/asm/feature-fixups.h : ../../../../../../arch/powerpc/include/asm/feature-fixups.h
ERROR: Dangerous link path was ignored : linux-6.12.42/tools/testing/selftests/powerpc/primitives/asm/ppc_asm.h : ../../../../../../arch/powerpc/include/asm/ppc_asm.h
ERROR: Dangerous link path was ignored : linux-6.12.42/tools/testing/selftests/powerpc/primitives/linux/wordpart.h : ../../../../../../include/linux/wordpart.h
ERROR: Dangerous link path was ignored : linux-6.12.42/tools/testing/selftests/powerpc/primitives/word-at-a-time.h : ../../../../../arch/powerpc/include/asm/word-at-a-time.h
ERROR: Dangerous link path was ignored : linux-6.12.42/tools/testing/selftests/powerpc/stringloops/memcmp_32.S : ../../../../../arch/powerpc/lib/memcmp_32.S
ERROR: Dangerous link path was ignored : linux-6.12.42/tools/testing/selftests/powerpc/stringloops/memcmp_64.S : ../../../../../arch/powerpc/lib/memcmp_64.S
ERROR: Dangerous link path was ignored : linux-6.12.42/tools/testing/selftests/powerpc/stringloops/strlen_32.S : ../../../../../arch/powerpc/lib/strlen_32.S
ERROR: Dangerous link path was ignored : linux-6.12.42/tools/testing/selftests/powerpc/vphn/asm/vphn.h : ../../../../../../arch/powerpc/include/asm/vphn.h
ERROR: Dangerous link path was ignored : linux-6.12.42/tools/testing/selftests/powerpc/vphn/vphn.c : ../../../../../arch/powerpc/platforms/pseries/vphn.c

Sub items Errors: 41

Archives with Errors: 1

Sub items Errors: 41</pre>

linuxPackages_hardened.ply
<pre>ERROR: Dangerous link path was ignored : linux-6.12.34/tools/testing/selftests/powerpc/mce/vas-api.h : ../../../../../arch/powerpc/include/uapi/asm/vas-api.h
ERROR: Dangerous link path was ignored : linux-6.12.34/tools/testing/selftests/powerpc/nx-gzip/include/vas-api.h : ../../../../../../arch/powerpc/include/uapi/asm/vas-api.h
ERROR: Dangerous link path was ignored : linux-6.12.34/tools/testing/selftests/powerpc/primitives/asm/asm-compat.h : ../.././../../../../arch/powerpc/include/asm/asm-compat.h
ERROR: Dangerous link path was ignored : linux-6.12.34/tools/testing/selftests/powerpc/primitives/asm/asm-const.h : ../../../../../../arch/powerpc/include/asm/asm-const.h
ERROR: Dangerous link path was ignored : linux-6.12.34/tools/testing/selftests/powerpc/primitives/asm/extable.h : ../../../../../../arch/powerpc/include/asm/extable.h
ERROR: Dangerous link path was ignored : linux-6.12.34/tools/testing/selftests/powerpc/primitives/asm/feature-fixups.h : ../../../../../../arch/powerpc/include/asm/feature-fixups.h
ERROR: Dangerous link path was ignored : linux-6.12.34/tools/testing/selftests/powerpc/primitives/asm/ppc_asm.h : ../../../../../../arch/powerpc/include/asm/ppc_asm.h
ERROR: Dangerous link path was ignored : linux-6.12.34/tools/testing/selftests/powerpc/primitives/linux/wordpart.h : ../../../../../../include/linux/wordpart.h
ERROR: Dangerous link path was ignored : linux-6.12.34/tools/testing/selftests/powerpc/primitives/word-at-a-time.h : ../../../../../arch/powerpc/include/asm/word-at-a-time.h
ERROR: Dangerous link path was ignored : linux-6.12.34/tools/testing/selftests/powerpc/stringloops/memcmp_32.S : ../../../../../arch/powerpc/lib/memcmp_32.S
ERROR: Dangerous link path was ignored : linux-6.12.34/tools/testing/selftests/powerpc/stringloops/memcmp_64.S : ../../../../../arch/powerpc/lib/memcmp_64.S
ERROR: Dangerous link path was ignored : linux-6.12.34/tools/testing/selftests/powerpc/stringloops/strlen_32.S : ../../../../../arch/powerpc/lib/strlen_32.S
ERROR: Dangerous link path was ignored : linux-6.12.34/tools/testing/selftests/powerpc/vphn/asm/vphn.h : ../../../../../../arch/powerpc/include/asm/vphn.h
ERROR: Dangerous link path was ignored : linux-6.12.34/tools/testing/selftests/powerpc/vphn/vphn.c : ../../../../../arch/powerpc/platforms/pseries/vphn.c

Sub items Errors: 41

Archives with Errors: 1

Sub items Errors: 41</pre>

linuxKernel.packages.linux_6_15.ply
<pre>ERROR: Dangerous link path was ignored : linux-6.15.10/tools/testing/selftests/powerpc/mce/vas-api.h : ../../../../../arch/powerpc/include/uapi/asm/vas-api.h
ERROR: Dangerous link path was ignored : linux-6.15.10/tools/testing/selftests/powerpc/nx-gzip/include/vas-api.h : ../../../../../../arch/powerpc/include/uapi/asm/vas-api.h
ERROR: Dangerous link path was ignored : linux-6.15.10/tools/testing/selftests/powerpc/primitives/asm/asm-compat.h : ../.././../../../../arch/powerpc/include/asm/asm-compat.h
ERROR: Dangerous link path was ignored : linux-6.15.10/tools/testing/selftests/powerpc/primitives/asm/asm-const.h : ../../../../../../arch/powerpc/include/asm/asm-const.h
ERROR: Dangerous link path was ignored : linux-6.15.10/tools/testing/selftests/powerpc/primitives/asm/extable.h : ../../../../../../arch/powerpc/include/asm/extable.h
ERROR: Dangerous link path was ignored : linux-6.15.10/tools/testing/selftests/powerpc/primitives/asm/feature-fixups.h : ../../../../../../arch/powerpc/include/asm/feature-fixups.h
ERROR: Dangerous link path was ignored : linux-6.15.10/tools/testing/selftests/powerpc/primitives/asm/ppc_asm.h : ../../../../../../arch/powerpc/include/asm/ppc_asm.h
ERROR: Dangerous link path was ignored : linux-6.15.10/tools/testing/selftests/powerpc/primitives/linux/wordpart.h : ../../../../../../include/linux/wordpart.h
ERROR: Dangerous link path was ignored : linux-6.15.10/tools/testing/selftests/powerpc/primitives/word-at-a-time.h : ../../../../../arch/powerpc/include/asm/word-at-a-time.h
ERROR: Dangerous link path was ignored : linux-6.15.10/tools/testing/selftests/powerpc/stringloops/memcmp_32.S : ../../../../../arch/powerpc/lib/memcmp_32.S
ERROR: Dangerous link path was ignored : linux-6.15.10/tools/testing/selftests/powerpc/stringloops/memcmp_64.S : ../../../../../arch/powerpc/lib/memcmp_64.S
ERROR: Dangerous link path was ignored : linux-6.15.10/tools/testing/selftests/powerpc/stringloops/strlen_32.S : ../../../../../arch/powerpc/lib/strlen_32.S
ERROR: Dangerous link path was ignored : linux-6.15.10/tools/testing/selftests/powerpc/vphn/asm/vphn.h : ../../../../../../arch/powerpc/include/asm/vphn.h
ERROR: Dangerous link path was ignored : linux-6.15.10/tools/testing/selftests/powerpc/vphn/vphn.c : ../../../../../arch/powerpc/platforms/pseries/vphn.c

Sub items Errors: 57

Archives with Errors: 1

Sub items Errors: 57</pre>

linuxPackages_latest.ply
<pre>ERROR: Dangerous link path was ignored : linux-6.16.1/tools/testing/selftests/powerpc/mce/vas-api.h : ../../../../../arch/powerpc/include/uapi/asm/vas-api.h
ERROR: Dangerous link path was ignored : linux-6.16.1/tools/testing/selftests/powerpc/nx-gzip/include/vas-api.h : ../../../../../../arch/powerpc/include/uapi/asm/vas-api.h
ERROR: Dangerous link path was ignored : linux-6.16.1/tools/testing/selftests/powerpc/primitives/asm/asm-compat.h : ../.././../../../../arch/powerpc/include/asm/asm-compat.h
ERROR: Dangerous link path was ignored : linux-6.16.1/tools/testing/selftests/powerpc/primitives/asm/asm-const.h : ../../../../../../arch/powerpc/include/asm/asm-const.h
ERROR: Dangerous link path was ignored : linux-6.16.1/tools/testing/selftests/powerpc/primitives/asm/extable.h : ../../../../../../arch/powerpc/include/asm/extable.h
ERROR: Dangerous link path was ignored : linux-6.16.1/tools/testing/selftests/powerpc/primitives/asm/feature-fixups.h : ../../../../../../arch/powerpc/include/asm/feature-fixups.h
ERROR: Dangerous link path was ignored : linux-6.16.1/tools/testing/selftests/powerpc/primitives/asm/ppc_asm.h : ../../../../../../arch/powerpc/include/asm/ppc_asm.h
ERROR: Dangerous link path was ignored : linux-6.16.1/tools/testing/selftests/powerpc/primitives/linux/wordpart.h : ../../../../../../include/linux/wordpart.h
ERROR: Dangerous link path was ignored : linux-6.16.1/tools/testing/selftests/powerpc/primitives/word-at-a-time.h : ../../../../../arch/powerpc/include/asm/word-at-a-time.h
ERROR: Dangerous link path was ignored : linux-6.16.1/tools/testing/selftests/powerpc/stringloops/memcmp_32.S : ../../../../../arch/powerpc/lib/memcmp_32.S
ERROR: Dangerous link path was ignored : linux-6.16.1/tools/testing/selftests/powerpc/stringloops/memcmp_64.S : ../../../../../arch/powerpc/lib/memcmp_64.S
ERROR: Dangerous link path was ignored : linux-6.16.1/tools/testing/selftests/powerpc/stringloops/strlen_32.S : ../../../../../arch/powerpc/lib/strlen_32.S
ERROR: Dangerous link path was ignored : linux-6.16.1/tools/testing/selftests/powerpc/vphn/asm/vphn.h : ../../../../../../arch/powerpc/include/asm/vphn.h
ERROR: Dangerous link path was ignored : linux-6.16.1/tools/testing/selftests/powerpc/vphn/vphn.c : ../../../../../arch/powerpc/platforms/pseries/vphn.c

Sub items Errors: 57

Archives with Errors: 1

Sub items Errors: 57</pre>

linuxPackages_6_1_hardened.ply
<pre>ERROR: Dangerous link path was ignored : linux-6.1.141/tools/testing/selftests/powerpc/copyloops/memcpy_power7.S : ../../../../../arch/powerpc/lib/memcpy_power7.S
ERROR: Dangerous link path was ignored : linux-6.1.141/tools/testing/selftests/powerpc/mce/vas-api.h : ../../../../../arch/powerpc/include/uapi/asm/vas-api.h
ERROR: Dangerous link path was ignored : linux-6.1.141/tools/testing/selftests/powerpc/nx-gzip/include/vas-api.h : ../../../../../../arch/powerpc/include/uapi/asm/vas-api.h
ERROR: Dangerous link path was ignored : linux-6.1.141/tools/testing/selftests/powerpc/primitives/asm/asm-compat.h : ../.././../../../../arch/powerpc/include/asm/asm-compat.h
ERROR: Dangerous link path was ignored : linux-6.1.141/tools/testing/selftests/powerpc/primitives/asm/asm-const.h : ../../../../../../arch/powerpc/include/asm/asm-const.h
ERROR: Dangerous link path was ignored : linux-6.1.141/tools/testing/selftests/powerpc/primitives/asm/extable.h : ../../../../../../arch/powerpc/include/asm/extable.h
ERROR: Dangerous link path was ignored : linux-6.1.141/tools/testing/selftests/powerpc/primitives/asm/feature-fixups.h : ../../../../../../arch/powerpc/include/asm/feature-fixups.h
ERROR: Dangerous link path was ignored : linux-6.1.141/tools/testing/selftests/powerpc/primitives/asm/ppc_asm.h : ../../../../../../arch/powerpc/include/asm/ppc_asm.h
ERROR: Dangerous link path was ignored : linux-6.1.141/tools/testing/selftests/powerpc/primitives/word-at-a-time.h : ../../../../../arch/powerpc/include/asm/word-at-a-time.h
ERROR: Dangerous link path was ignored : linux-6.1.141/tools/testing/selftests/powerpc/stringloops/memcmp_32.S : ../../../../../arch/powerpc/lib/memcmp_32.S
ERROR: Dangerous link path was ignored : linux-6.1.141/tools/testing/selftests/powerpc/stringloops/memcmp_64.S : ../../../../../arch/powerpc/lib/memcmp_64.S
ERROR: Dangerous link path was ignored : linux-6.1.141/tools/testing/selftests/powerpc/stringloops/strlen_32.S : ../../../../../arch/powerpc/lib/strlen_32.S
ERROR: Dangerous link path was ignored : linux-6.1.141/tools/testing/selftests/powerpc/vphn/asm/lppaca.h : ../../../../../../arch/powerpc/include/asm/lppaca.h
ERROR: Dangerous link path was ignored : linux-6.1.141/tools/testing/selftests/powerpc/vphn/vphn.c : ../../../../../arch/powerpc/platforms/pseries/vphn.c

Sub items Errors: 47

Archives with Errors: 1

Sub items Errors: 47</pre>

linuxKernel.packages.linux_6_6.ply
<pre>ERROR: Dangerous link path was ignored : linux-6.6.102/tools/testing/selftests/powerpc/copyloops/memcpy_power7.S : ../../../../../arch/powerpc/lib/memcpy_power7.S
ERROR: Dangerous link path was ignored : linux-6.6.102/tools/testing/selftests/powerpc/mce/vas-api.h : ../../../../../arch/powerpc/include/uapi/asm/vas-api.h
ERROR: Dangerous link path was ignored : linux-6.6.102/tools/testing/selftests/powerpc/nx-gzip/include/vas-api.h : ../../../../../../arch/powerpc/include/uapi/asm/vas-api.h
ERROR: Dangerous link path was ignored : linux-6.6.102/tools/testing/selftests/powerpc/primitives/asm/asm-compat.h : ../.././../../../../arch/powerpc/include/asm/asm-compat.h
ERROR: Dangerous link path was ignored : linux-6.6.102/tools/testing/selftests/powerpc/primitives/asm/asm-const.h : ../../../../../../arch/powerpc/include/asm/asm-const.h
ERROR: Dangerous link path was ignored : linux-6.6.102/tools/testing/selftests/powerpc/primitives/asm/extable.h : ../../../../../../arch/powerpc/include/asm/extable.h
ERROR: Dangerous link path was ignored : linux-6.6.102/tools/testing/selftests/powerpc/primitives/asm/feature-fixups.h : ../../../../../../arch/powerpc/include/asm/feature-fixups.h
ERROR: Dangerous link path was ignored : linux-6.6.102/tools/testing/selftests/powerpc/primitives/asm/ppc_asm.h : ../../../../../../arch/powerpc/include/asm/ppc_asm.h
ERROR: Dangerous link path was ignored : linux-6.6.102/tools/testing/selftests/powerpc/primitives/word-at-a-time.h : ../../../../../arch/powerpc/include/asm/word-at-a-time.h
ERROR: Dangerous link path was ignored : linux-6.6.102/tools/testing/selftests/powerpc/stringloops/memcmp_32.S : ../../../../../arch/powerpc/lib/memcmp_32.S
ERROR: Dangerous link path was ignored : linux-6.6.102/tools/testing/selftests/powerpc/stringloops/memcmp_64.S : ../../../../../arch/powerpc/lib/memcmp_64.S
ERROR: Dangerous link path was ignored : linux-6.6.102/tools/testing/selftests/powerpc/stringloops/strlen_32.S : ../../../../../arch/powerpc/lib/strlen_32.S
ERROR: Dangerous link path was ignored : linux-6.6.102/tools/testing/selftests/powerpc/vphn/asm/vphn.h : ../../../../../../arch/powerpc/include/asm/vphn.h
ERROR: Dangerous link path was ignored : linux-6.6.102/tools/testing/selftests/powerpc/vphn/vphn.c : ../../../../../arch/powerpc/platforms/pseries/vphn.c

Sub items Errors: 53

Archives with Errors: 1

Sub items Errors: 53</pre>

linuxPackages_6_6_hardened.ply
<pre>ERROR: Dangerous link path was ignored : linux-6.6.94/tools/testing/selftests/powerpc/copyloops/memcpy_power7.S : ../../../../../arch/powerpc/lib/memcpy_power7.S
ERROR: Dangerous link path was ignored : linux-6.6.94/tools/testing/selftests/powerpc/mce/vas-api.h : ../../../../../arch/powerpc/include/uapi/asm/vas-api.h
ERROR: Dangerous link path was ignored : linux-6.6.94/tools/testing/selftests/powerpc/nx-gzip/include/vas-api.h : ../../../../../../arch/powerpc/include/uapi/asm/vas-api.h
ERROR: Dangerous link path was ignored : linux-6.6.94/tools/testing/selftests/powerpc/primitives/asm/asm-compat.h : ../.././../../../../arch/powerpc/include/asm/asm-compat.h
ERROR: Dangerous link path was ignored : linux-6.6.94/tools/testing/selftests/powerpc/primitives/asm/asm-const.h : ../../../../../../arch/powerpc/include/asm/asm-const.h
ERROR: Dangerous link path was ignored : linux-6.6.94/tools/testing/selftests/powerpc/primitives/asm/extable.h : ../../../../../../arch/powerpc/include/asm/extable.h
ERROR: Dangerous link path was ignored : linux-6.6.94/tools/testing/selftests/powerpc/primitives/asm/feature-fixups.h : ../../../../../../arch/powerpc/include/asm/feature-fixups.h
ERROR: Dangerous link path was ignored : linux-6.6.94/tools/testing/selftests/powerpc/primitives/asm/ppc_asm.h : ../../../../../../arch/powerpc/include/asm/ppc_asm.h
ERROR: Dangerous link path was ignored : linux-6.6.94/tools/testing/selftests/powerpc/primitives/word-at-a-time.h : ../../../../../arch/powerpc/include/asm/word-at-a-time.h
ERROR: Dangerous link path was ignored : linux-6.6.94/tools/testing/selftests/powerpc/stringloops/memcmp_32.S : ../../../../../arch/powerpc/lib/memcmp_32.S
ERROR: Dangerous link path was ignored : linux-6.6.94/tools/testing/selftests/powerpc/stringloops/memcmp_64.S : ../../../../../arch/powerpc/lib/memcmp_64.S
ERROR: Dangerous link path was ignored : linux-6.6.94/tools/testing/selftests/powerpc/stringloops/strlen_32.S : ../../../../../arch/powerpc/lib/strlen_32.S
ERROR: Dangerous link path was ignored : linux-6.6.94/tools/testing/selftests/powerpc/vphn/asm/vphn.h : ../../../../../../arch/powerpc/include/asm/vphn.h
ERROR: Dangerous link path was ignored : linux-6.6.94/tools/testing/selftests/powerpc/vphn/vphn.c : ../../../../../arch/powerpc/platforms/pseries/vphn.c

Sub items Errors: 53

Archives with Errors: 1

Sub items Errors: 53</pre>

portmod
<pre>FAILED test/test_vfs.py::test_find_file - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
FAILED test/test_vfs.py::test_local_vfs - assert (None)
FAILED test/test_vfs.py::test_remove_vfs - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_prefix_cli.py::test_validate - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_prefix_cli.py::test_info[True] - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_prefix_cli.py::test_info[False] - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_prefix_cli.py::test_search - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_prefix_cli.py::test_use - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_prefix_cli.py::test_mirror - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_use.py::test_add_remove_global - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_use.py::test_disable_global - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_use.py::test_disable_reenable_global - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_use.py::test_add_remove_mod - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_use.py::test_add_remove_global_mod - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_use.py::test_disable_modflags - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_use.py::test_disable_global_on_modflags - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_use.py::test_disable_reenable_modflags - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_use.py::test_disable_reenable_global_modflags - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_use.py::test_texture_size_override - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
= 45 failed, 116 passed, 4 skipped, 11 deselected, 1 xfailed, 1 warning, 16 errors in 34.30s =</pre>

python312Packages.datalad-next
<pre>    json_out["return_val"] = hook(**hook_input["kwargs"])
                             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/pm7qn4b2r6jfwp62rljdqpqhv69zmwm3-python3.12-pyproject-hooks-1.2.0/lib/python3.12/site-packages/pyproject_hooks/_in_process/_in_process.py", line 143, in get_requires_for_build_wheel
    return hook(config_settings)
           ^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/zvk1w5xrv2ap8a343x3gh62195wly82k-python3.12-setuptools-80.7.1/lib/python3.12/site-packages/setuptools/build_meta.py", line 331, in get_requires_for_build_wheel
    return self._get_build_requires(config_settings, requirements=[])
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/zvk1w5xrv2ap8a343x3gh62195wly82k-python3.12-setuptools-80.7.1/lib/python3.12/site-packages/setuptools/build_meta.py", line 301, in _get_build_requires
    self.run_setup()
  File "/nix/store/zvk1w5xrv2ap8a343x3gh62195wly82k-python3.12-setuptools-80.7.1/lib/python3.12/site-packages/setuptools/build_meta.py", line 512, in run_setup
    super().run_setup(setup_script=setup_script)
  File "/nix/store/zvk1w5xrv2ap8a343x3gh62195wly82k-python3.12-setuptools-80.7.1/lib/python3.12/site-packages/setuptools/build_meta.py", line 317, in run_setup
    exec(code, locals())
  File "<string>", line 7, in <module>
  File "/build/source/_datalad_buildsupport/setup.py", line 16, in <module>
    from setuptools import Command, DistutilsOptionError
ImportError: cannot import name 'DistutilsOptionError' from 'setuptools' (/nix/store/zvk1w5xrv2ap8a343x3gh62195wly82k-python3.12-setuptools-80.7.1/lib/python3.12/site-packages/setuptools/__init__.py)

ERROR Backend subprocess exited when trying to invoke get_requires_for_build_wheel</pre>

python313Packages.datalad-next
<pre>  File "/nix/store/igymjxbng76fwbmdjjj4zjm9libbjhma-python3.13-pyproject-hooks-1.2.0/lib/python3.13/site-packages/pyproject_hooks/_in_process/_in_process.py", line 143, in get_requires_for_build_wheel
    return hook(config_settings)
  File "/nix/store/yrfc6xzrbnwlvslrnzd0fhnj065m0igr-python3.13-setuptools-80.7.1/lib/python3.13/site-packages/setuptools/build_meta.py", line 331, in get_requires_for_build_wheel
    return self._get_build_requires(config_settings, requirements=[])
           ~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/yrfc6xzrbnwlvslrnzd0fhnj065m0igr-python3.13-setuptools-80.7.1/lib/python3.13/site-packages/setuptools/build_meta.py", line 301, in _get_build_requires
    self.run_setup()
    ~~~~~~~~~~~~~~^^
  File "/nix/store/yrfc6xzrbnwlvslrnzd0fhnj065m0igr-python3.13-setuptools-80.7.1/lib/python3.13/site-packages/setuptools/build_meta.py", line 512, in run_setup
    super().run_setup(setup_script=setup_script)
    ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/yrfc6xzrbnwlvslrnzd0fhnj065m0igr-python3.13-setuptools-80.7.1/lib/python3.13/site-packages/setuptools/build_meta.py", line 317, in run_setup
    exec(code, locals())
    ~~~~^^^^^^^^^^^^^^^^
  File "<string>", line 7, in <module>
  File "/build/source/_datalad_buildsupport/setup.py", line 16, in <module>
    from setuptools import Command, DistutilsOptionError
ImportError: cannot import name 'DistutilsOptionError' from 'setuptools' (/nix/store/yrfc6xzrbnwlvslrnzd0fhnj065m0igr-python3.13-setuptools-80.7.1/lib/python3.13/site-packages/setuptools/__init__.py)

ERROR Backend subprocess exited when trying to invoke get_requires_for_build_wheel</pre>

zdoom
<pre>/build/src/asm_x86_64/tmap3.s:116: Error: unknown mnemonic `movb' -- `movb %sil,3(%rdi,%rcx)'
/build/src/asm_x86_64/tmap3.s:118: Error: unknown mnemonic `addq' -- `addq $320,%rcx'
/build/src/asm_x86_64/tmap3.s:119: Error: unknown mnemonic `jl' -- `jl loopit'
/build/src/asm_x86_64/tmap3.s:121: Error: unknown mnemonic `movl' -- `movl %r8d,vplce(%rip)'
/build/src/asm_x86_64/tmap3.s:122: Error: unknown mnemonic `movl' -- `movl %r9d,vplce+4(%rip)'
/build/src/asm_x86_64/tmap3.s:123: Error: unknown mnemonic `movl' -- `movl %r10d,vplce+8(%rip)'
/build/src/asm_x86_64/tmap3.s:124: Error: unknown mnemonic `movl' -- `movl %r11d,vplce+12(%rip)'
/build/src/asm_x86_64/tmap3.s:127: Error: unknown mnemonic `addq' -- `addq $8,%rsp'
/build/src/asm_x86_64/tmap3.s:129: Error: unknown mnemonic `pop' -- `pop %rsi'
/build/src/asm_x86_64/tmap3.s:130: Error: unknown mnemonic `pop' -- `pop %rbp'
/build/src/asm_x86_64/tmap3.s:131: Error: unknown mnemonic `pop' -- `pop %r12'
/build/src/asm_x86_64/tmap3.s:132: Error: unknown mnemonic `pop' -- `pop %r13'
/build/src/asm_x86_64/tmap3.s:133: Error: unknown mnemonic `pop' -- `pop %r14'
/build/src/asm_x86_64/tmap3.s:134: Error: unknown mnemonic `pop' -- `pop %r15'
/build/src/asm_x86_64/tmap3.s:135: Error: unknown mnemonic `pop' -- `pop %rdi'
/build/src/asm_x86_64/tmap3.s:136: Error: unknown mnemonic `pop' -- `pop %rbx'
make[2]: *** [src/CMakeFiles/zdoom.dir/build.make:89: src/CMakeFiles/zdoom.dir/asm_x86_64/tmap3.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:700: src/CMakeFiles/zdoom.dir/all] Error 2
make: *** [Makefile:91: all] Error 2</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 20 packages failed to build:

- datalad (python313Packages.datalad)
- datalad-gooey (python313Packages.datalad-gooey)
- datalad-gooey.dist (python313Packages.datalad-gooey.dist)
- datalad.dist (python313Packages.datalad.dist)
- diffoscope
- diffoscope.dist
- diffoscope.man
- dockutil
- dsq
- mas
- python312Packages.datalad
- python312Packages.datalad-gooey
- python312Packages.datalad-gooey.dist
- python312Packages.datalad-next
- python312Packages.datalad-next.dist
- python312Packages.datalad.dist
- python313Packages.datalad-next
- python313Packages.datalad-next.dist
- unblob
- unblob.dist

  :white_check_mark: 42 packages built:

- binwalk
- bitwuzla
- dtrx
- dtrx.dist
- far2l
- ghidra-extensions.ghidraninja-ghidra-scripts
- hostsblock
- kcc
- kcc.dist
- kissat
- kissat.dev
- kissat.lib
- mcomix
- mcomix.dist
- mysides
- nixpkgs-manual
- p7zip
- p7zip-rar
- p7zip-rar.doc
- p7zip-rar.lib
- p7zip-rar.man
- p7zip.doc
- p7zip.lib
- p7zip.man
- patool (python313Packages.patool)
- patool.dist (python313Packages.patool.dist)
- python312Packages.patool
- python312Packages.patool.dist
- python312Packages.pyunpack
- python312Packages.pyunpack.dist
- python313Packages.pyunpack
- python313Packages.pyunpack.dist
- r2mod_cli
- rarcrack
- rounded-mgenplus
- shanggu-fonts
- shanggu-fonts.mono
- shanggu-fonts.round
- shanggu-fonts.sans
- shanggu-fonts.serif
- winetricks
- xarchiver

---

Error logs: `x86_64-darwin`

datalad
<pre>ERROR datalad/tests/test_utils.py::test_CMD_MAX_ARG - _queue.Empty
ERROR datalad/tests/test_utils.py::test_dlabspath - _queue.Empty
ERROR datalad/tests/test_utils.py::test_never_fail - _queue.Empty
ERROR datalad/tests/test_utils.py::test_splitjoin_cmdline - _queue.Empty
ERROR datalad/tests/test_utils.py::test_obtain_write_permission - _queue.Empty
ERROR datalad/tests/test_utils.py::test_ensure_write_permission - _queue.Empty
ERROR datalad/tests/test_utils_testrepos.py::test_BasicAnnexTestRepo - _queue.Empty
ERROR datalad/tests/test_utils_testrepos.py::test_BasicAnnexTestRepo_random_location_generated - _queue.Empty
ERROR datalad/tests/test_utils_testrepos.py::test_BasicGitTestRepo - _queue.Empty
ERROR datalad/tests/test_version.py::test__version__ - _queue.Empty
ERROR datalad/ui/tests/test_base.py::test_ui_switcher - _queue.Empty
ERROR datalad/ui/tests/test_base.py::test_tests_ui - _queue.Empty
ERROR datalad/ui/tests/test_base.py::test_with_testsui - _queue.Empty
ERROR datalad/ui/tests/test_dialog.py::test_yesno - _queue.Empty
ERROR datalad/ui/tests/test_dialog.py::test_question_choices - _queue.Empty
ERROR datalad/ui/tests/test_dialog.py::test_hidden_doubleentry - _queue.Empty
ERROR datalad/ui/tests/test_dialog.py::test_IPythonUI - _queue.Empty
ERROR datalad/ui/tests/test_dialog.py::test_silent_question - _queue.Empty
ERROR datalad/ui/tests/test_dialog.py::test_message_pbar_state_logging_is_demoted - _queue.Empty
================= 4 xfailed, 1010 errors in 358.05s (0:05:58) ==================</pre>

diffoscope
<pre>                    exc.stdout, exc.stderr = process.communicate()
                else:
                    # POSIX _communicate already populated the output so
                    # far into the TimeoutExpired exception.
                    process.wait()
                raise
            except:  # Including KeyboardInterrupt, communicate handled that.
                process.kill()
                # We don't call process.wait() as .__exit__ does that for us.
                raise
            retcode = process.poll()
            if check and retcode:
>               raise CalledProcessError(retcode, process.args,
                                         output=stdout, stderr=stderr)
E               subprocess.CalledProcessError: Command '('black', '--diff', '.')' returned non-zero exit status 1.

/nix/store/9zzyv1p496m8b7j8v3y2dqq1xii9anx5-python3-3.13.5/lib/python3.13/subprocess.py:577: CalledProcessError
=========================== short test summary info ============================
FAILED tests/test_source.py::test_code_is_black_clean - subprocess.CalledProcessError: Command '('black', '--diff', '.')' returned non-zero exit status 1.
= 1 failed, 691 passed, 52 skipped, 15 deselected, 1 xfailed, 2 xpassed in 637.17s (0:10:37) =</pre>

dockutil
<pre>--
Path = /nix/store/bb07py98dnvhbgpyn3drgynp3glx73aj-dockutil-3.1.3.pkg
Type = Xar
WARNINGS:
There are data after the end of archive
Physical Size = 978695
Tail Size = 1728
Method = SHA1
Created = 2024-02-09T01:57:45

Everything is Ok

Archives with Warnings: 1

Warnings: 1
Folders: 1
Files: 5
Size:       1014452
Compressed: 980423
bsdtar: Error opening archive: Failed to open 'Payload~'</pre>

dsq
<pre>
STARTING: No number conversion, does alphabet ordering
  SUCCESS

STARTING: Number conversion, number ordering
  SUCCESS

STARTING: https://github.com/multiprocessio/dsq/issues/36
  SUCCESS

STARTING: https://github.com/multiprocessio/dsq/issues/36
  SUCCESS

STARTING: https://github.com/multiprocessio/dsq/issues/67
  SUCCESS

STARTING: https://github.com/multiprocessio/dsq/issues/74
  SUCCESS

50 of 51 succeeded.</pre>

mas
<pre> 64-bit locale=en_US.UTF-8 Threads:3 OPEN_MAX:1048576

Scanning the drive for archives:
1 file, 1192578 bytes (1165 KiB)

Extracting archive: /nix/store/s1hm5x60lk5n4mnmq8ig9wy7lwnpr5hp-mas-2.2.2.pkg
--
Path = /nix/store/s1hm5x60lk5n4mnmq8ig9wy7lwnpr5hp-mas-2.2.2.pkg
Type = Xar
Physical Size = 1192578
Method = SHA1
Created = 2025-04-30T03:17:37

Everything is Ok

Folders: 1
Files: 5
Size:       1252150
Compressed: 1192578
bsdtar: Error opening archive: Failed to open 'Payload~'</pre>

python312Packages.datalad
<pre>ERROR datalad/tests/test_utils.py::test_CMD_MAX_ARG - _queue.Empty
ERROR datalad/tests/test_utils.py::test_map_items - _queue.Empty
ERROR datalad/tests/test_utils.py::test_never_fail - _queue.Empty
ERROR datalad/tests/test_utils.py::test_splitjoin_cmdline - _queue.Empty
ERROR datalad/tests/test_utils.py::test_obtain_write_permission - _queue.Empty
ERROR datalad/tests/test_utils.py::test_ensure_write_permission - _queue.Empty
ERROR datalad/tests/test_utils_testrepos.py::test_BasicAnnexTestRepo_random_location_generated - _queue.Empty
ERROR datalad/tests/test_utils_testrepos.py::test_BasicAnnexTestRepo - _queue.Empty
ERROR datalad/tests/test_version.py::test__version__ - _queue.Empty
ERROR datalad/tests/test_utils_testrepos.py::test_BasicGitTestRepo - _queue.Empty
ERROR datalad/ui/tests/test_base.py::test_ui_switcher - _queue.Empty
ERROR datalad/ui/tests/test_base.py::test_tests_ui - _queue.Empty
ERROR datalad/ui/tests/test_base.py::test_with_testsui - _queue.Empty
ERROR datalad/ui/tests/test_dialog.py::test_yesno - _queue.Empty
ERROR datalad/ui/tests/test_dialog.py::test_question_choices - _queue.Empty
ERROR datalad/ui/tests/test_dialog.py::test_hidden_doubleentry - _queue.Empty
ERROR datalad/ui/tests/test_dialog.py::test_IPythonUI - _queue.Empty
ERROR datalad/ui/tests/test_dialog.py::test_silent_question - _queue.Empty
ERROR datalad/ui/tests/test_dialog.py::test_message_pbar_state_logging_is_demoted - _queue.Empty
================= 4 xfailed, 1010 errors in 358.37s (0:05:58) ==================</pre>

unblob
<pre>                    ~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/9zzyv1p496m8b7j8v3y2dqq1xii9anx5-python3-3.13.5/lib/python3.13/multiprocessing/connection.py", line 464, in __init__
    self._listener = SocketListener(address, family, backlog)
                     ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/9zzyv1p496m8b7j8v3y2dqq1xii9anx5-python3-3.13.5/lib/python3.13/multiprocessing/connection.py", line 608, in __init__
    self._socket.bind(address)
    ~~~~~~~~~~~~~~~~~^^^^^^^^^
PermissionError: [Errno 1] Operation not permitted
=============================== warnings summary ===============================
tests/test_handlers.py: 1164 warnings
  /nix/store/9zzyv1p496m8b7j8v3y2dqq1xii9anx5-python3-3.13.5/lib/python3.13/multiprocessing/popen_fork.py:67: DeprecationWarning: This process (pid=82944) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_pool.py::test_multipool[1] - EOFError
FAILED tests/test_pool.py::test_multipool[2] - EOFError
FAILED tests/test_pool.py::test_multipool[3] - EOFError
FAILED tests/test_pool.py::test_multipool[4] - EOFError
= 4 failed, 939 passed, 6 skipped, 1 deselected, 1164 warnings in 309.35s (0:05:09) =</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 18 packages failed to build:

- datalad (python313Packages.datalad)
- datalad-gooey (python313Packages.datalad-gooey)
- datalad-gooey.dist (python313Packages.datalad-gooey.dist)
- datalad.dist (python313Packages.datalad.dist)
- diffoscope
- diffoscope.dist
- diffoscope.man
- mas
- python312Packages.datalad
- python312Packages.datalad-gooey
- python312Packages.datalad-gooey.dist
- python312Packages.datalad-next
- python312Packages.datalad-next.dist
- python312Packages.datalad.dist
- python313Packages.datalad-next
- python313Packages.datalad-next.dist
- unblob
- unblob.dist

  :white_check_mark: 43 packages built:

- binwalk
- bitwuzla
- dsq
- dtrx
- dtrx.dist
- far2l
- ghidra-extensions.ghidraninja-ghidra-scripts
- hostsblock
- kcc
- kcc.dist
- kissat
- kissat.dev
- kissat.lib
- mcomix
- mcomix.dist
- mysides
- nixpkgs-manual
- p7zip
- p7zip-rar
- p7zip-rar.doc
- p7zip-rar.lib
- p7zip-rar.man
- p7zip.doc
- p7zip.lib
- p7zip.man
- patool (python313Packages.patool)
- patool.dist (python313Packages.patool.dist)
- python312Packages.patool
- python312Packages.patool.dist
- python312Packages.pyunpack
- python312Packages.pyunpack.dist
- python313Packages.pyunpack
- python313Packages.pyunpack.dist
- r2mod_cli
- rarcrack
- rounded-mgenplus
- shanggu-fonts
- shanggu-fonts.mono
- shanggu-fonts.round
- shanggu-fonts.sans
- shanggu-fonts.serif
- winetricks
- xarchiver

---

Error logs: `aarch64-darwin`

datalad
<pre>ERROR datalad/tests/test_utils.py::test_CMD_MAX_ARG - _queue.Empty
ERROR datalad/tests/test_utils.py::test_never_fail - _queue.Empty
ERROR datalad/tests/test_utils.py::test_get_open_files - _queue.Empty
ERROR datalad/tests/test_utils.py::test_splitjoin_cmdline - _queue.Empty
ERROR datalad/tests/test_utils.py::test_obtain_write_permission - _queue.Empty
ERROR datalad/tests/test_utils.py::test_ensure_write_permission - _queue.Empty
ERROR datalad/tests/test_utils_testrepos.py::test_BasicAnnexTestRepo - _queue.Empty
ERROR datalad/tests/test_utils_testrepos.py::test_BasicAnnexTestRepo_random_location_generated - _queue.Empty
ERROR datalad/tests/test_utils_testrepos.py::test_BasicGitTestRepo - _queue.Empty
ERROR datalad/ui/tests/test_base.py::test_ui_switcher - _queue.Empty
ERROR datalad/tests/test_version.py::test__version__ - _queue.Empty
ERROR datalad/ui/tests/test_base.py::test_tests_ui - _queue.Empty
ERROR datalad/ui/tests/test_dialog.py::test_yesno - _queue.Empty
ERROR datalad/ui/tests/test_base.py::test_with_testsui - _queue.Empty
ERROR datalad/ui/tests/test_dialog.py::test_question_choices - _queue.Empty
ERROR datalad/ui/tests/test_dialog.py::test_hidden_doubleentry - _queue.Empty
ERROR datalad/ui/tests/test_dialog.py::test_IPythonUI - _queue.Empty
ERROR datalad/ui/tests/test_dialog.py::test_silent_question - _queue.Empty
ERROR datalad/ui/tests/test_dialog.py::test_message_pbar_state_logging_is_demoted - _queue.Empty
================= 4 xfailed, 1010 errors in 321.18s (0:05:21) ==================</pre>

diffoscope
<pre>                    exc.stdout, exc.stderr = process.communicate()
                else:
                    # POSIX _communicate already populated the output so
                    # far into the TimeoutExpired exception.
                    process.wait()
                raise
            except:  # Including KeyboardInterrupt, communicate handled that.
                process.kill()
                # We don't call process.wait() as .__exit__ does that for us.
                raise
            retcode = process.poll()
            if check and retcode:
>               raise CalledProcessError(retcode, process.args,
                                         output=stdout, stderr=stderr)
E               subprocess.CalledProcessError: Command '('black', '--diff', '.')' returned non-zero exit status 1.

/nix/store/v72ywdz0dd2d6sb3knymx9ww8r6pcqba-python3-3.13.5/lib/python3.13/subprocess.py:577: CalledProcessError
=========================== short test summary info ============================
FAILED tests/test_source.py::test_code_is_black_clean - subprocess.CalledProcessError: Command '('black', '--diff', '.')' returned non-zero exit status 1.
= 1 failed, 691 passed, 52 skipped, 15 deselected, 1 xfailed, 2 xpassed in 57.02s =</pre>

mas
<pre> 64-bit arm_v:8-A locale=en_US.UTF-8 Threads:3 OPEN_MAX:1048576, ASM

Scanning the drive for archives:
1 file, 1192578 bytes (1165 KiB)

Extracting archive: /nix/store/s1hm5x60lk5n4mnmq8ig9wy7lwnpr5hp-mas-2.2.2.pkg
--
Path = /nix/store/s1hm5x60lk5n4mnmq8ig9wy7lwnpr5hp-mas-2.2.2.pkg
Type = Xar
Physical Size = 1192578
Method = SHA1
Created = 2025-04-30T03:17:37

Everything is Ok

Folders: 1
Files: 5
Size:       1252150
Compressed: 1192578
bsdtar: Error opening archive: Failed to open 'Payload~'</pre>

python312Packages.datalad
<pre>ERROR datalad/tests/test_utils.py::test_map_items - _queue.Empty
ERROR datalad/tests/test_utils.py::test_get_open_files - _queue.Empty
ERROR datalad/tests/test_utils.py::test_CMD_MAX_ARG - _queue.Empty
ERROR datalad/tests/test_utils.py::test_splitjoin_cmdline - _queue.Empty
ERROR datalad/tests/test_utils.py::test_obtain_write_permission - _queue.Empty
ERROR datalad/tests/test_utils.py::test_ensure_write_permission - _queue.Empty
ERROR datalad/tests/test_utils_testrepos.py::test_BasicAnnexTestRepo_random_location_generated - _queue.Empty
ERROR datalad/tests/test_utils_testrepos.py::test_BasicAnnexTestRepo - _queue.Empty
ERROR datalad/tests/test_utils_testrepos.py::test_BasicGitTestRepo - _queue.Empty
ERROR datalad/tests/test_version.py::test__version__ - _queue.Empty
ERROR datalad/ui/tests/test_base.py::test_ui_switcher - _queue.Empty
ERROR datalad/ui/tests/test_base.py::test_tests_ui - _queue.Empty
ERROR datalad/ui/tests/test_base.py::test_with_testsui - _queue.Empty
ERROR datalad/ui/tests/test_dialog.py::test_yesno - _queue.Empty
ERROR datalad/ui/tests/test_dialog.py::test_question_choices - _queue.Empty
ERROR datalad/ui/tests/test_dialog.py::test_hidden_doubleentry - _queue.Empty
ERROR datalad/ui/tests/test_dialog.py::test_IPythonUI - _queue.Empty
ERROR datalad/ui/tests/test_dialog.py::test_silent_question - _queue.Empty
ERROR datalad/ui/tests/test_dialog.py::test_message_pbar_state_logging_is_demoted - _queue.Empty
================= 4 xfailed, 1010 errors in 327.44s (0:05:27) ==================</pre>

unblob
<pre>                    ~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/v72ywdz0dd2d6sb3knymx9ww8r6pcqba-python3-3.13.5/lib/python3.13/multiprocessing/connection.py", line 464, in __init__
    self._listener = SocketListener(address, family, backlog)
                     ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/v72ywdz0dd2d6sb3knymx9ww8r6pcqba-python3-3.13.5/lib/python3.13/multiprocessing/connection.py", line 608, in __init__
    self._socket.bind(address)
    ~~~~~~~~~~~~~~~~~^^^^^^^^^
PermissionError: [Errno 1] Operation not permitted
=============================== warnings summary ===============================
tests/test_handlers.py: 1164 warnings
  /nix/store/v72ywdz0dd2d6sb3knymx9ww8r6pcqba-python3-3.13.5/lib/python3.13/multiprocessing/popen_fork.py:67: DeprecationWarning: This process (pid=52359) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_pool.py::test_multipool[1] - EOFError
FAILED tests/test_pool.py::test_multipool[2] - EOFError
FAILED tests/test_pool.py::test_multipool[3] - EOFError
FAILED tests/test_pool.py::test_multipool[4] - EOFError
==== 4 failed, 939 passed, 6 skipped, 1 deselected, 1164 warnings in 42.04s ====</pre>
