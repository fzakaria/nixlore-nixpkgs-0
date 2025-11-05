From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.production: 580.95.05 -> 580.105.08
Date: Wed, 05 Nov 2025 14:43:00 +0000
Message-ID: <458635.c3491607856@nixpkgs.nixlore.dev>
In-Reply-To: <458635@nixpkgs.nixlore.dev>
References: <458635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458635#issuecomment-3491607856
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 458635 --extra-nixpkgs-config '{ nvidia.acceptLicense = true; }' --checkout commit --skip-package-regex .+_libre.+`
Commit: `5ec970a3320cf8a63a36e8eeea69f5b7f77c89fc`

---
### `x86_64-linux`

  :fast_forward: 24 packages marked as broken and skipped:

- haskellPackages.Obsidian
- haskellPackages.Obsidian.doc
- haskellPackages.accelerate-bignum
- haskellPackages.accelerate-bignum.doc
- haskellPackages.accelerate-blas
- haskellPackages.accelerate-blas.doc
- haskellPackages.accelerate-cublas
- haskellPackages.accelerate-cublas.doc
- haskellPackages.accelerate-cuda
- haskellPackages.accelerate-cuda.data
- haskellPackages.accelerate-cuda.doc
- haskellPackages.accelerate-cufft
- haskellPackages.accelerate-cufft.doc
- haskellPackages.accelerate-examples
- haskellPackages.accelerate-examples.doc
- haskellPackages.accelerate-fft
- haskellPackages.accelerate-fft.doc
- haskellPackages.accelerate-fourier-benchmark
- haskellPackages.accelerate-fourier-benchmark.doc
- haskellPackages.accelerate-kullback-liebler
- haskellPackages.accelerate-llvm-ptx
- haskellPackages.accelerate-llvm-ptx.doc
- haskellPackages.wigner-ville-accelerate
- haskellPackages.wigner-ville-accelerate.doc

  :x: 16 packages failed to build:

- haskellPackages.cublas
- haskellPackages.cublas.doc
- haskellPackages.cuda
- haskellPackages.cuda.doc
- haskellPackages.cufft
- haskellPackages.cufft.doc
- haskellPackages.cusolver
- haskellPackages.cusolver.doc
- haskellPackages.cusparse
- haskellPackages.cusparse.doc
- haskellPackages.libnvvm
- haskellPackages.libnvvm.doc
- haskellPackages.nvvm
- haskellPackages.nvvm.doc
- xpraWithNvenc
- xpraWithNvenc.dist

  :white_check_mark: 77 packages built:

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
- linuxKernel.packages.linux_5_15.nvidia_x11
- linuxKernel.packages.linux_5_15.nvidia_x11.bin
- linuxKernel.packages.linux_5_15.nvidia_x11.firmware
- linuxKernel.packages.linux_5_15.nvidia_x11.lib32
- linuxKernel.packages.linux_5_15.nvidia_x11_beta_open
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
- linuxKernel.packages.linux_6_17.nvidia_x11
- linuxKernel.packages.linux_6_17.nvidia_x11.bin
- linuxKernel.packages.linux_6_17.nvidia_x11.firmware
- linuxKernel.packages.linux_6_17.nvidia_x11.lib32
- linuxKernel.packages.linux_6_17.nvidia_x11_beta_open
- linuxKernel.packages.linux_6_6.nvidia_x11
- linuxKernel.packages.linux_6_6.nvidia_x11.bin
- linuxKernel.packages.linux_6_6.nvidia_x11.firmware
- linuxKernel.packages.linux_6_6.nvidia_x11.lib32
- linuxKernel.packages.linux_6_6.nvidia_x11_beta_open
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
- nero-umu
- nixpkgs-manual
- nvfancontrol
- pantheon.elementary-greeter
- pantheon.elementary-monitor
- pantheon.wingpanel-with-indicators
- primus
- tuxclocker
- tuxclocker-nvidia-plugin
- tuxclocker-plugins-with-unfree
- vibrantlinux
- xfce.xfce4-sensors-plugin

---

Error logs: `x86_64-linux`

haskellPackages.cuda
<pre>        Actual: String
    • In the expression: "chs"
      In the first argument of ‘(:)’, namely ‘("chs", ppC2hs)’
      In the expression:
        ("chs", ppC2hs) : filter (\ x -> fst x /= "chs") preprocessors
   |
90 |         , hookedPreProcessors = ("chs", ppC2hs) : filter (\x -> fst x /= "chs") preprocessors
   |                                  ^^^^^

Setup.hs:90:74: error: [8;;https://errors.haskell.org/messages/GHC-83865GHC-838658;;]
    • Couldn't match type ‘[Char]’ with ‘Suffix’
      Expected: Suffix
        Actual: String
    • In the second argument of ‘(/=)’, namely ‘"chs"’
      In the expression: fst x /= "chs"
      In the first argument of ‘filter’, namely ‘(\ x -> fst x /= "chs")’
   |
90 |         , hookedPreProcessors = ("chs", ppC2hs) : filter (\x -> fst x /= "chs") preprocessors
   |                                                                          ^^^^^
</pre>

xpraWithNvenc
<pre>
/nix/store/0vqrw0y515015i3065r9s00jcp1cd4hy-glibc-2.40-66-dev/include/bits/stdio2.h(305): error: linkage specification is incompatible with previous "fgets" (declared at line 654 of /nix/store/0vqrw0y515015i3065r9s00jcp1cd4hy-glibc-2.40-66-dev/include/stdio.h)
  fgets (char * __restrict const __attribute__ ((__pass_object_size__ (2 > 1))) __s, int __n,
  ^

/nix/store/0vqrw0y515015i3065r9s00jcp1cd4hy-glibc-2.40-66-dev/include/bits/stdio2.h(322): error: linkage specification is incompatible with previous "fread" (declared at line 728 of /nix/store/0vqrw0y515015i3065r9s00jcp1cd4hy-glibc-2.40-66-dev/include/stdio.h)
  fread (void * __restrict const __attribute__ ((__pass_object_size__ (2 > 1))) __ptr,
  ^

/nix/store/0vqrw0y515015i3065r9s00jcp1cd4hy-glibc-2.40-66-dev/include/bits/stdio2.h(342): error: linkage specification is incompatible with previous "fgets_unlocked" (declared at line 677 of /nix/store/0vqrw0y515015i3065r9s00jcp1cd4hy-glibc-2.40-66-dev/include/stdio.h)
  fgets_unlocked (char * __restrict const __attribute__ ((__pass_object_size__ (2 > 1))) __s,
  ^

/nix/store/0vqrw0y515015i3065r9s00jcp1cd4hy-glibc-2.40-66-dev/include/bits/stdio2.h(362): error: linkage specification is incompatible with previous "fread_unlocked" (declared at line 756 of /nix/store/0vqrw0y515015i3065r9s00jcp1cd4hy-glibc-2.40-66-dev/include/stdio.h)
  fread_unlocked (void * __restrict const __attribute__ ((__pass_object_size__ (0))) __ptr,
  ^

21 errors detected in the compilation of "fs/share/xpra/cuda/BGRA_to_RGBAP.cu".

failed to rebuild the cuda kernels ['XRGB_to_NV12', 'XRGB_to_YUV444', 'BGRX_to_NV12', 'BGRX_to_YUV444', 'BGRX_to_RGB', 'RGBX_to_RGB', 'RGBA_to_RGBAP', 'BGRA_to_RGBAP']</pre>
