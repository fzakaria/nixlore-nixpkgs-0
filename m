From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: restrict default pie patch to known good GOARCH
Date: Thu, 09 Oct 2025 01:07:05 +0000
Message-ID: <449995.c3383699750@nixpkgs.nixlore.dev>
In-Reply-To: <449995@nixpkgs.nixlore.dev>
References: <449995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449995#issuecomment-3383699750
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Big x86_64 review. Some failures but seem to be unrelated staging trouble, often but not always CMake 4 fallout.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 449995 --checkout commit --additional-package pkgsStatic.clickhouse-backup --additional-package pkgsCross.ppc64-elfv1.clickhouse-backup --additional-package go.passthru.tests.clickhouse-backup-is-aie --additional-package pkgsStatic.syncthing --additional-package pkgsMusl.clickhouse-backup --additional-package pkgsCross.aarch64-multiplatform.go --additional-package pkgsCross.aarch64-multiplatform.syncthing --additional-package pkgsCross.ppc64-elfv1.buildPackages.go --additional-package syncthing --additional-package prismlauncher --additional-package pkgsMusl.go --additional-package pkgsStatic.go --additional-package nixosTests.boot.biosCdrom --additional-package nixosTests.traefik --additional-package pkgsMusl.syncthing --additional-package clickhouse-backup --additional-package tailscale --additional-package go --additional-package pkgsCross.aarch64-multiplatform.clickhouse-backup`
Commit: `81c56254f5866e5486880b5793a4db6f9bfce0c4`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- am2rlauncher
- go.passthru.tests.clickhouse-backup-is-aie

  :x: 45 packages failed to build:

- azahar
- cemu
- kodiPackages.libretro-2048
- kodiPackages.libretro-fuse
- kodiPackages.libretro-genplus
- kodiPackages.libretro-gw
- kodiPackages.libretro-mgba
- kodiPackages.libretro-nestopia
- kodiPackages.libretro-snes9x
- libretro.citra
- libretro.dolphin
- libretro.pcsx2
- libretro.thepowdertoy
- libretro.tic80
- linuxKernel.packages.linux_5_10.nvidia_x11 (linuxKernel.packages.linux_5_10.nvidia_x11_beta, linuxKernel.packages.linux_5_10.nvidia_x11_latest, linuxKernel.packages.linux_5_10.nvidia_x11_production)
- linuxKernel.packages.linux_5_10.nvidia_x11.bin (linuxKernel.packages.linux_5_10.nvidia_x11_beta.bin, linuxKernel.packages.linux_5_10.nvidia_x11_latest.bin, linuxKernel.packages.linux_5_10.nvidia_x11_production.bin)
- linuxKernel.packages.linux_5_10.nvidia_x11.firmware (linuxKernel.packages.linux_5_10.nvidia_x11_beta.firmware, linuxKernel.packages.linux_5_10.nvidia_x11_latest.firmware, linuxKernel.packages.linux_5_10.nvidia_x11_production.firmware)
- linuxKernel.packages.linux_5_10.nvidia_x11.lib32 (linuxKernel.packages.linux_5_10.nvidia_x11_beta.lib32, linuxKernel.packages.linux_5_10.nvidia_x11_latest.lib32, linuxKernel.packages.linux_5_10.nvidia_x11_production.lib32)
- linuxKernel.packages.linux_5_10.nvidia_x11_legacy535
- linuxKernel.packages.linux_5_10.nvidia_x11_legacy535.bin
- linuxKernel.packages.linux_5_10.nvidia_x11_legacy535.firmware
- linuxKernel.packages.linux_5_10.nvidia_x11_legacy535.lib32
- linuxKernel.packages.linux_5_10.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_5_10.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_5_10.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_5_10.nvidia_x11_vulkan_beta.lib32
- linuxPackages_latest.nvidia_x11_legacy535 (linuxKernel.packages.linux_6_17.nvidia_x11_legacy535)
- linuxPackages_latest.nvidia_x11_legacy535.bin (linuxKernel.packages.linux_6_17.nvidia_x11_legacy535.bin)
- linuxPackages_latest.nvidia_x11_legacy535.firmware (linuxKernel.packages.linux_6_17.nvidia_x11_legacy535.firmware)
- linuxPackages_latest.nvidia_x11_legacy535.lib32 (linuxKernel.packages.linux_6_17.nvidia_x11_legacy535.lib32)
- linuxPackages_zen.nvidia_x11_legacy535 (linuxKernel.packages.linux_zen.nvidia_x11_legacy535)
- linuxPackages_zen.nvidia_x11_legacy535.bin (linuxKernel.packages.linux_zen.nvidia_x11_legacy535.bin)
- linuxPackages_zen.nvidia_x11_legacy535.firmware (linuxKernel.packages.linux_zen.nvidia_x11_legacy535.firmware)
- linuxPackages_zen.nvidia_x11_legacy535.lib32 (linuxKernel.packages.linux_zen.nvidia_x11_legacy535.lib32)
- lutris
- lutris-free
- parallel-launcher
- q4wine
- retroarch-free
- retroarch-full
- rimsort
- taisei
- vessel
- xpraWithNvenc
- xpraWithNvenc.dist

  :white_check_mark: 2 tests built:

- nixosTests.boot.biosCdrom
- nixosTests.traefik

  :white_check_mark: 354 packages built:

- ankama-launcher
- arma3-unix-launcher
- atlauncher
- bottles
- bottles-unwrapped
- brgenml1cupswrapper
- brgenml1lpr
- bs-manager
- clickhouse-backup
- cnijfilter_2_80
- cups-brother-hl1110
- cups-brother-hl1210w
- cups-brother-hl2260d
- cups-brother-hl3140cw
- cups-brother-hll2340dw
- davinci-resolve
- davinci-resolve-studio
- dcp375cwlpr
- dcp9020cdwlpr
- driversi686Linux.intel-vaapi-driver
- mesa_i686 (driversi686Linux.mesa)
- driversi686Linux.mesa-demos
- mesa_i686.cross_tools (driversi686Linux.mesa.cross_tools)
- mesa_i686.debug (driversi686Linux.mesa.debug)
- mesa_i686.opencl (driversi686Linux.mesa.opencl)
- mesa_i686.spirv2dxil (driversi686Linux.mesa.spirv2dxil)
- exactaudiocopy
- game-rs
- gamemode
- gamemode.dev
- gamemode.lib
- gamemode.man
- go
- gwe
- heroic
- heroic-unwrapped
- immersed
- itch
- kodiPackages.steam-launcher
- libretro.atari800
- libretro.beetle-gba
- libretro.beetle-lynx
- libretro.beetle-ngp
- libretro.beetle-pce
- libretro.beetle-pce-fast
- libretro.beetle-pcfx
- libretro.beetle-psx
- libretro.beetle-psx-hw
- libretro.beetle-saturn
- libretro.beetle-supafaust
- libretro.beetle-supergrafx
- libretro.beetle-vb
- libretro.beetle-wswan
- libretro.blastem
- libretro.bluemsx
- libretro.bsnes
- libretro.bsnes-hd
- libretro.bsnes-mercury
- libretro.bsnes-mercury-balanced
- libretro.bsnes-mercury-performance
- libretro.desmume
- libretro.desmume2015
- libretro.dosbox
- libretro.dosbox-pure
- libretro.easyrpg
- libretro.eightyone
- libretro.fbalpha2012
- libretro.fbneo
- libretro.fceumm
- libretro.flycast
- libretro.fmsx
- libretro.freeintv
- libretro.fuse
- libretro.gambatte
- libretro.genesis-plus-gx
- libretro.gpsp
- libretro.gw
- libretro.handy
- libretro.hatari
- libretro.mame
- libretro.mame2000
- libretro.mame2003
- libretro.mame2003-plus
- libretro.mame2010
- libretro.mame2015
- libretro.mame2016
- libretro.melonds
- libretro.mesen
- libretro.mesen-s
- libretro.meteor
- libretro.mgba
- libretro.mrboom
- libretro.mupen64plus
- libretro.neocd
- libretro.nestopia
- libretro.np2kai
- libretro.nxengine
- libretro.o2em
- libretro.opera
- libretro.parallel-n64
- libretro.pcsx-rearmed (libretro.pcsx_rearmed)
- libretro.picodrive
- libretro.play
- libretro.ppsspp
- libretro.prboom
- libretro.prosystem
- libretro.puae
- libretro.quicknes
- libretro.same_cdi
- libretro.sameboy
- libretro.scummvm
- libretro.smsplus-gx
- libretro.snes9x
- libretro.snes9x2002
- libretro.snes9x2005
- libretro.snes9x2005-plus
- libretro.snes9x2010
- libretro.stella
- libretro.stella2014
- libretro.swanstation
- libretro.tgbdual
- libretro.twenty-fortyeight
- libretro.vba-m
- libretro.vba-next
- libretro.vecx
- libretro.vice-x128
- libretro.vice-x64
- libretro.vice-x64dtv
- libretro.vice-x64sc
- libretro.vice-xcbm2
- libretro.vice-xcbm5x0
- libretro.vice-xpet
- libretro.vice-xplus4
- libretro.vice-xscpu64
- libretro.vice-xvic
- libretro.virtualjaguar
- libretro.yabause
- linuxKernel.packages.linux_5_15.nvidia_x11 (linuxKernel.packages.linux_5_15.nvidia_x11_beta, linuxKernel.packages.linux_5_15.nvidia_x11_latest, linuxKernel.packages.linux_5_15.nvidia_x11_production)
- linuxKernel.packages.linux_5_15.nvidia_x11.bin (linuxKernel.packages.linux_5_15.nvidia_x11_beta.bin, linuxKernel.packages.linux_5_15.nvidia_x11_latest.bin, linuxKernel.packages.linux_5_15.nvidia_x11_production.bin)
- linuxKernel.packages.linux_5_15.nvidia_x11.firmware (linuxKernel.packages.linux_5_15.nvidia_x11_beta.firmware, linuxKernel.packages.linux_5_15.nvidia_x11_latest.firmware, linuxKernel.packages.linux_5_15.nvidia_x11_production.firmware)
- linuxKernel.packages.linux_5_15.nvidia_x11.lib32 (linuxKernel.packages.linux_5_15.nvidia_x11_beta.lib32, linuxKernel.packages.linux_5_15.nvidia_x11_latest.lib32, linuxKernel.packages.linux_5_15.nvidia_x11_production.lib32)
- linuxKernel.packages.linux_5_15.nvidia_x11_legacy535
- linuxKernel.packages.linux_5_15.nvidia_x11_legacy535.bin
- linuxKernel.packages.linux_5_15.nvidia_x11_legacy535.firmware
- linuxKernel.packages.linux_5_15.nvidia_x11_legacy535.lib32
- linuxKernel.packages.linux_5_15.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_5_15.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_5_15.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_5_15.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_5_4.nvidia_x11 (linuxKernel.packages.linux_5_4.nvidia_x11_beta, linuxKernel.packages.linux_5_4.nvidia_x11_latest, linuxKernel.packages.linux_5_4.nvidia_x11_production)
- linuxKernel.packages.linux_5_4.nvidia_x11.bin (linuxKernel.packages.linux_5_4.nvidia_x11_beta.bin, linuxKernel.packages.linux_5_4.nvidia_x11_latest.bin, linuxKernel.packages.linux_5_4.nvidia_x11_production.bin)
- linuxKernel.packages.linux_5_4.nvidia_x11.firmware (linuxKernel.packages.linux_5_4.nvidia_x11_beta.firmware, linuxKernel.packages.linux_5_4.nvidia_x11_latest.firmware, linuxKernel.packages.linux_5_4.nvidia_x11_production.firmware)
- linuxKernel.packages.linux_5_4.nvidia_x11.lib32 (linuxKernel.packages.linux_5_4.nvidia_x11_beta.lib32, linuxKernel.packages.linux_5_4.nvidia_x11_latest.lib32, linuxKernel.packages.linux_5_4.nvidia_x11_production.lib32)
- linuxKernel.packages.linux_5_4.nvidia_x11_legacy535
- linuxKernel.packages.linux_5_4.nvidia_x11_legacy535.bin
- linuxKernel.packages.linux_5_4.nvidia_x11_legacy535.firmware
- linuxKernel.packages.linux_5_4.nvidia_x11_legacy535.lib32
- linuxKernel.packages.linux_5_4.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_5_4.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_5_4.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_5_4.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_6_1.nvidia_x11 (linuxKernel.packages.linux_6_1.nvidia_x11_beta, linuxKernel.packages.linux_6_1.nvidia_x11_latest, linuxKernel.packages.linux_6_1.nvidia_x11_production)
- linuxKernel.packages.linux_6_1.nvidia_x11.bin (linuxKernel.packages.linux_6_1.nvidia_x11_beta.bin, linuxKernel.packages.linux_6_1.nvidia_x11_latest.bin, linuxKernel.packages.linux_6_1.nvidia_x11_production.bin)
- linuxKernel.packages.linux_6_1.nvidia_x11.firmware (linuxKernel.packages.linux_6_1.nvidia_x11_beta.firmware, linuxKernel.packages.linux_6_1.nvidia_x11_latest.firmware, linuxKernel.packages.linux_6_1.nvidia_x11_production.firmware)
- linuxKernel.packages.linux_6_1.nvidia_x11.lib32 (linuxKernel.packages.linux_6_1.nvidia_x11_beta.lib32, linuxKernel.packages.linux_6_1.nvidia_x11_latest.lib32, linuxKernel.packages.linux_6_1.nvidia_x11_production.lib32)
- linuxKernel.packages.linux_6_1.nvidia_x11_legacy535
- linuxKernel.packages.linux_6_1.nvidia_x11_legacy535.bin
- linuxKernel.packages.linux_6_1.nvidia_x11_legacy535.firmware
- linuxKernel.packages.linux_6_1.nvidia_x11_legacy535.lib32
- linuxKernel.packages.linux_6_1.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_6_1.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_6_1.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_6_1.nvidia_x11_vulkan_beta.lib32
- linuxPackages.nvidia_x11 (linuxKernel.packages.linux_6_12.nvidia_x11, linuxPackages.nvidia_x11_beta, linuxPackages.nvidia_x11_latest, linuxPackages.nvidia_x11_production)
- linuxPackages.nvidia_x11.bin (linuxKernel.packages.linux_6_12.nvidia_x11.bin, linuxPackages.nvidia_x11_beta.bin, linuxPackages.nvidia_x11_latest.bin, linuxPackages.nvidia_x11_production.bin)
- linuxPackages.nvidia_x11.firmware (linuxKernel.packages.linux_6_12.nvidia_x11.firmware, linuxPackages.nvidia_x11_beta.firmware, linuxPackages.nvidia_x11_latest.firmware, linuxPackages.nvidia_x11_production.firmware)
- linuxPackages.nvidia_x11.lib32 (linuxKernel.packages.linux_6_12.nvidia_x11.lib32, linuxPackages.nvidia_x11_beta.lib32, linuxPackages.nvidia_x11_latest.lib32, linuxPackages.nvidia_x11_production.lib32)
- linuxPackages.nvidia_x11_legacy535 (linuxKernel.packages.linux_6_12.nvidia_x11_legacy535)
- linuxPackages.nvidia_x11_legacy535.bin (linuxKernel.packages.linux_6_12.nvidia_x11_legacy535.bin)
- linuxPackages.nvidia_x11_legacy535.firmware (linuxKernel.packages.linux_6_12.nvidia_x11_legacy535.firmware)
- linuxPackages.nvidia_x11_legacy535.lib32 (linuxKernel.packages.linux_6_12.nvidia_x11_legacy535.lib32)
- linuxPackages.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_6_12.nvidia_x11_vulkan_beta)
- linuxPackages.nvidia_x11_vulkan_beta.bin (linuxKernel.packages.linux_6_12.nvidia_x11_vulkan_beta.bin)
- linuxPackages.nvidia_x11_vulkan_beta.firmware (linuxKernel.packages.linux_6_12.nvidia_x11_vulkan_beta.firmware)
- linuxPackages.nvidia_x11_vulkan_beta.lib32 (linuxKernel.packages.linux_6_12.nvidia_x11_vulkan_beta.lib32)
- linuxKernel.packages.linux_hardened.nvidia_x11 (linuxKernel.packages.linux_6_12_hardened.nvidia_x11, linuxKernel.packages.linux_hardened.nvidia_x11_beta, linuxKernel.packages.linux_hardened.nvidia_x11_latest, linuxKernel.packages.linux_hardened.nvidia_x11_production)
- linuxKernel.packages.linux_hardened.nvidia_x11.bin (linuxKernel.packages.linux_6_12_hardened.nvidia_x11.bin, linuxKernel.packages.linux_hardened.nvidia_x11_beta.bin, linuxKernel.packages.linux_hardened.nvidia_x11_latest.bin, linuxKernel.packages.linux_hardened.nvidia_x11_production.bin)
- linuxKernel.packages.linux_hardened.nvidia_x11.firmware (linuxKernel.packages.linux_6_12_hardened.nvidia_x11.firmware, linuxKernel.packages.linux_hardened.nvidia_x11_beta.firmware, linuxKernel.packages.linux_hardened.nvidia_x11_latest.firmware, linuxKernel.packages.linux_hardened.nvidia_x11_production.firmware)
- linuxKernel.packages.linux_hardened.nvidia_x11.lib32 (linuxKernel.packages.linux_6_12_hardened.nvidia_x11.lib32, linuxKernel.packages.linux_hardened.nvidia_x11_beta.lib32, linuxKernel.packages.linux_hardened.nvidia_x11_latest.lib32, linuxKernel.packages.linux_hardened.nvidia_x11_production.lib32)
- linuxKernel.packages.linux_hardened.nvidia_x11_legacy535 (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_legacy535)
- linuxKernel.packages.linux_hardened.nvidia_x11_legacy535.bin (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_legacy535.bin)
- linuxKernel.packages.linux_hardened.nvidia_x11_legacy535.firmware (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_legacy535.firmware)
- linuxKernel.packages.linux_hardened.nvidia_x11_legacy535.lib32 (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_legacy535.lib32)
- linuxKernel.packages.linux_hardened.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_vulkan_beta)
- linuxKernel.packages.linux_hardened.nvidia_x11_vulkan_beta.bin (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_vulkan_beta.bin)
- linuxKernel.packages.linux_hardened.nvidia_x11_vulkan_beta.firmware (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_vulkan_beta.firmware)
- linuxKernel.packages.linux_hardened.nvidia_x11_vulkan_beta.lib32 (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_vulkan_beta.lib32)
- linuxKernel.packages.linux_6_16.nvidia_x11 (linuxKernel.packages.linux_6_16.nvidia_x11_beta, linuxKernel.packages.linux_6_16.nvidia_x11_latest, linuxKernel.packages.linux_6_16.nvidia_x11_production)
- linuxKernel.packages.linux_6_16.nvidia_x11.bin (linuxKernel.packages.linux_6_16.nvidia_x11_beta.bin, linuxKernel.packages.linux_6_16.nvidia_x11_latest.bin, linuxKernel.packages.linux_6_16.nvidia_x11_production.bin)
- linuxKernel.packages.linux_6_16.nvidia_x11.firmware (linuxKernel.packages.linux_6_16.nvidia_x11_beta.firmware, linuxKernel.packages.linux_6_16.nvidia_x11_latest.firmware, linuxKernel.packages.linux_6_16.nvidia_x11_production.firmware)
- linuxKernel.packages.linux_6_16.nvidia_x11.lib32 (linuxKernel.packages.linux_6_16.nvidia_x11_beta.lib32, linuxKernel.packages.linux_6_16.nvidia_x11_latest.lib32, linuxKernel.packages.linux_6_16.nvidia_x11_production.lib32)
- linuxKernel.packages.linux_6_16.nvidia_x11_legacy535
- linuxKernel.packages.linux_6_16.nvidia_x11_legacy535.bin
- linuxKernel.packages.linux_6_16.nvidia_x11_legacy535.firmware
- linuxKernel.packages.linux_6_16.nvidia_x11_legacy535.lib32
- linuxKernel.packages.linux_6_16.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_6_16.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_6_16.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_6_16.nvidia_x11_vulkan_beta.lib32
- linuxPackages_latest.nvidia_x11 (linuxKernel.packages.linux_6_17.nvidia_x11, linuxPackages_latest.nvidia_x11_beta, linuxPackages_latest.nvidia_x11_latest, linuxPackages_latest.nvidia_x11_production)
- linuxPackages_latest.nvidia_x11.bin (linuxKernel.packages.linux_6_17.nvidia_x11.bin, linuxPackages_latest.nvidia_x11_beta.bin, linuxPackages_latest.nvidia_x11_latest.bin, linuxPackages_latest.nvidia_x11_production.bin)
- linuxPackages_latest.nvidia_x11.firmware (linuxKernel.packages.linux_6_17.nvidia_x11.firmware, linuxPackages_latest.nvidia_x11_beta.firmware, linuxPackages_latest.nvidia_x11_latest.firmware, linuxPackages_latest.nvidia_x11_production.firmware)
- linuxPackages_latest.nvidia_x11.lib32 (linuxKernel.packages.linux_6_17.nvidia_x11.lib32, linuxPackages_latest.nvidia_x11_beta.lib32, linuxPackages_latest.nvidia_x11_latest.lib32, linuxPackages_latest.nvidia_x11_production.lib32)
- linuxPackages_latest.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_6_17.nvidia_x11_vulkan_beta)
- linuxPackages_latest.nvidia_x11_vulkan_beta.bin (linuxKernel.packages.linux_6_17.nvidia_x11_vulkan_beta.bin)
- linuxPackages_latest.nvidia_x11_vulkan_beta.firmware (linuxKernel.packages.linux_6_17.nvidia_x11_vulkan_beta.firmware)
- linuxPackages_latest.nvidia_x11_vulkan_beta.lib32 (linuxKernel.packages.linux_6_17.nvidia_x11_vulkan_beta.lib32)
- linuxKernel.packages.linux_6_6.nvidia_x11 (linuxKernel.packages.linux_6_6.nvidia_x11_beta, linuxKernel.packages.linux_6_6.nvidia_x11_latest, linuxKernel.packages.linux_6_6.nvidia_x11_production)
- linuxKernel.packages.linux_6_6.nvidia_x11.bin (linuxKernel.packages.linux_6_6.nvidia_x11_beta.bin, linuxKernel.packages.linux_6_6.nvidia_x11_latest.bin, linuxKernel.packages.linux_6_6.nvidia_x11_production.bin)
- linuxKernel.packages.linux_6_6.nvidia_x11.firmware (linuxKernel.packages.linux_6_6.nvidia_x11_beta.firmware, linuxKernel.packages.linux_6_6.nvidia_x11_latest.firmware, linuxKernel.packages.linux_6_6.nvidia_x11_production.firmware)
- linuxKernel.packages.linux_6_6.nvidia_x11.lib32 (linuxKernel.packages.linux_6_6.nvidia_x11_beta.lib32, linuxKernel.packages.linux_6_6.nvidia_x11_latest.lib32, linuxKernel.packages.linux_6_6.nvidia_x11_production.lib32)
- linuxKernel.packages.linux_6_6.nvidia_x11_legacy535
- linuxKernel.packages.linux_6_6.nvidia_x11_legacy535.bin
- linuxKernel.packages.linux_6_6.nvidia_x11_legacy535.firmware
- linuxKernel.packages.linux_6_6.nvidia_x11_legacy535.lib32
- linuxKernel.packages.linux_6_6.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_6_6.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_6_6.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_6_6.nvidia_x11_vulkan_beta.lib32
- linuxPackages_lqx.nvidia_x11 (linuxKernel.packages.linux_lqx.nvidia_x11, linuxPackages_lqx.nvidia_x11_beta, linuxPackages_lqx.nvidia_x11_latest, linuxPackages_lqx.nvidia_x11_production)
- linuxPackages_lqx.nvidia_x11.bin (linuxKernel.packages.linux_lqx.nvidia_x11.bin, linuxPackages_lqx.nvidia_x11_beta.bin, linuxPackages_lqx.nvidia_x11_latest.bin, linuxPackages_lqx.nvidia_x11_production.bin)
- linuxPackages_lqx.nvidia_x11.firmware (linuxKernel.packages.linux_lqx.nvidia_x11.firmware, linuxPackages_lqx.nvidia_x11_beta.firmware, linuxPackages_lqx.nvidia_x11_latest.firmware, linuxPackages_lqx.nvidia_x11_production.firmware)
- linuxPackages_lqx.nvidia_x11.lib32 (linuxKernel.packages.linux_lqx.nvidia_x11.lib32, linuxPackages_lqx.nvidia_x11_beta.lib32, linuxPackages_lqx.nvidia_x11_latest.lib32, linuxPackages_lqx.nvidia_x11_production.lib32)
- linuxPackages_lqx.nvidia_x11_legacy535 (linuxKernel.packages.linux_lqx.nvidia_x11_legacy535)
- linuxPackages_lqx.nvidia_x11_legacy535.bin (linuxKernel.packages.linux_lqx.nvidia_x11_legacy535.bin)
- linuxPackages_lqx.nvidia_x11_legacy535.firmware (linuxKernel.packages.linux_lqx.nvidia_x11_legacy535.firmware)
- linuxPackages_lqx.nvidia_x11_legacy535.lib32 (linuxKernel.packages.linux_lqx.nvidia_x11_legacy535.lib32)
- linuxPackages_lqx.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_lqx.nvidia_x11_vulkan_beta)
- linuxPackages_lqx.nvidia_x11_vulkan_beta.bin (linuxKernel.packages.linux_lqx.nvidia_x11_vulkan_beta.bin)
- linuxPackages_lqx.nvidia_x11_vulkan_beta.firmware (linuxKernel.packages.linux_lqx.nvidia_x11_vulkan_beta.firmware)
- linuxPackages_lqx.nvidia_x11_vulkan_beta.lib32 (linuxKernel.packages.linux_lqx.nvidia_x11_vulkan_beta.lib32)
- linuxPackages_xanmod.nvidia_x11 (linuxKernel.packages.linux_xanmod.nvidia_x11, linuxPackages_xanmod.nvidia_x11_beta, linuxPackages_xanmod.nvidia_x11_latest, linuxPackages_xanmod.nvidia_x11_production)
- linuxPackages_xanmod.nvidia_x11.bin (linuxKernel.packages.linux_xanmod.nvidia_x11.bin, linuxPackages_xanmod.nvidia_x11_beta.bin, linuxPackages_xanmod.nvidia_x11_latest.bin, linuxPackages_xanmod.nvidia_x11_production.bin)
- linuxPackages_xanmod.nvidia_x11.firmware (linuxKernel.packages.linux_xanmod.nvidia_x11.firmware, linuxPackages_xanmod.nvidia_x11_beta.firmware, linuxPackages_xanmod.nvidia_x11_latest.firmware, linuxPackages_xanmod.nvidia_x11_production.firmware)
- linuxPackages_xanmod.nvidia_x11.lib32 (linuxKernel.packages.linux_xanmod.nvidia_x11.lib32, linuxPackages_xanmod.nvidia_x11_beta.lib32, linuxPackages_xanmod.nvidia_x11_latest.lib32, linuxPackages_xanmod.nvidia_x11_production.lib32)
- linuxPackages_xanmod.nvidia_x11_legacy535 (linuxKernel.packages.linux_xanmod.nvidia_x11_legacy535)
- linuxPackages_xanmod.nvidia_x11_legacy535.bin (linuxKernel.packages.linux_xanmod.nvidia_x11_legacy535.bin)
- linuxPackages_xanmod.nvidia_x11_legacy535.firmware (linuxKernel.packages.linux_xanmod.nvidia_x11_legacy535.firmware)
- linuxPackages_xanmod.nvidia_x11_legacy535.lib32 (linuxKernel.packages.linux_xanmod.nvidia_x11_legacy535.lib32)
- linuxPackages_xanmod.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_xanmod.nvidia_x11_vulkan_beta)
- linuxPackages_xanmod.nvidia_x11_vulkan_beta.bin (linuxKernel.packages.linux_xanmod.nvidia_x11_vulkan_beta.bin)
- linuxPackages_xanmod.nvidia_x11_vulkan_beta.firmware (linuxKernel.packages.linux_xanmod.nvidia_x11_vulkan_beta.firmware)
- linuxPackages_xanmod.nvidia_x11_vulkan_beta.lib32 (linuxKernel.packages.linux_xanmod.nvidia_x11_vulkan_beta.lib32)
- linuxPackages_xanmod_latest.nvidia_x11 (linuxKernel.packages.linux_xanmod_latest.nvidia_x11, linuxPackages_xanmod_latest.nvidia_x11_beta, linuxPackages_xanmod_latest.nvidia_x11_latest, linuxPackages_xanmod_latest.nvidia_x11_production, linuxPackages_xanmod_stable.nvidia_x11, linuxPackages_xanmod_stable.nvidia_x11_beta, linuxPackages_xanmod_stable.nvidia_x11_latest, linuxPackages_xanmod_stable.nvidia_x11_production)
- linuxPackages_xanmod_latest.nvidia_x11.bin (linuxKernel.packages.linux_xanmod_latest.nvidia_x11.bin, linuxPackages_xanmod_latest.nvidia_x11_beta.bin, linuxPackages_xanmod_latest.nvidia_x11_latest.bin, linuxPackages_xanmod_latest.nvidia_x11_production.bin, linuxPackages_xanmod_stable.nvidia_x11.bin, linuxPackages_xanmod_stable.nvidia_x11_beta.bin, linuxPackages_xanmod_stable.nvidia_x11_latest.bin, linuxPackages_xanmod_stable.nvidia_x11_production.bin)
- linuxPackages_xanmod_latest.nvidia_x11.firmware (linuxKernel.packages.linux_xanmod_latest.nvidia_x11.firmware, linuxPackages_xanmod_latest.nvidia_x11_beta.firmware, linuxPackages_xanmod_latest.nvidia_x11_latest.firmware, linuxPackages_xanmod_latest.nvidia_x11_production.firmware, linuxPackages_xanmod_stable.nvidia_x11.firmware, linuxPackages_xanmod_stable.nvidia_x11_beta.firmware, linuxPackages_xanmod_stable.nvidia_x11_latest.firmware, linuxPackages_xanmod_stable.nvidia_x11_production.firmware)
- linuxPackages_xanmod_latest.nvidia_x11.lib32 (linuxKernel.packages.linux_xanmod_latest.nvidia_x11.lib32, linuxPackages_xanmod_latest.nvidia_x11_beta.lib32, linuxPackages_xanmod_latest.nvidia_x11_latest.lib32, linuxPackages_xanmod_latest.nvidia_x11_production.lib32, linuxPackages_xanmod_stable.nvidia_x11.lib32, linuxPackages_xanmod_stable.nvidia_x11_beta.lib32, linuxPackages_xanmod_stable.nvidia_x11_latest.lib32, linuxPackages_xanmod_stable.nvidia_x11_production.lib32)
- linuxPackages_xanmod_latest.nvidia_x11_legacy535 (linuxKernel.packages.linux_xanmod_latest.nvidia_x11_legacy535, linuxPackages_xanmod_stable.nvidia_x11_legacy535)
- linuxPackages_xanmod_latest.nvidia_x11_legacy535.bin (linuxKernel.packages.linux_xanmod_latest.nvidia_x11_legacy535.bin, linuxPackages_xanmod_stable.nvidia_x11_legacy535.bin)
- linuxPackages_xanmod_latest.nvidia_x11_legacy535.firmware (linuxKernel.packages.linux_xanmod_latest.nvidia_x11_legacy535.firmware, linuxPackages_xanmod_stable.nvidia_x11_legacy535.firmware)
- linuxPackages_xanmod_latest.nvidia_x11_legacy535.lib32 (linuxKernel.packages.linux_xanmod_latest.nvidia_x11_legacy535.lib32, linuxPackages_xanmod_stable.nvidia_x11_legacy535.lib32)
- linuxPackages_xanmod_latest.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_xanmod_latest.nvidia_x11_vulkan_beta, linuxPackages_xanmod_stable.nvidia_x11_vulkan_beta)
- linuxPackages_xanmod_latest.nvidia_x11_vulkan_beta.bin (linuxKernel.packages.linux_xanmod_latest.nvidia_x11_vulkan_beta.bin, linuxPackages_xanmod_stable.nvidia_x11_vulkan_beta.bin)
- linuxPackages_xanmod_latest.nvidia_x11_vulkan_beta.firmware (linuxKernel.packages.linux_xanmod_latest.nvidia_x11_vulkan_beta.firmware, linuxPackages_xanmod_stable.nvidia_x11_vulkan_beta.firmware)
- linuxPackages_xanmod_latest.nvidia_x11_vulkan_beta.lib32 (linuxKernel.packages.linux_xanmod_latest.nvidia_x11_vulkan_beta.lib32, linuxPackages_xanmod_stable.nvidia_x11_vulkan_beta.lib32)
- linuxPackages_zen.nvidia_x11 (linuxKernel.packages.linux_zen.nvidia_x11, linuxPackages_zen.nvidia_x11_beta, linuxPackages_zen.nvidia_x11_latest, linuxPackages_zen.nvidia_x11_production)
- linuxPackages_zen.nvidia_x11.bin (linuxKernel.packages.linux_zen.nvidia_x11.bin, linuxPackages_zen.nvidia_x11_beta.bin, linuxPackages_zen.nvidia_x11_latest.bin, linuxPackages_zen.nvidia_x11_production.bin)
- linuxPackages_zen.nvidia_x11.firmware (linuxKernel.packages.linux_zen.nvidia_x11.firmware, linuxPackages_zen.nvidia_x11_beta.firmware, linuxPackages_zen.nvidia_x11_latest.firmware, linuxPackages_zen.nvidia_x11_production.firmware)
- linuxPackages_zen.nvidia_x11.lib32 (linuxKernel.packages.linux_zen.nvidia_x11.lib32, linuxPackages_zen.nvidia_x11_beta.lib32, linuxPackages_zen.nvidia_x11_latest.lib32, linuxPackages_zen.nvidia_x11_production.lib32)
- linuxPackages_zen.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_zen.nvidia_x11_vulkan_beta)
- linuxPackages_zen.nvidia_x11_vulkan_beta.bin (linuxKernel.packages.linux_zen.nvidia_x11_vulkan_beta.bin)
- linuxPackages_zen.nvidia_x11_vulkan_beta.firmware (linuxKernel.packages.linux_zen.nvidia_x11_vulkan_beta.firmware)
- linuxPackages_zen.nvidia_x11_vulkan_beta.lib32 (linuxKernel.packages.linux_zen.nvidia_x11_vulkan_beta.lib32)
- mangohud
- mangohud.doc
- mangohud.man
- mangojuice
- mfcj470dw-cupswrapper
- mfcj470dwlpr
- mfcj6510dw-cupswrapper
- mfcj6510dwlpr
- mfcl2700dncupswrapper
- minigalaxy
- minigalaxy.dist
- nero-umu
- openloco
- opentrack
- pipelight
- pkgsCross.aarch64-multiplatform.clickhouse-backup
- pkgsCross.aarch64-multiplatform.go
- pkgsCross.aarch64-multiplatform.syncthing
- pkgsCross.ppc64-elfv1.buildPackages.go
- pkgsCross.ppc64-elfv1.clickhouse-backup
- pkgsMusl.clickhouse-backup
- pkgsMusl.go
- pkgsMusl.syncthing
- pkgsStatic.clickhouse-backup
- pkgsStatic.go
- pkgsStatic.syncthing
- playonlinux
- prismlauncher
- prismlauncher-unwrapped
- protontricks
- protontricks.dist
- retroarch
- retroarch-bare
- slushload
- steam
- steam-run
- steam-run-free
- steam-tui
- steamcmd
- syncthing
- synthesia
- tailscale
- tailscale.derper
- tuxclocker
- tuxclocker-nvidia-plugin
- tuxclocker-plugins-with-unfree
- umu-launcher
- unigine-sanctuary
- unigine-tropics
- vkd3d
- vkd3d-proton
- vkd3d-proton.dev
- vkd3d.dev
- vkd3d.lib
- vtfedit
- winbox (winbox3)
- wine (winePackages.full, winePackages.stableFull)
- wine-staging (winePackages.stagingFull)
- wine-wayland (winePackages.waylandFull)
- winePackages.base (winePackages.stable)
- winePackages.minimal
- winePackages.staging
- winePackages.unstable
- winePackages.unstableFull
- winePackages.wayland
- wineWowPackages.base (wineWowPackages.stable)
- wineWowPackages.full (wineWowPackages.stableFull)
- wineWowPackages.minimal
- wineWowPackages.staging
- wineWowPackages.stagingFull
- wineWowPackages.unstable
- wineWowPackages.unstableFull
- wineWowPackages.wayland
- wineWowPackages.waylandFull
- wineWowPackages.yabridge
- wineasio
- xivlauncher
- yabridge
- yabridgectl
- zsnes
- zsnes2

---

Error logs: `x86_64-linux`

azahar
<pre>[ 93%] Building CXX object src/citra_qt/CMakeFiles/citra_qt.dir/configuration/configure_camera.cpp.o
[ 93%] Building CXX object src/citra_qt/CMakeFiles/citra_qt.dir/configuration/configure_enhancements.cpp.o
[ 93%] Building CXX object src/citra_qt/CMakeFiles/citra_qt.dir/configuration/configure_graphics.cpp.o
[ 93%] Building CXX object src/citra_qt/CMakeFiles/citra_qt.dir/configuration/configure_debug.cpp.o
[ 93%] Building CXX object src/citra_qt/CMakeFiles/citra_qt.dir/configuration/configure_dialog.cpp.o
[ 93%] Building CXX object src/citra_qt/CMakeFiles/citra_qt.dir/configuration/configure_layout.cpp.o
[ 93%] Building CXX object src/citra_qt/CMakeFiles/citra_qt.dir/configuration/configure_general.cpp.o
[ 93%] Building CXX object src/citra_qt/CMakeFiles/citra_qt.dir/configuration/configure_input.cpp.o
[ 94%] Building CXX object src/citra_qt/CMakeFiles/citra_qt.dir/configuration/configure_hotkeys.cpp.o
[ 94%] Building CXX object src/citra_qt/CMakeFiles/citra_qt.dir/configuration/configure_motion_touch.cpp.o
/build/source/src/citra_qt/bootmanager.cpp:42:10: fatal error: qpa/qplatformnativeinterface.h: No such file or directory
   42 | #include &lt;qpa/qplatformnativeinterface.h&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [src/citra_qt/CMakeFiles/citra_qt.dir/build.make:667: src/citra_qt/CMakeFiles/citra_qt.dir/bootmanager.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:2693: src/citra_qt/CMakeFiles/citra_qt.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 94%] Built target tests
make: *** [Makefile:146: all] Error 2</pre>

cemu
<pre>Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc&#x27;
to the PKG_CONFIG_PATH environment variable
Package &#x27;sysprof-capture-4&#x27;, required by &#x27;glib-2.0&#x27;, not found
-- Found GTK3: /nix/store/lxhh6p4v95g6k3qdavmw9dqq1j4m4kyx-gtk+3-3.24.49/lib/libgtk-3.so;/nix/store/lxhh6p4v95g6k3qdavmw9dqq1j4m4kyx-gtk+3-3.24.49/lib/libgdk-3.so;/nix/store/gy2kadbaqg5900zs2hlbipmahxafhxp0-zlib-1.3.1/lib/libz.so;/nix/store/a0q41jjrnsndpp3a5pxc98wa7cprzrir-pango-1.56.4/lib/libpangocairo-1.0.so;/nix/store/a0q41jjrnsndpp3a5pxc98wa7cprzrir-pango-1.56.4/lib/libpango-1.0.so;/nix/store/rxh95xi2gj2zzwr2sm925x930gv9l6k3-harfbuzz-12.1.0/lib/libharfbuzz.so;/nix/store/a0c0lpwnpg9bw9qpi8dljvh0i5gkqvc9-at-spi2-core-2.56.2/lib/libatk-1.0.so;/nix/store/vs2438n8k686a2bwy4s83dilak2qkzp3-cairo-1.18.4/lib/libcairo-gobject.so;/nix/store/vs2438n8k686a2bwy4s83dilak2qkzp3-cairo-1.18.4/lib/libcairo.so;/nix/store/fy27jwrqp20mp7l9ybmlvd5advdxwijy-gdk-pixbuf-2.42.12/lib/libgdk_pixbuf-2.0.so;/nix/store/gs3my0mchmdm5bxcwajaxj6vlzgx6g6b-glib-2.84.4/lib/libgio-2.0.so;/nix/store/gs3my0mchmdm5bxcwajaxj6vlzgx6g6b-glib-2.84.4/lib/libgobject-2.0.so;/nix/store/gs3my0mchmdm5bxcwajaxj6vlzgx6g6b-glib-2.84.4/lib/libglib-2.0.so (found version &quot;3.24.49&quot;)
-- Could NOT find bluez (missing: bluez_DIR)
-- Checking for one of the modules &#x27;bluez-1.0;bluez&#x27;
-- Found bluez: /nix/store/zczz9x7lh3kz3bszdgy9qrw17j8dmlx7-bluez-5.83/lib/libbluetooth.so (found version &quot;5.83&quot;)
-- Found OpenGL: /nix/store/3h3iba7b7a4qrwbvp0lfk8jnxy9aq2vz-libglvnd-1.7.0/lib/libOpenGL.so
CMake Error at dependencies/discord-rpc/CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

libretro.citra
<pre>-- [cryptopp] Performing Test CRYPTOPP_HAVE_AVX2 - Success
-- [cryptopp] Performing Test CRYPTOPP_HAVE_SHANI
-- [cryptopp] Performing Test CRYPTOPP_HAVE_SHANI - Success
-- [cryptopp] Platform: x86_64
-- [cryptopp] Compiler definitions:
-- [cryptopp] Compiler options:  -Wno-attributes -fno-devirtualize
-- [cryptopp] Build type: Release
-- Version: 10.1.1
-- Build type: Release
CMake Error at externals/xbyak/CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

libretro.dolphin
<pre>    fmtConfig.cmake
    fmt-config.cmake

  Add the installation prefix of &quot;fmt&quot; to CMAKE_PREFIX_PATH or set &quot;fmt_DIR&quot;
  to a directory containing one of the above files.  If &quot;fmt&quot; provides a
  separate development package or SDK, be sure it has been installed.

-- Using static fmt from Externals
CMake Error at Externals/fmt/CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

libretro.pcsx2
<pre>  &quot;cmake --help-policy CMP0177&quot; for policy details.  Use the cmake_policy
  command to set the policy and suppress this warning.
Call Stack (most recent call first):
  3rdparty/rapidyaml/rapidyaml/ext/c4core/cmake/c4Project.cmake:2643 (__c4_install_exports)
  3rdparty/rapidyaml/rapidyaml/CMakeLists.txt:79 (c4_install_exports)
This warning is for project developers.  Use -Wno-dev to suppress it.

-- The ASM compiler identification is GNU
-- Found assembler: /nix/store/lgm9r5iihma5bs57sm8y93pvxzjd0h8r-gcc-wrapper-14.3.0/bin/gcc
CMake Error at 3rdparty/libzip/libzip/CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

libretro.thepowdertoy
<pre>-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/lgm9r5iihma5bs57sm8y93pvxzjd0h8r-gcc-wrapper-14.3.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
CMake Error at externals/zlib/CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

libretro.tic80
<pre>Updating Autotools / GNU config script to a newer upstream version: ./core/vendor/libpng/config.sub
Updating Autotools / GNU config script to a newer upstream version: ./core/vendor/sdl2/build-scripts/config.sub
Updating Autotools / GNU config script to a newer upstream version: ./core/vendor/circle-stdlib/libs/circle-newlib/config.guess
Updating Autotools / GNU config script to a newer upstream version: ./core/vendor/circle-stdlib/libs/circle-newlib/winsup/config.guess
Updating Autotools / GNU config script to a newer upstream version: ./core/vendor/libpng/config.guess
Updating Autotools / GNU config script to a newer upstream version: ./core/vendor/sdl2/build-scripts/config.guess
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/g1ysn9zbljr94hvfc3r8qk2p24ng9546-libretro-tic80-0-unstable-2024-05-13/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/g1ysn9zbljr94hvfc3r8qk2p24ng9546-libretro-tic80-0-unstable-2024-05-13/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/g1ysn9zbljr94hvfc3r8qk2p24ng9546-libretro-tic80-0-unstable-2024-05-13/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/g1ysn9zbljr94hvfc3r8qk2p24ng9546-libretro-tic80-0-unstable-2024-05-13/share/doc/TIC-80 -DCMAKE_INSTALL_INFODIR=/nix/store/g1ysn9zbljr94hvfc3r8qk2p24ng9546-libretro-tic80-0-unstable-2024-05-13/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/g1ysn9zbljr94hvfc3r8qk2p24ng9546-libretro-tic80-0-unstable-2024-05-13/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/g1ysn9zbljr94hvfc3r8qk2p24ng9546-libretro-tic80-0-unstable-2024-05-13/include -DCMAKE_INSTALL_SBINDIR=/nix/store/g1ysn9zbljr94hvfc3r8qk2p24ng9546-libretro-tic80-0-unstable-2024-05-13/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/g1ysn9zbljr94hvfc3r8qk2p24ng9546-libretro-tic80-0-unstable-2024-05-13/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/g1ysn9zbljr94hvfc3r8qk2p24ng9546-libretro-tic80-0-unstable-2024-05-13/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/lgm9r5iihma5bs57sm8y93pvxzjd0h8r-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/lgm9r5iihma5bs57sm8y93pvxzjd0h8r-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/lgm9r5iihma5bs57sm8y93pvxzjd0h8r-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/g1ysn9zbljr94hvfc3r8qk2p24ng9546-libretro-tic80-0-unstable-2024-05-13 -DBUILD_LIBRETRO=ON -DBUILD_DEMO_CARTS=OFF -DBUILD_PRO=OFF -DBUILD_PLAYER=OFF -DBUILD_SDL=OFF -DBUILD_SOKOL=OFF
CMake Error at CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

linuxPackages_latest.nvidia_x11_legacy535
<pre>      |         struct drm_mode_fb_cmd2 *
In file included from /nix/store/8yhlip28sh6dldx4cy6ycbn4f43vvhyz-linux-6.17.1-dev/lib/modules/6.17.1/source/include/drm/drm_atomic_helper.h:33,
                 from nvidia-drm/nvidia-drm-helper.h:186,
                 from nvidia-drm/nvidia-drm-fb.c:32:
/nix/store/8yhlip28sh6dldx4cy6ycbn4f43vvhyz-linux-6.17.1-dev/lib/modules/6.17.1/source/include/drm/drm_modeset_helper.h:37:67: note: expected &#x27;const struct drm_format_info *&#x27; but argument is of type &#x27;struct drm_mode_fb_cmd2 *&#x27;
   37 |                                     const struct drm_format_info *info,
      |                                     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~
nvidia-drm/nvidia-drm-fb.c:257:5: error: too few arguments to function &#x27;drm_helper_mode_fill_fb_struct&#x27;
  257 |     drm_helper_mode_fill_fb_struct(
      |     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/8yhlip28sh6dldx4cy6ycbn4f43vvhyz-linux-6.17.1-dev/lib/modules/6.17.1/source/include/drm/drm_modeset_helper.h:35:6: note: declared here
   35 | void drm_helper_mode_fill_fb_struct(struct drm_device *dev,
      |      ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
make[4]: *** [/nix/store/8yhlip28sh6dldx4cy6ycbn4f43vvhyz-linux-6.17.1-dev/lib/modules/6.17.1/source/scripts/Makefile.build:287: nvidia-drm/nvidia-drm-fb.o] Error 1
make[3]: *** [/nix/store/8yhlip28sh6dldx4cy6ycbn4f43vvhyz-linux-6.17.1-dev/lib/modules/6.17.1/source/Makefile:2011: .] Error 2
make[2]: *** [/nix/store/8yhlip28sh6dldx4cy6ycbn4f43vvhyz-linux-6.17.1-dev/lib/modules/6.17.1/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/build/NVIDIA-Linux-x86_64-535.261.03/kernel&#x27;
make[1]: *** [Makefile:248: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/8yhlip28sh6dldx4cy6ycbn4f43vvhyz-linux-6.17.1-dev/lib/modules/6.17.1/source&#x27;
make: *** [Makefile:112: modules] Error 2</pre>

linuxPackages_zen.nvidia_x11_legacy535
<pre>      |         struct drm_mode_fb_cmd2 *
In file included from /nix/store/wxgsan3qckk2ly6djxjdwi2w5nnz87hx-linux-zen-6.17-dev/lib/modules/6.17.0-zen1/source/include/drm/drm_atomic_helper.h:33,
                 from nvidia-drm/nvidia-drm-helper.h:186,
                 from nvidia-drm/nvidia-drm-fb.c:32:
/nix/store/wxgsan3qckk2ly6djxjdwi2w5nnz87hx-linux-zen-6.17-dev/lib/modules/6.17.0-zen1/source/include/drm/drm_modeset_helper.h:37:67: note: expected &#x27;const struct drm_format_info *&#x27; but argument is of type &#x27;struct drm_mode_fb_cmd2 *&#x27;
   37 |                                     const struct drm_format_info *info,
      |                                     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~
nvidia-drm/nvidia-drm-fb.c:257:5: error: too few arguments to function &#x27;drm_helper_mode_fill_fb_struct&#x27;
  257 |     drm_helper_mode_fill_fb_struct(
      |     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/wxgsan3qckk2ly6djxjdwi2w5nnz87hx-linux-zen-6.17-dev/lib/modules/6.17.0-zen1/source/include/drm/drm_modeset_helper.h:35:6: note: declared here
   35 | void drm_helper_mode_fill_fb_struct(struct drm_device *dev,
      |      ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
make[4]: *** [/nix/store/wxgsan3qckk2ly6djxjdwi2w5nnz87hx-linux-zen-6.17-dev/lib/modules/6.17.0-zen1/source/scripts/Makefile.build:287: nvidia-drm/nvidia-drm-fb.o] Error 1
make[3]: *** [/nix/store/wxgsan3qckk2ly6djxjdwi2w5nnz87hx-linux-zen-6.17-dev/lib/modules/6.17.0-zen1/source/Makefile:2009: .] Error 2
make[2]: *** [/nix/store/wxgsan3qckk2ly6djxjdwi2w5nnz87hx-linux-zen-6.17-dev/lib/modules/6.17.0-zen1/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/build/NVIDIA-Linux-x86_64-535.261.03/kernel&#x27;
make[1]: *** [Makefile:248: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/wxgsan3qckk2ly6djxjdwi2w5nnz87hx-linux-zen-6.17-dev/lib/modules/6.17.0-zen1/source&#x27;
make: *** [Makefile:112: modules] Error 2</pre>

q4wine
<pre>-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/lgm9r5iihma5bs57sm8y93pvxzjd0h8r-gcc-wrapper-14.3.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/lgm9r5iihma5bs57sm8y93pvxzjd0h8r-gcc-wrapper-14.3.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
CMake Error at CMakeLists.txt:3 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

taisei
<pre>    with self._build_wrapper(code, env, extra_args, dependencies, mode, disable_cache=disable_cache) as p:
         ~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/jdjmczk0i01kb6x93hlhkqph92v8v7kr-python3-3.13.8/lib/python3.13/contextlib.py&quot;, line 141, in __enter__
    return next(self.gen)
  File &quot;/nix/store/1gm9d0f5vyqnixq6cmm80wxidy3m62hm-meson-1.9.1/lib/python3.13/site-packages/mesonbuild/compilers/compilers.py&quot;, line 1328, in _build_wrapper
    args = self.build_wrapper_args(env, extra_args, dependencies, mode)
  File &quot;/nix/store/1gm9d0f5vyqnixq6cmm80wxidy3m62hm-meson-1.9.1/lib/python3.13/site-packages/mesonbuild/compilers/mixins/clike.py&quot;, line 405, in build_wrapper_args
    extra_args = mesonlib.listify([e(mode) if callable(e) else e for e in extra_args])
                                   ~^^^^^^
  File &quot;/nix/store/1gm9d0f5vyqnixq6cmm80wxidy3m62hm-meson-1.9.1/lib/python3.13/site-packages/mesonbuild/interpreter/compiler.py&quot;, line 239, in _determine_args
    args += self.compiler.get_option_compile_args(None, self.interpreter.environment, self.subproject)
            ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/1gm9d0f5vyqnixq6cmm80wxidy3m62hm-meson-1.9.1/lib/python3.13/site-packages/mesonbuild/compilers/cpp.py&quot;, line 501, in get_option_compile_args
    assert isinstance(rtti, bool)
           ~~~~~~~~~~^^^^^^^^^^^^
AssertionError

subprojects/basis_universal/meson.build:91:6: ERROR: Unhandled python exception

    This is a Meson bug and should be reported!</pre>

xpraWithNvenc
<pre>
/nix/store/6y4jbxk25n15qimiri3a7j70h95x693j-glibc-2.40-66-dev/include/bits/stdio2.h(305): error: linkage specification is incompatible with previous &quot;fgets&quot; (declared at line 654 of /nix/store/6y4jbxk25n15qimiri3a7j70h95x693j-glibc-2.40-66-dev/include/stdio.h)
  fgets (char * __restrict const __attribute__ ((__pass_object_size__ (2 &gt; 1))) __s, int __n,
  ^

/nix/store/6y4jbxk25n15qimiri3a7j70h95x693j-glibc-2.40-66-dev/include/bits/stdio2.h(322): error: linkage specification is incompatible with previous &quot;fread&quot; (declared at line 728 of /nix/store/6y4jbxk25n15qimiri3a7j70h95x693j-glibc-2.40-66-dev/include/stdio.h)
  fread (void * __restrict const __attribute__ ((__pass_object_size__ (2 &gt; 1))) __ptr,
  ^

/nix/store/6y4jbxk25n15qimiri3a7j70h95x693j-glibc-2.40-66-dev/include/bits/stdio2.h(342): error: linkage specification is incompatible with previous &quot;fgets_unlocked&quot; (declared at line 677 of /nix/store/6y4jbxk25n15qimiri3a7j70h95x693j-glibc-2.40-66-dev/include/stdio.h)
  fgets_unlocked (char * __restrict const __attribute__ ((__pass_object_size__ (2 &gt; 1))) __s,
  ^

/nix/store/6y4jbxk25n15qimiri3a7j70h95x693j-glibc-2.40-66-dev/include/bits/stdio2.h(362): error: linkage specification is incompatible with previous &quot;fread_unlocked&quot; (declared at line 756 of /nix/store/6y4jbxk25n15qimiri3a7j70h95x693j-glibc-2.40-66-dev/include/stdio.h)
  fread_unlocked (void * __restrict const __attribute__ ((__pass_object_size__ (0))) __ptr,
  ^

21 errors detected in the compilation of &quot;fs/share/xpra/cuda/BGRX_to_YUV444.cu&quot;.

failed to rebuild the cuda kernels [&#x27;XRGB_to_NV12&#x27;, &#x27;XRGB_to_YUV444&#x27;, &#x27;BGRX_to_NV12&#x27;, &#x27;BGRX_to_YUV444&#x27;, &#x27;BGRX_to_RGB&#x27;, &#x27;RGBX_to_RGB&#x27;, &#x27;RGBA_to_RGBAP&#x27;, &#x27;BGRA_to_RGBAP&#x27;]</pre>
