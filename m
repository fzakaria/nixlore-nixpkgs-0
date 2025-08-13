From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.production: 570.181 -> 580.76.05
Date: Wed, 13 Aug 2025 12:13:03 +0000
Message-ID: <433366.c3183601374@nixpkgs.nixlore.dev>
In-Reply-To: <433366@nixpkgs.nixlore.dev>
References: <433366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433366#issuecomment-3183601374
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 433366 --extra-nixpkgs-config '{ nvidia.acceptLicense = true; }' --checkout commit --skip-package-regex .+_libre.+`
Commit: `e4e79558e3eef87c6214e4a431586aa3fe1553c4`

---
### `x86_64-linux`

  :fast_forward: 5 packages marked as broken and skipped:

- linuxKernel.packages.linux_5_4_hardened.nvidia_x11
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11.bin
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11.firmware
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11.lib32
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_beta_open

  :x: 2 packages failed to build:

- xpraWithNvenc
- xpraWithNvenc.dist

  :white_check_mark: 105 packages built:

- bottles
- bottles-unwrapped
- bumblebee
- gl-gsync-demo
- gwe
- libvibrant
- linuxKernel.packages.linux_5_10.nvidia_x11
- linuxKernel.packages.linux_5_10.nvidia_x11.bin
- linuxKernel.packages.linux_5_10.nvidia_x11.firmware
- linuxKernel.packages.linux_5_10.nvidia_x11.lib32
- linuxKernel.packages.linux_5_10.nvidia_x11_beta_open
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11.bin
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11.firmware
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11.lib32
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11_beta_open
- linuxKernel.packages.linux_5_15.nvidia_x11
- linuxKernel.packages.linux_5_15.nvidia_x11.bin
- linuxKernel.packages.linux_5_15.nvidia_x11.firmware
- linuxKernel.packages.linux_5_15.nvidia_x11.lib32
- linuxKernel.packages.linux_5_15.nvidia_x11_beta_open
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11.bin
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11.firmware
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11.lib32
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11_beta_open
- linuxKernel.packages.linux_5_4.nvidia_x11
- linuxKernel.packages.linux_5_4.nvidia_x11.bin
- linuxKernel.packages.linux_5_4.nvidia_x11.firmware
- linuxKernel.packages.linux_5_4.nvidia_x11.lib32
- linuxKernel.packages.linux_5_4.nvidia_x11_beta_open
- linuxKernel.packages.linux_6_1.nvidia_x11
- linuxKernel.packages.linux_6_1.nvidia_x11.bin
- linuxKernel.packages.linux_6_1.nvidia_x11.firmware
- linuxKernel.packages.linux_6_1.nvidia_x11.lib32
- linuxKernel.packages.linux_6_1.nvidia_x11_beta_open
- linuxKernel.packages.linux_6_12.nvidia_x11
- linuxKernel.packages.linux_6_12.nvidia_x11.bin
- linuxKernel.packages.linux_6_12.nvidia_x11.firmware
- linuxKernel.packages.linux_6_12.nvidia_x11.lib32
- linuxKernel.packages.linux_6_12.nvidia_x11_beta_open
- linuxKernel.packages.linux_hardened.nvidia_x11 (linuxKernel.packages.linux_6_12_hardened.nvidia_x11)
- linuxKernel.packages.linux_hardened.nvidia_x11.bin (linuxKernel.packages.linux_6_12_hardened.nvidia_x11.bin)
- linuxKernel.packages.linux_hardened.nvidia_x11.firmware (linuxKernel.packages.linux_6_12_hardened.nvidia_x11.firmware)
- linuxKernel.packages.linux_hardened.nvidia_x11.lib32 (linuxKernel.packages.linux_6_12_hardened.nvidia_x11.lib32)
- linuxKernel.packages.linux_hardened.nvidia_x11_beta_open (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_beta_open)
- linuxKernel.packages.linux_6_15.nvidia_x11
- linuxKernel.packages.linux_6_15.nvidia_x11.bin
- linuxKernel.packages.linux_6_15.nvidia_x11.firmware
- linuxKernel.packages.linux_6_15.nvidia_x11.lib32
- linuxKernel.packages.linux_6_15.nvidia_x11_beta_open
- linuxKernel.packages.linux_6_16.nvidia_x11
- linuxKernel.packages.linux_6_16.nvidia_x11.bin
- linuxKernel.packages.linux_6_16.nvidia_x11.firmware
- linuxKernel.packages.linux_6_16.nvidia_x11.lib32
- linuxKernel.packages.linux_6_16.nvidia_x11_beta_open
- linuxKernel.packages.linux_6_1_hardened.nvidia_x11
- linuxKernel.packages.linux_6_1_hardened.nvidia_x11.bin
- linuxKernel.packages.linux_6_1_hardened.nvidia_x11.firmware
- linuxKernel.packages.linux_6_1_hardened.nvidia_x11.lib32
- linuxKernel.packages.linux_6_1_hardened.nvidia_x11_beta_open
- linuxKernel.packages.linux_6_6.nvidia_x11
- linuxKernel.packages.linux_6_6.nvidia_x11.bin
- linuxKernel.packages.linux_6_6.nvidia_x11.firmware
- linuxKernel.packages.linux_6_6.nvidia_x11.lib32
- linuxKernel.packages.linux_6_6.nvidia_x11_beta_open
- linuxKernel.packages.linux_6_6_hardened.nvidia_x11
- linuxKernel.packages.linux_6_6_hardened.nvidia_x11.bin
- linuxKernel.packages.linux_6_6_hardened.nvidia_x11.firmware
- linuxKernel.packages.linux_6_6_hardened.nvidia_x11.lib32
- linuxKernel.packages.linux_6_6_hardened.nvidia_x11_beta_open
- linuxKernel.packages.linux_lqx.nvidia_x11
- linuxKernel.packages.linux_lqx.nvidia_x11.bin
- linuxKernel.packages.linux_lqx.nvidia_x11.firmware
- linuxKernel.packages.linux_lqx.nvidia_x11.lib32
- linuxKernel.packages.linux_lqx.nvidia_x11_beta_open
- linuxKernel.packages.linux_xanmod.nvidia_x11
- linuxKernel.packages.linux_xanmod.nvidia_x11.bin
- linuxKernel.packages.linux_xanmod.nvidia_x11.firmware
- linuxKernel.packages.linux_xanmod.nvidia_x11.lib32
- linuxKernel.packages.linux_xanmod.nvidia_x11_beta_open
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11 (linuxKernel.packages.linux_xanmod_stable.nvidia_x11)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11.bin (linuxKernel.packages.linux_xanmod_stable.nvidia_x11.bin)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11.firmware (linuxKernel.packages.linux_xanmod_stable.nvidia_x11.firmware)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11.lib32 (linuxKernel.packages.linux_xanmod_stable.nvidia_x11.lib32)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_beta_open (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_beta_open)
- linuxKernel.packages.linux_zen.nvidia_x11
- linuxKernel.packages.linux_zen.nvidia_x11.bin
- linuxKernel.packages.linux_zen.nvidia_x11.firmware
- linuxKernel.packages.linux_zen.nvidia_x11.lib32
- linuxKernel.packages.linux_zen.nvidia_x11_beta_open
- mangohud
- mangohud.doc
- mangohud.man
- mangojuice
- monitor
- nero-umu
- nixpkgs-manual
- nvfancontrol
- primus
- tuxclocker
- tuxclocker-nvidia-plugin
- tuxclocker-plugins-with-unfree
- vibrantlinux
- xfce.xfce4-sensors-plugin

---

Error logs: `x86_64-linux`

xpraWithNvenc
<pre>
/nix/store/74qjr01q87nwfl0dbsr1s45p8crw3q1f-glibc-2.40-66-dev/include/bits/stdio2.h(305): error: linkage specification is incompatible with previous "fgets" (declared at line 654 of /nix/store/74qjr01q87nwfl0dbsr1s45p8crw3q1f-glibc-2.40-66-dev/include/stdio.h)
  fgets (char * __restrict const __attribute__ ((__pass_object_size__ (2 > 1))) __s, int __n,
  ^

/nix/store/74qjr01q87nwfl0dbsr1s45p8crw3q1f-glibc-2.40-66-dev/include/bits/stdio2.h(322): error: linkage specification is incompatible with previous "fread" (declared at line 728 of /nix/store/74qjr01q87nwfl0dbsr1s45p8crw3q1f-glibc-2.40-66-dev/include/stdio.h)
  fread (void * __restrict const __attribute__ ((__pass_object_size__ (2 > 1))) __ptr,
  ^

/nix/store/74qjr01q87nwfl0dbsr1s45p8crw3q1f-glibc-2.40-66-dev/include/bits/stdio2.h(342): error: linkage specification is incompatible with previous "fgets_unlocked" (declared at line 677 of /nix/store/74qjr01q87nwfl0dbsr1s45p8crw3q1f-glibc-2.40-66-dev/include/stdio.h)
  fgets_unlocked (char * __restrict const __attribute__ ((__pass_object_size__ (2 > 1))) __s,
  ^

/nix/store/74qjr01q87nwfl0dbsr1s45p8crw3q1f-glibc-2.40-66-dev/include/bits/stdio2.h(362): error: linkage specification is incompatible with previous "fread_unlocked" (declared at line 756 of /nix/store/74qjr01q87nwfl0dbsr1s45p8crw3q1f-glibc-2.40-66-dev/include/stdio.h)
  fread_unlocked (void * __restrict const __attribute__ ((__pass_object_size__ (0))) __ptr,
  ^

21 errors detected in the compilation of "fs/share/xpra/cuda/BGRX_to_RGB.cu".

failed to rebuild the cuda kernels ['XRGB_to_NV12', 'XRGB_to_YUV444', 'BGRX_to_NV12', 'BGRX_to_YUV444', 'BGRX_to_RGB', 'RGBX_to_RGB', 'RGBA_to_RGBAP', 'BGRA_to_RGBAP']</pre>
