From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] virtualbox: 7.1.12 -> 7.2.0
Date: Tue, 26 Aug 2025 18:37:34 +0000
Message-ID: <435491.c3225293359@nixpkgs.nixlore.dev>
In-Reply-To: <435491@nixpkgs.nixlore.dev>
References: <435491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435491#issuecomment-3225293359
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 435491`
Commit: `d701a508dc40ecc6349f88c8d8e960643af962ea`

---
### `x86_64-linux`

  :fast_forward: 20 packages marked as broken and skipped:

- linuxKernel.packages.linux_5_10_hardened.virtualbox
- linuxKernel.packages.linux_5_10_hardened.virtualboxGuestAdditions
- linuxKernel.packages.linux_5_15_hardened.virtualbox
- linuxKernel.packages.linux_5_15_hardened.virtualboxGuestAdditions
- linuxKernel.packages.linux_6_1_hardened.virtualbox
- linuxKernel.packages.linux_6_1_hardened.virtualboxGuestAdditions
- linuxKernel.packages.linux_6_6_hardened.virtualbox
- linuxKernel.packages.linux_6_6_hardened.virtualboxGuestAdditions
- linuxPackages_5_10_hardened.virtualbox
- linuxPackages_5_10_hardened.virtualboxGuestAdditions
- linuxPackages_5_15_hardened.virtualbox
- linuxPackages_5_15_hardened.virtualboxGuestAdditions
- linuxPackages_6_12_hardened.virtualbox
- linuxPackages_6_12_hardened.virtualboxGuestAdditions
- linuxPackages_6_1_hardened.virtualbox
- linuxPackages_6_1_hardened.virtualboxGuestAdditions
- linuxPackages_6_6_hardened.virtualbox
- linuxPackages_6_6_hardened.virtualboxGuestAdditions
- linuxPackages_hardened.virtualbox
- linuxPackages_hardened.virtualboxGuestAdditions

  :x: 24 packages failed to build:

- linuxKernel.packages.linux_5_10.virtualbox
- linuxKernel.packages.linux_5_15.virtualbox
- linuxKernel.packages.linux_5_4.virtualbox
- linuxKernel.packages.linux_6_1.virtualbox
- linuxPackages.virtualbox (linuxKernel.packages.linux_6_12.virtualbox)
- linuxKernel.packages.linux_hardened.virtualbox (linuxKernel.packages.linux_6_12_hardened.virtualbox)
- linuxKernel.packages.linux_6_15.virtualbox
- linuxPackages_latest.virtualbox (linuxKernel.packages.linux_6_16.virtualbox)
- linuxKernel.packages.linux_6_6.virtualbox
- linuxPackages_latest-libre.virtualbox (linuxKernel.packages.linux_latest_libre.virtualbox)
- linuxPackages-libre.virtualbox (linuxKernel.packages.linux_libre.virtualbox)
- linuxPackages_lqx.virtualbox (linuxKernel.packages.linux_lqx.virtualbox)
- linuxPackages_xanmod.virtualbox (linuxKernel.packages.linux_xanmod.virtualbox)
- linuxPackages_xanmod_latest.virtualbox (linuxKernel.packages.linux_xanmod_latest.virtualbox, linuxPackages_xanmod_stable.virtualbox)
- linuxPackages_zen.virtualbox (linuxKernel.packages.linux_zen.virtualbox)
- virtualbox
- virtualbox.modsrc
- virtualboxHardened
- virtualboxHardened.modsrc
- virtualboxHeadless
- virtualboxHeadless.modsrc
- virtualboxKvm
- virtualboxWithExtpack
- virtualboxWithExtpack.modsrc

  :white_check_mark: 16 packages built:

- linuxKernel.packages.linux_5_10.virtualboxGuestAdditions
- linuxKernel.packages.linux_5_15.virtualboxGuestAdditions
- linuxKernel.packages.linux_5_4.virtualboxGuestAdditions
- linuxKernel.packages.linux_6_1.virtualboxGuestAdditions
- linuxPackages.virtualboxGuestAdditions (linuxKernel.packages.linux_6_12.virtualboxGuestAdditions)
- linuxKernel.packages.linux_hardened.virtualboxGuestAdditions (linuxKernel.packages.linux_6_12_hardened.virtualboxGuestAdditions)
- linuxKernel.packages.linux_6_15.virtualboxGuestAdditions
- linuxPackages_latest.virtualboxGuestAdditions (linuxKernel.packages.linux_6_16.virtualboxGuestAdditions)
- linuxKernel.packages.linux_6_6.virtualboxGuestAdditions
- linuxPackages_latest-libre.virtualboxGuestAdditions (linuxKernel.packages.linux_latest_libre.virtualboxGuestAdditions)
- linuxPackages-libre.virtualboxGuestAdditions (linuxKernel.packages.linux_libre.virtualboxGuestAdditions)
- linuxPackages_lqx.virtualboxGuestAdditions (linuxKernel.packages.linux_lqx.virtualboxGuestAdditions)
- linuxPackages_xanmod.virtualboxGuestAdditions (linuxKernel.packages.linux_xanmod.virtualboxGuestAdditions)
- linuxPackages_xanmod_latest.virtualboxGuestAdditions (linuxKernel.packages.linux_xanmod_latest.virtualboxGuestAdditions, linuxPackages_xanmod_stable.virtualboxGuestAdditions)
- linuxPackages_zen.virtualboxGuestAdditions (linuxKernel.packages.linux_zen.virtualboxGuestAdditions)
- virtualboxExtpack

---

Error logs: `x86_64-linux`

virtualbox
<pre>applying patch /nix/store/amwihi725r6mxhxh19g0h440h98981wi-fix-sdl.patch
patching file configure
Hunk #1 succeeded at 1150 (offset -34 lines).
patching file src/VBox/Frontends/VBoxSDL/Framebuffer.cpp
patching file src/VBox/Frontends/VBoxSDL/Makefile.kmk
Hunk #1 succeeded at 76 (offset -3 lines).
patching file src/VBox/Frontends/VBoxSDL/VBoxSDL.cpp
patching file src/VBox/Frontends/VBoxSDL/VBoxSDL.h
applying patch /nix/store/kn93agw9fxa8788llwrjfacg1ngkm9qc-16-no-update.patch
patching file doc/manual/en_US/dita/topics/preferences.dita
Hunk #1 FAILED at 31.
1 out of 1 hunk FAILED -- saving rejects to file doc/manual/en_US/dita/topics/preferences.dita.rej
patching file src/VBox/Frontends/VirtualBox/src/extradata/UIExtraDataManager.cpp
patching file src/VBox/Frontends/VirtualBox/src/settings/UIAdvancedSettingsDialogSpecific.cpp
Hunk #1 succeeded at 50 (offset 1 line).
Hunk #2 succeeded at 99 (offset 1 line).
Hunk #3 succeeded at 110 (offset 1 line).
Hunk #4 FAILED at 219.
Hunk #5 FAILED at 248.
2 out of 5 hunks FAILED -- saving rejects to file src/VBox/Frontends/VirtualBox/src/settings/UIAdvancedSettingsDialogSpecific.cpp.rej</pre>

virtualboxHeadless
<pre>patching file src/VBox/Main/src-all/MachineLaunchVMCommonWorker.cpp
patching file src/VBox/Main/src-server/NetworkServiceRunner.cpp
patching file src/VBox/Main/src-server/generic/NetIf-generic.cpp
patching file src/VBox/Runtime/r3/path.cpp
patching file src/VBox/Runtime/r3/process.cpp
applying patch /nix/store/ii0z8j7h81mp2jli7b8ar4cwb7gwp8fb-extra_symbols.patch
patching file src/VBox/HostDrivers/linux/Makefile
Hunk #1 succeeded at 117 (offset 18 lines).
applying patch /nix/store/9hl0ap82np2i6h90197iskcz37fcndpv-qt-dependency-paths.patch
patching file kBuild/units/qt6.kmk
applying patch /nix/store/18r73z86bq3pwkb6fm024z0v56rw6x6v-fix-audio-driver-loading.patch
patching file src/VBox/Devices/Audio/DrvHostAudioAlsaStubs.cpp
Hunk #1 succeeded at 326 (offset 68 lines).
patching file src/VBox/Devices/Audio/DrvHostAudioPulseAudioStubs.cpp
patch unexpectedly ends in middle of line
Hunk #1 succeeded at 342 with fuzz 1 (offset 10 lines).
applying patch /nix/store/yvyb6ig0h3mlq8yiyy92q6wbdjmmy16k-fix-graphics-driver-loading.patch
patching file src/VBox/Devices/Graphics/DevVGA-SVGA3d-dx-dx11.cpp
Hunk #1 FAILED at 3376.
1 out of 1 hunk FAILED -- saving rejects to file src/VBox/Devices/Graphics/DevVGA-SVGA3d-dx-dx11.cpp.rej</pre>
