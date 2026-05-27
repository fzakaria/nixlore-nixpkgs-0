From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.nvidiaPackages.new_feature: 590.48.01 -> 610.43.02
Date: Wed, 27 May 2026 20:00:37 +0000
Message-ID: <524509.c4558195630@nixpkgs.nixlore.dev>
In-Reply-To: <524509@nixpkgs.nixlore.dev>
References: <524509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524509#issuecomment-4558195630
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 524509 --extra-nixpkgs-config '{ nvidia.acceptLicense = true; }' --checkout commit`
Commit: `f29f4112eb5d006c010fc48fe4ea654f9af64109`

---
### `x86_64-linux`

  :fast_forward: 63 packages marked as broken and skipped:

- bumblebee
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
- haskellPackages.wigner-ville-accelerate
- haskellPackages.wigner-ville-accelerate.doc
- linuxKernel.packages.linux_6_12.nvidia_x11_legacy340
- linuxKernel.packages.linux_6_12.nvidia_x11_legacy340.bin
- linuxKernel.packages.linux_6_12.nvidia_x11_legacy340.modsrc
- linuxKernel.packages.linux_6_18.nvidia_x11_legacy340
- linuxKernel.packages.linux_6_18.nvidia_x11_legacy340.bin
- linuxKernel.packages.linux_6_18.nvidia_x11_legacy340.modsrc
- linuxKernel.packages.linux_6_18.nvidia_x11_legacy390
- linuxKernel.packages.linux_6_18.nvidia_x11_legacy390.bin
- linuxKernel.packages.linux_6_18.nvidia_x11_legacy390.modsrc
- linuxKernel.packages.linux_7_0.nvidia_x11_legacy340
- linuxKernel.packages.linux_7_0.nvidia_x11_legacy340.bin
- linuxKernel.packages.linux_7_0.nvidia_x11_legacy340.modsrc
- linuxKernel.packages.linux_7_0.nvidia_x11_legacy390
- linuxKernel.packages.linux_7_0.nvidia_x11_legacy390.bin
- linuxKernel.packages.linux_7_0.nvidia_x11_legacy390.modsrc
- linuxKernel.packages.linux_xanmod.nvidia_x11_legacy340
- linuxKernel.packages.linux_xanmod.nvidia_x11_legacy340.bin
- linuxKernel.packages.linux_xanmod.nvidia_x11_legacy340.modsrc
- linuxKernel.packages.linux_xanmod.nvidia_x11_legacy390
- linuxKernel.packages.linux_xanmod.nvidia_x11_legacy390.bin
- linuxKernel.packages.linux_xanmod.nvidia_x11_legacy390.modsrc
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_legacy340
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_legacy340.bin
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_legacy340.modsrc
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_legacy390
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_legacy390.bin
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_legacy390.modsrc
- linuxKernel.packages.linux_xanmod_stable.nvidia_x11_legacy340
- linuxKernel.packages.linux_xanmod_stable.nvidia_x11_legacy340.bin
- linuxKernel.packages.linux_xanmod_stable.nvidia_x11_legacy340.modsrc
- linuxKernel.packages.linux_xanmod_stable.nvidia_x11_legacy390
- linuxKernel.packages.linux_xanmod_stable.nvidia_x11_legacy390.bin
- linuxKernel.packages.linux_xanmod_stable.nvidia_x11_legacy390.modsrc
- linuxKernel.packages.linux_zen.nvidia_x11_legacy340
- linuxKernel.packages.linux_zen.nvidia_x11_legacy340.bin
- linuxKernel.packages.linux_zen.nvidia_x11_legacy340.modsrc
- linuxKernel.packages.linux_zen.nvidia_x11_legacy390
- linuxKernel.packages.linux_zen.nvidia_x11_legacy390.bin
- linuxKernel.packages.linux_zen.nvidia_x11_legacy390.modsrc
- primus

  :x: 21 packages failed to build:

- haskellPackages.accelerate-llvm-ptx
- haskellPackages.accelerate-llvm-ptx.doc
- haskellPackages.cublas
- haskellPackages.cublas.doc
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
- linuxKernel.packages.linux_5_10.nvidia_x11_production_open
- linuxKernel.packages.linux_5_15.nvidia_x11_production_open
- tuxclocker
- tuxclocker-nvidia-plugin
- tuxclocker-plugins-with-unfree
- xpraWithNvenc
- xpraWithNvenc.dist

  :white_check_mark: 61 packages built:

- gwe
- haskellPackages.cuda
- haskellPackages.cuda.doc
- linuxKernel.packages.linux_6_1.nvidia_dc (linuxKernel.packages.linux_5_10.nvidia_dc, linuxKernel.packages.linux_6_12.nvidia_dc, linuxKernel.packages.linux_6_18.nvidia_dc, linuxKernel.packages.linux_6_6.nvidia_dc, linuxKernel.packages.linux_7_0.nvidia_dc, linuxKernel.packages.linux_xanmod.nvidia_dc, linuxKernel.packages.linux_xanmod_latest.nvidia_dc, linuxKernel.packages.linux_xanmod_stable.nvidia_dc, linuxKernel.packages.linux_zen.nvidia_dc)
- linuxKernel.packages.linux_6_1.nvidia_dc.bin (linuxKernel.packages.linux_5_10.nvidia_dc.bin, linuxKernel.packages.linux_6_12.nvidia_dc.bin, linuxKernel.packages.linux_6_18.nvidia_dc.bin, linuxKernel.packages.linux_6_6.nvidia_dc.bin, linuxKernel.packages.linux_7_0.nvidia_dc.bin, linuxKernel.packages.linux_xanmod.nvidia_dc.bin, linuxKernel.packages.linux_xanmod_latest.nvidia_dc.bin, linuxKernel.packages.linux_xanmod_stable.nvidia_dc.bin, linuxKernel.packages.linux_zen.nvidia_dc.bin)
- linuxKernel.packages.linux_6_1.nvidia_dc.firmware (linuxKernel.packages.linux_5_10.nvidia_dc.firmware, linuxKernel.packages.linux_6_12.nvidia_dc.firmware, linuxKernel.packages.linux_6_18.nvidia_dc.firmware, linuxKernel.packages.linux_6_6.nvidia_dc.firmware, linuxKernel.packages.linux_7_0.nvidia_dc.firmware, linuxKernel.packages.linux_xanmod.nvidia_dc.firmware, linuxKernel.packages.linux_xanmod_latest.nvidia_dc.firmware, linuxKernel.packages.linux_xanmod_stable.nvidia_dc.firmware, linuxKernel.packages.linux_zen.nvidia_dc.firmware)
- linuxKernel.packages.linux_6_1.nvidia_dc.lib32 (linuxKernel.packages.linux_5_10.nvidia_dc.lib32, linuxKernel.packages.linux_6_12.nvidia_dc.lib32, linuxKernel.packages.linux_6_18.nvidia_dc.lib32, linuxKernel.packages.linux_6_6.nvidia_dc.lib32, linuxKernel.packages.linux_7_0.nvidia_dc.lib32, linuxKernel.packages.linux_xanmod.nvidia_dc.lib32, linuxKernel.packages.linux_xanmod_latest.nvidia_dc.lib32, linuxKernel.packages.linux_xanmod_stable.nvidia_dc.lib32, linuxKernel.packages.linux_zen.nvidia_dc.lib32)
- linuxKernel.packages.linux_6_1.nvidia_dc.modsrc (linuxKernel.packages.linux_5_10.nvidia_dc.modsrc, linuxKernel.packages.linux_6_12.nvidia_dc.modsrc, linuxKernel.packages.linux_6_18.nvidia_dc.modsrc, linuxKernel.packages.linux_6_6.nvidia_dc.modsrc, linuxKernel.packages.linux_7_0.nvidia_dc.modsrc, linuxKernel.packages.linux_xanmod.nvidia_dc.modsrc, linuxKernel.packages.linux_xanmod_latest.nvidia_dc.modsrc, linuxKernel.packages.linux_xanmod_stable.nvidia_dc.modsrc, linuxKernel.packages.linux_zen.nvidia_dc.modsrc)
- linuxKernel.packages.linux_6_1.nvidia_x11 (linuxKernel.packages.linux_5_10.nvidia_x11, linuxKernel.packages.linux_6_12.nvidia_x11, linuxKernel.packages.linux_6_18.nvidia_x11, linuxKernel.packages.linux_6_6.nvidia_x11, linuxKernel.packages.linux_7_0.nvidia_x11, linuxKernel.packages.linux_xanmod.nvidia_x11, linuxKernel.packages.linux_xanmod_latest.nvidia_x11, linuxKernel.packages.linux_xanmod_stable.nvidia_x11, linuxKernel.packages.linux_zen.nvidia_x11)
- linuxKernel.packages.linux_6_1.nvidia_x11.bin (linuxKernel.packages.linux_5_10.nvidia_x11.bin, linuxKernel.packages.linux_6_12.nvidia_x11.bin, linuxKernel.packages.linux_6_18.nvidia_x11.bin, linuxKernel.packages.linux_6_6.nvidia_x11.bin, linuxKernel.packages.linux_7_0.nvidia_x11.bin, linuxKernel.packages.linux_xanmod.nvidia_x11.bin, linuxKernel.packages.linux_xanmod_latest.nvidia_x11.bin, linuxKernel.packages.linux_xanmod_stable.nvidia_x11.bin, linuxKernel.packages.linux_zen.nvidia_x11.bin)
- linuxKernel.packages.linux_6_1.nvidia_x11.firmware (linuxKernel.packages.linux_5_10.nvidia_x11.firmware, linuxKernel.packages.linux_6_12.nvidia_x11.firmware, linuxKernel.packages.linux_6_18.nvidia_x11.firmware, linuxKernel.packages.linux_6_6.nvidia_x11.firmware, linuxKernel.packages.linux_7_0.nvidia_x11.firmware, linuxKernel.packages.linux_xanmod.nvidia_x11.firmware, linuxKernel.packages.linux_xanmod_latest.nvidia_x11.firmware, linuxKernel.packages.linux_xanmod_stable.nvidia_x11.firmware, linuxKernel.packages.linux_zen.nvidia_x11.firmware)
- linuxKernel.packages.linux_6_1.nvidia_x11.lib32 (linuxKernel.packages.linux_5_10.nvidia_x11.lib32, linuxKernel.packages.linux_6_12.nvidia_x11.lib32, linuxKernel.packages.linux_6_18.nvidia_x11.lib32, linuxKernel.packages.linux_6_6.nvidia_x11.lib32, linuxKernel.packages.linux_7_0.nvidia_x11.lib32, linuxKernel.packages.linux_xanmod.nvidia_x11.lib32, linuxKernel.packages.linux_xanmod_latest.nvidia_x11.lib32, linuxKernel.packages.linux_xanmod_stable.nvidia_x11.lib32, linuxKernel.packages.linux_zen.nvidia_x11.lib32)
- linuxKernel.packages.linux_6_1.nvidia_x11.modsrc (linuxKernel.packages.linux_5_10.nvidia_x11.modsrc, linuxKernel.packages.linux_6_12.nvidia_x11.modsrc, linuxKernel.packages.linux_6_18.nvidia_x11.modsrc, linuxKernel.packages.linux_6_6.nvidia_x11.modsrc, linuxKernel.packages.linux_7_0.nvidia_x11.modsrc, linuxKernel.packages.linux_xanmod.nvidia_x11.modsrc, linuxKernel.packages.linux_xanmod_latest.nvidia_x11.modsrc, linuxKernel.packages.linux_xanmod_stable.nvidia_x11.modsrc, linuxKernel.packages.linux_zen.nvidia_x11.modsrc)
- linuxKernel.packages.linux_6_1.nvidia_x11_beta (linuxKernel.packages.linux_5_10.nvidia_x11_beta, linuxKernel.packages.linux_6_12.nvidia_x11_beta, linuxKernel.packages.linux_6_18.nvidia_x11_beta, linuxKernel.packages.linux_6_6.nvidia_x11_beta, linuxKernel.packages.linux_7_0.nvidia_x11_beta, linuxKernel.packages.linux_xanmod.nvidia_x11_beta, linuxKernel.packages.linux_xanmod_latest.nvidia_x11_beta, linuxKernel.packages.linux_xanmod_stable.nvidia_x11_beta, linuxKernel.packages.linux_zen.nvidia_x11_beta)
- linuxKernel.packages.linux_6_1.nvidia_x11_beta.bin (linuxKernel.packages.linux_5_10.nvidia_x11_beta.bin, linuxKernel.packages.linux_6_12.nvidia_x11_beta.bin, linuxKernel.packages.linux_6_18.nvidia_x11_beta.bin, linuxKernel.packages.linux_6_6.nvidia_x11_beta.bin, linuxKernel.packages.linux_7_0.nvidia_x11_beta.bin, linuxKernel.packages.linux_xanmod.nvidia_x11_beta.bin, linuxKernel.packages.linux_xanmod_latest.nvidia_x11_beta.bin, linuxKernel.packages.linux_xanmod_stable.nvidia_x11_beta.bin, linuxKernel.packages.linux_zen.nvidia_x11_beta.bin)
- linuxKernel.packages.linux_6_1.nvidia_x11_beta.firmware (linuxKernel.packages.linux_5_10.nvidia_x11_beta.firmware, linuxKernel.packages.linux_6_12.nvidia_x11_beta.firmware, linuxKernel.packages.linux_6_18.nvidia_x11_beta.firmware, linuxKernel.packages.linux_6_6.nvidia_x11_beta.firmware, linuxKernel.packages.linux_7_0.nvidia_x11_beta.firmware, linuxKernel.packages.linux_xanmod.nvidia_x11_beta.firmware, linuxKernel.packages.linux_xanmod_latest.nvidia_x11_beta.firmware, linuxKernel.packages.linux_xanmod_stable.nvidia_x11_beta.firmware, linuxKernel.packages.linux_zen.nvidia_x11_beta.firmware)
- linuxKernel.packages.linux_6_1.nvidia_x11_beta.lib32 (linuxKernel.packages.linux_5_10.nvidia_x11_beta.lib32, linuxKernel.packages.linux_6_12.nvidia_x11_beta.lib32, linuxKernel.packages.linux_6_18.nvidia_x11_beta.lib32, linuxKernel.packages.linux_6_6.nvidia_x11_beta.lib32, linuxKernel.packages.linux_7_0.nvidia_x11_beta.lib32, linuxKernel.packages.linux_xanmod.nvidia_x11_beta.lib32, linuxKernel.packages.linux_xanmod_latest.nvidia_x11_beta.lib32, linuxKernel.packages.linux_xanmod_stable.nvidia_x11_beta.lib32, linuxKernel.packages.linux_zen.nvidia_x11_beta.lib32)
- linuxKernel.packages.linux_6_1.nvidia_x11_beta.modsrc (linuxKernel.packages.linux_5_10.nvidia_x11_beta.modsrc, linuxKernel.packages.linux_6_12.nvidia_x11_beta.modsrc, linuxKernel.packages.linux_6_18.nvidia_x11_beta.modsrc, linuxKernel.packages.linux_6_6.nvidia_x11_beta.modsrc, linuxKernel.packages.linux_7_0.nvidia_x11_beta.modsrc, linuxKernel.packages.linux_xanmod.nvidia_x11_beta.modsrc, linuxKernel.packages.linux_xanmod_latest.nvidia_x11_beta.modsrc, linuxKernel.packages.linux_xanmod_stable.nvidia_x11_beta.modsrc, linuxKernel.packages.linux_zen.nvidia_x11_beta.modsrc)
- linuxKernel.packages.linux_6_1.nvidia_x11_latest (linuxKernel.packages.linux_5_10.nvidia_x11_latest, linuxKernel.packages.linux_6_12.nvidia_x11_latest, linuxKernel.packages.linux_6_18.nvidia_x11_latest, linuxKernel.packages.linux_6_6.nvidia_x11_latest, linuxKernel.packages.linux_7_0.nvidia_x11_latest, linuxKernel.packages.linux_xanmod.nvidia_x11_latest, linuxKernel.packages.linux_xanmod_latest.nvidia_x11_latest, linuxKernel.packages.linux_xanmod_stable.nvidia_x11_latest, linuxKernel.packages.linux_zen.nvidia_x11_latest)
- linuxKernel.packages.linux_6_1.nvidia_x11_latest.bin (linuxKernel.packages.linux_5_10.nvidia_x11_latest.bin, linuxKernel.packages.linux_6_12.nvidia_x11_latest.bin, linuxKernel.packages.linux_6_18.nvidia_x11_latest.bin, linuxKernel.packages.linux_6_6.nvidia_x11_latest.bin, linuxKernel.packages.linux_7_0.nvidia_x11_latest.bin, linuxKernel.packages.linux_xanmod.nvidia_x11_latest.bin, linuxKernel.packages.linux_xanmod_latest.nvidia_x11_latest.bin, linuxKernel.packages.linux_xanmod_stable.nvidia_x11_latest.bin, linuxKernel.packages.linux_zen.nvidia_x11_latest.bin)
- linuxKernel.packages.linux_6_1.nvidia_x11_latest.firmware (linuxKernel.packages.linux_5_10.nvidia_x11_latest.firmware, linuxKernel.packages.linux_6_12.nvidia_x11_latest.firmware, linuxKernel.packages.linux_6_18.nvidia_x11_latest.firmware, linuxKernel.packages.linux_6_6.nvidia_x11_latest.firmware, linuxKernel.packages.linux_7_0.nvidia_x11_latest.firmware, linuxKernel.packages.linux_xanmod.nvidia_x11_latest.firmware, linuxKernel.packages.linux_xanmod_latest.nvidia_x11_latest.firmware, linuxKernel.packages.linux_xanmod_stable.nvidia_x11_latest.firmware, linuxKernel.packages.linux_zen.nvidia_x11_latest.firmware)
- linuxKernel.packages.linux_6_1.nvidia_x11_latest.lib32 (linuxKernel.packages.linux_5_10.nvidia_x11_latest.lib32, linuxKernel.packages.linux_6_12.nvidia_x11_latest.lib32, linuxKernel.packages.linux_6_18.nvidia_x11_latest.lib32, linuxKernel.packages.linux_6_6.nvidia_x11_latest.lib32, linuxKernel.packages.linux_7_0.nvidia_x11_latest.lib32, linuxKernel.packages.linux_xanmod.nvidia_x11_latest.lib32, linuxKernel.packages.linux_xanmod_latest.nvidia_x11_latest.lib32, linuxKernel.packages.linux_xanmod_stable.nvidia_x11_latest.lib32, linuxKernel.packages.linux_zen.nvidia_x11_latest.lib32)
- linuxKernel.packages.linux_6_1.nvidia_x11_latest.modsrc (linuxKernel.packages.linux_5_10.nvidia_x11_latest.modsrc, linuxKernel.packages.linux_6_12.nvidia_x11_latest.modsrc, linuxKernel.packages.linux_6_18.nvidia_x11_latest.modsrc, linuxKernel.packages.linux_6_6.nvidia_x11_latest.modsrc, linuxKernel.packages.linux_7_0.nvidia_x11_latest.modsrc, linuxKernel.packages.linux_xanmod.nvidia_x11_latest.modsrc, linuxKernel.packages.linux_xanmod_latest.nvidia_x11_latest.modsrc, linuxKernel.packages.linux_xanmod_stable.nvidia_x11_latest.modsrc, linuxKernel.packages.linux_zen.nvidia_x11_latest.modsrc)
- linuxKernel.packages.linux_5_10.nvidia_x11_latest_open
- linuxKernel.packages.linux_6_1.nvidia_x11_legacy340 (linuxKernel.packages.linux_5_10.nvidia_x11_legacy340, linuxKernel.packages.linux_6_6.nvidia_x11_legacy340)
- linuxKernel.packages.linux_6_1.nvidia_x11_legacy340.bin (linuxKernel.packages.linux_5_10.nvidia_x11_legacy340.bin, linuxKernel.packages.linux_6_6.nvidia_x11_legacy340.bin)
- linuxKernel.packages.linux_6_1.nvidia_x11_legacy340.modsrc (linuxKernel.packages.linux_5_10.nvidia_x11_legacy340.modsrc, linuxKernel.packages.linux_6_6.nvidia_x11_legacy340.modsrc)
- linuxKernel.packages.linux_6_1.nvidia_x11_legacy390 (linuxKernel.packages.linux_5_10.nvidia_x11_legacy390, linuxKernel.packages.linux_6_12.nvidia_x11_legacy390, linuxKernel.packages.linux_6_6.nvidia_x11_legacy390)
- linuxKernel.packages.linux_6_1.nvidia_x11_legacy390.bin (linuxKernel.packages.linux_5_10.nvidia_x11_legacy390.bin, linuxKernel.packages.linux_6_12.nvidia_x11_legacy390.bin, linuxKernel.packages.linux_6_6.nvidia_x11_legacy390.bin)
- linuxKernel.packages.linux_6_1.nvidia_x11_legacy390.modsrc (linuxKernel.packages.linux_5_10.nvidia_x11_legacy390.modsrc, linuxKernel.packages.linux_6_12.nvidia_x11_legacy390.modsrc, linuxKernel.packages.linux_6_6.nvidia_x11_legacy390.modsrc)
- linuxKernel.packages.linux_6_1.nvidia_x11_legacy470 (linuxKernel.packages.linux_5_10.nvidia_x11_legacy470, linuxKernel.packages.linux_6_12.nvidia_x11_legacy470, linuxKernel.packages.linux_6_18.nvidia_x11_legacy470, linuxKernel.packages.linux_6_6.nvidia_x11_legacy470, linuxKernel.packages.linux_7_0.nvidia_x11_legacy470, linuxKernel.packages.linux_xanmod.nvidia_x11_legacy470, linuxKernel.packages.linux_xanmod_latest.nvidia_x11_legacy470, linuxKernel.packages.linux_xanmod_stable.nvidia_x11_legacy470, linuxKernel.packages.linux_zen.nvidia_x11_legacy470)
- linuxKernel.packages.linux_6_1.nvidia_x11_legacy470.bin (linuxKernel.packages.linux_5_10.nvidia_x11_legacy470.bin, linuxKernel.packages.linux_6_12.nvidia_x11_legacy470.bin, linuxKernel.packages.linux_6_18.nvidia_x11_legacy470.bin, linuxKernel.packages.linux_6_6.nvidia_x11_legacy470.bin, linuxKernel.packages.linux_7_0.nvidia_x11_legacy470.bin, linuxKernel.packages.linux_xanmod.nvidia_x11_legacy470.bin, linuxKernel.packages.linux_xanmod_latest.nvidia_x11_legacy470.bin, linuxKernel.packages.linux_xanmod_stable.nvidia_x11_legacy470.bin, linuxKernel.packages.linux_zen.nvidia_x11_legacy470.bin)
- linuxKernel.packages.linux_6_1.nvidia_x11_legacy470.lib32 (linuxKernel.packages.linux_5_10.nvidia_x11_legacy470.lib32, linuxKernel.packages.linux_6_12.nvidia_x11_legacy470.lib32, linuxKernel.packages.linux_6_18.nvidia_x11_legacy470.lib32, linuxKernel.packages.linux_6_6.nvidia_x11_legacy470.lib32, linuxKernel.packages.linux_7_0.nvidia_x11_legacy470.lib32, linuxKernel.packages.linux_xanmod.nvidia_x11_legacy470.lib32, linuxKernel.packages.linux_xanmod_latest.nvidia_x11_legacy470.lib32, linuxKernel.packages.linux_xanmod_stable.nvidia_x11_legacy470.lib32, linuxKernel.packages.linux_zen.nvidia_x11_legacy470.lib32)
- linuxKernel.packages.linux_6_1.nvidia_x11_legacy470.modsrc (linuxKernel.packages.linux_5_10.nvidia_x11_legacy470.modsrc, linuxKernel.packages.linux_6_12.nvidia_x11_legacy470.modsrc, linuxKernel.packages.linux_6_18.nvidia_x11_legacy470.modsrc, linuxKernel.packages.linux_6_6.nvidia_x11_legacy470.modsrc, linuxKernel.packages.linux_7_0.nvidia_x11_legacy470.modsrc, linuxKernel.packages.linux_xanmod.nvidia_x11_legacy470.modsrc, linuxKernel.packages.linux_xanmod_latest.nvidia_x11_legacy470.modsrc, linuxKernel.packages.linux_xanmod_stable.nvidia_x11_legacy470.modsrc, linuxKernel.packages.linux_zen.nvidia_x11_legacy470.modsrc)
- linuxKernel.packages.linux_6_1.nvidia_x11_legacy535 (linuxKernel.packages.linux_5_10.nvidia_x11_legacy535, linuxKernel.packages.linux_6_12.nvidia_x11_legacy535, linuxKernel.packages.linux_6_18.nvidia_x11_legacy535, linuxKernel.packages.linux_6_6.nvidia_x11_legacy535, linuxKernel.packages.linux_7_0.nvidia_x11_legacy535, linuxKernel.packages.linux_xanmod.nvidia_x11_legacy535, linuxKernel.packages.linux_xanmod_latest.nvidia_x11_legacy535, linuxKernel.packages.linux_xanmod_stable.nvidia_x11_legacy535, linuxKernel.packages.linux_zen.nvidia_x11_legacy535)
- linuxKernel.packages.linux_6_1.nvidia_x11_legacy535.bin (linuxKernel.packages.linux_5_10.nvidia_x11_legacy535.bin, linuxKernel.packages.linux_6_12.nvidia_x11_legacy535.bin, linuxKernel.packages.linux_6_18.nvidia_x11_legacy535.bin, linuxKernel.packages.linux_6_6.nvidia_x11_legacy535.bin, linuxKernel.packages.linux_7_0.nvidia_x11_legacy535.bin, linuxKernel.packages.linux_xanmod.nvidia_x11_legacy535.bin, linuxKernel.packages.linux_xanmod_latest.nvidia_x11_legacy535.bin, linuxKernel.packages.linux_xanmod_stable.nvidia_x11_legacy535.bin, linuxKernel.packages.linux_zen.nvidia_x11_legacy535.bin)
- linuxKernel.packages.linux_6_1.nvidia_x11_legacy535.firmware (linuxKernel.packages.linux_5_10.nvidia_x11_legacy535.firmware, linuxKernel.packages.linux_6_12.nvidia_x11_legacy535.firmware, linuxKernel.packages.linux_6_18.nvidia_x11_legacy535.firmware, linuxKernel.packages.linux_6_6.nvidia_x11_legacy535.firmware, linuxKernel.packages.linux_7_0.nvidia_x11_legacy535.firmware, linuxKernel.packages.linux_xanmod.nvidia_x11_legacy535.firmware, linuxKernel.packages.linux_xanmod_latest.nvidia_x11_legacy535.firmware, linuxKernel.packages.linux_xanmod_stable.nvidia_x11_legacy535.firmware, linuxKernel.packages.linux_zen.nvidia_x11_legacy535.firmware)
- linuxKernel.packages.linux_6_1.nvidia_x11_legacy535.lib32 (linuxKernel.packages.linux_5_10.nvidia_x11_legacy535.lib32, linuxKernel.packages.linux_6_12.nvidia_x11_legacy535.lib32, linuxKernel.packages.linux_6_18.nvidia_x11_legacy535.lib32, linuxKernel.packages.linux_6_6.nvidia_x11_legacy535.lib32, linuxKernel.packages.linux_7_0.nvidia_x11_legacy535.lib32, linuxKernel.packages.linux_xanmod.nvidia_x11_legacy535.lib32, linuxKernel.packages.linux_xanmod_latest.nvidia_x11_legacy535.lib32, linuxKernel.packages.linux_xanmod_stable.nvidia_x11_legacy535.lib32, linuxKernel.packages.linux_zen.nvidia_x11_legacy535.lib32)
- linuxKernel.packages.linux_6_1.nvidia_x11_legacy535.modsrc (linuxKernel.packages.linux_5_10.nvidia_x11_legacy535.modsrc, linuxKernel.packages.linux_6_12.nvidia_x11_legacy535.modsrc, linuxKernel.packages.linux_6_18.nvidia_x11_legacy535.modsrc, linuxKernel.packages.linux_6_6.nvidia_x11_legacy535.modsrc, linuxKernel.packages.linux_7_0.nvidia_x11_legacy535.modsrc, linuxKernel.packages.linux_xanmod.nvidia_x11_legacy535.modsrc, linuxKernel.packages.linux_xanmod_latest.nvidia_x11_legacy535.modsrc, linuxKernel.packages.linux_xanmod_stable.nvidia_x11_legacy535.modsrc, linuxKernel.packages.linux_zen.nvidia_x11_legacy535.modsrc)
- linuxKernel.packages.linux_6_1.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_5_10.nvidia_x11_vulkan_beta, linuxKernel.packages.linux_6_12.nvidia_x11_vulkan_beta, linuxKernel.packages.linux_6_18.nvidia_x11_vulkan_beta, linuxKernel.packages.linux_6_6.nvidia_x11_vulkan_beta, linuxKernel.packages.linux_7_0.nvidia_x11_vulkan_beta, linuxKernel.packages.linux_xanmod.nvidia_x11_vulkan_beta, linuxKernel.packages.linux_xanmod_latest.nvidia_x11_vulkan_beta, linuxKernel.packages.linux_xanmod_stable.nvidia_x11_vulkan_beta, linuxKernel.packages.linux_zen.nvidia_x11_vulkan_beta)
- linuxKernel.packages.linux_6_1.nvidia_x11_vulkan_beta.bin (linuxKernel.packages.linux_5_10.nvidia_x11_vulkan_beta.bin, linuxKernel.packages.linux_6_12.nvidia_x11_vulkan_beta.bin, linuxKernel.packages.linux_6_18.nvidia_x11_vulkan_beta.bin, linuxKernel.packages.linux_6_6.nvidia_x11_vulkan_beta.bin, linuxKernel.packages.linux_7_0.nvidia_x11_vulkan_beta.bin, linuxKernel.packages.linux_xanmod.nvidia_x11_vulkan_beta.bin, linuxKernel.packages.linux_xanmod_latest.nvidia_x11_vulkan_beta.bin, linuxKernel.packages.linux_xanmod_stable.nvidia_x11_vulkan_beta.bin, linuxKernel.packages.linux_zen.nvidia_x11_vulkan_beta.bin)
- linuxKernel.packages.linux_6_1.nvidia_x11_vulkan_beta.firmware (linuxKernel.packages.linux_5_10.nvidia_x11_vulkan_beta.firmware, linuxKernel.packages.linux_6_12.nvidia_x11_vulkan_beta.firmware, linuxKernel.packages.linux_6_18.nvidia_x11_vulkan_beta.firmware, linuxKernel.packages.linux_6_6.nvidia_x11_vulkan_beta.firmware, linuxKernel.packages.linux_7_0.nvidia_x11_vulkan_beta.firmware, linuxKernel.packages.linux_xanmod.nvidia_x11_vulkan_beta.firmware, linuxKernel.packages.linux_xanmod_latest.nvidia_x11_vulkan_beta.firmware, linuxKernel.packages.linux_xanmod_stable.nvidia_x11_vulkan_beta.firmware, linuxKernel.packages.linux_zen.nvidia_x11_vulkan_beta.firmware)
- linuxKernel.packages.linux_6_1.nvidia_x11_vulkan_beta.lib32 (linuxKernel.packages.linux_5_10.nvidia_x11_vulkan_beta.lib32, linuxKernel.packages.linux_6_12.nvidia_x11_vulkan_beta.lib32, linuxKernel.packages.linux_6_18.nvidia_x11_vulkan_beta.lib32, linuxKernel.packages.linux_6_6.nvidia_x11_vulkan_beta.lib32, linuxKernel.packages.linux_7_0.nvidia_x11_vulkan_beta.lib32, linuxKernel.packages.linux_xanmod.nvidia_x11_vulkan_beta.lib32, linuxKernel.packages.linux_xanmod_latest.nvidia_x11_vulkan_beta.lib32, linuxKernel.packages.linux_xanmod_stable.nvidia_x11_vulkan_beta.lib32, linuxKernel.packages.linux_zen.nvidia_x11_vulkan_beta.lib32)
- linuxKernel.packages.linux_6_1.nvidia_x11_vulkan_beta.modsrc (linuxKernel.packages.linux_5_10.nvidia_x11_vulkan_beta.modsrc, linuxKernel.packages.linux_6_12.nvidia_x11_vulkan_beta.modsrc, linuxKernel.packages.linux_6_18.nvidia_x11_vulkan_beta.modsrc, linuxKernel.packages.linux_6_6.nvidia_x11_vulkan_beta.modsrc, linuxKernel.packages.linux_7_0.nvidia_x11_vulkan_beta.modsrc, linuxKernel.packages.linux_xanmod.nvidia_x11_vulkan_beta.modsrc, linuxKernel.packages.linux_xanmod_latest.nvidia_x11_vulkan_beta.modsrc, linuxKernel.packages.linux_xanmod_stable.nvidia_x11_vulkan_beta.modsrc, linuxKernel.packages.linux_zen.nvidia_x11_vulkan_beta.modsrc)
- linuxKernel.packages.linux_5_15.nvidia_x11_latest_open
- linuxKernel.packages.linux_6_1.nvidia_x11_latest_open
- linuxKernel.packages.linux_6_1.nvidia_x11_production_open
- linuxKernel.packages.linux_6_12.nvidia_x11_latest_open
- linuxKernel.packages.linux_6_12.nvidia_x11_production_open
- linuxKernel.packages.linux_6_18.nvidia_x11_latest_open
- linuxKernel.packages.linux_6_18.nvidia_x11_production_open
- linuxKernel.packages.linux_6_6.nvidia_x11_latest_open
- linuxKernel.packages.linux_6_6.nvidia_x11_production_open
- linuxKernel.packages.linux_7_0.nvidia_x11_latest_open
- linuxKernel.packages.linux_7_0.nvidia_x11_production_open
- linuxKernel.packages.linux_xanmod.nvidia_x11_latest_open
- linuxKernel.packages.linux_xanmod.nvidia_x11_production_open
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_latest_open (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_latest_open)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_production_open (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_production_open)
- linuxKernel.packages.linux_zen.nvidia_x11_latest_open
- linuxKernel.packages.linux_zen.nvidia_x11_production_open

---

Error logs: `x86_64-linux`

haskellPackages.accelerate-llvm-ptx
<pre>[1 of 2] Compiling Data.Array.Accelerate.LLVM.PTX.NoFib.RunQ ( test/nofib/Data/Array/Accelerate/LLVM/PTX/NoFib/RunQ.hs, dist/build/nofib-llvm-ptx/nofib-llvm-ptx-tmp/Data/Array/Accelerate/LLVM/PTX/NoFib/RunQ.o )
test/nofib/Data/Array/Accelerate/LLVM/PTX/NoFib/RunQ.hs:29:15: error: [8;;https://errors.haskell.org/messages/GHC-87897GHC-878978;;]
    • Exception when trying to run compile-time code:

*** Internal error in package accelerate ***
*** Please submit a bug report at https://github.com/AccelerateHS/accelerate/issues

CUDA Exception: no CUDA-capable device is detected
CallStack (from HasCallStack):
  internalError: Data.Array.Accelerate.LLVM.PTX.State:55:9

      Code: (GPU.runQ
               $ \ a -&gt; A.sum (A.map (+ 1) (a :: GPU.Acc (A.Vector Int))))
    • In the untyped splice:
        $(GPU.runQ
            $ \ a -&gt; A.sum (A.map (+ 1) (a :: A.Acc (A.Vector Int))))
   |
29 |       !prog = $(GPU.runQ $ \a -&gt; A.sum (A.map (+1) (a :: A.Acc (A.Vector Int))))
   |               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
</pre>

haskellPackages.cublas
<pre>      Perhaps use one of these:
        ‘getHookedBuildInfo’ (line 184),
        ‘showHookedBuildInfo’ (imported from Distribution.PackageDescription.PrettyPrint),
        ‘writeHookedBuildInfo’ (imported from Distribution.PackageDescription.PrettyPrint)
    |
189 |       readHookedBuildInfo verbosity customBuildInfoFilePath
    |       ^^^^^^^^^^^^^^^^^^^

Setup.hs:196:11: error: [8;;https://errors.haskell.org/messages/GHC-88464GHC-884648;;]
    Variable not in scope:
      readHookedBuildInfo :: Verbosity -&gt; FilePath -&gt; IO HookedBuildInfo
    Suggested fix:
      Perhaps use one of these:
        ‘getHookedBuildInfo’ (line 184),
        ‘showHookedBuildInfo’ (imported from Distribution.PackageDescription.PrettyPrint),
        ‘writeHookedBuildInfo’ (imported from Distribution.PackageDescription.PrettyPrint)
    |
196 |           readHookedBuildInfo verbosity generatedBuildInfoFilePath
    |           ^^^^^^^^^^^^^^^^^^^
</pre>

haskellPackages.cufft
<pre>      Perhaps use one of these:
        ‘getHookedBuildInfo’ (line 210),
        ‘showHookedBuildInfo’ (imported from Distribution.PackageDescription.PrettyPrint),
        ‘writeHookedBuildInfo’ (imported from Distribution.PackageDescription.PrettyPrint)
    |
215 |       readHookedBuildInfo verbosity customBuildInfoFilePath
    |       ^^^^^^^^^^^^^^^^^^^

Setup.hs:222:11: error: [8;;https://errors.haskell.org/messages/GHC-88464GHC-884648;;]
    Variable not in scope:
      readHookedBuildInfo :: Verbosity -&gt; FilePath -&gt; IO HookedBuildInfo
    Suggested fix:
      Perhaps use one of these:
        ‘getHookedBuildInfo’ (line 210),
        ‘showHookedBuildInfo’ (imported from Distribution.PackageDescription.PrettyPrint),
        ‘writeHookedBuildInfo’ (imported from Distribution.PackageDescription.PrettyPrint)
    |
222 |           readHookedBuildInfo verbosity generatedBuildInfoFilePath
    |           ^^^^^^^^^^^^^^^^^^^
</pre>

haskellPackages.cusparse
<pre>      Perhaps use one of these:
        ‘getHookedBuildInfo’ (line 180),
        ‘showHookedBuildInfo’ (imported from Distribution.PackageDescription.PrettyPrint),
        ‘writeHookedBuildInfo’ (imported from Distribution.PackageDescription.PrettyPrint)
    |
185 |       readHookedBuildInfo verbosity customBuildInfoFilePath
    |       ^^^^^^^^^^^^^^^^^^^

Setup.hs:192:11: error: [8;;https://errors.haskell.org/messages/GHC-88464GHC-884648;;]
    Variable not in scope:
      readHookedBuildInfo :: Verbosity -&gt; FilePath -&gt; IO HookedBuildInfo
    Suggested fix:
      Perhaps use one of these:
        ‘getHookedBuildInfo’ (line 180),
        ‘showHookedBuildInfo’ (imported from Distribution.PackageDescription.PrettyPrint),
        ‘writeHookedBuildInfo’ (imported from Distribution.PackageDescription.PrettyPrint)
    |
192 |           readHookedBuildInfo verbosity generatedBuildInfoFilePath
    |           ^^^^^^^^^^^^^^^^^^^
</pre>

haskellPackages.libnvvm
<pre>/nix/store/k493jzz83044mqayvlb6247l35780kxy-ghc-9.10.3/bin/hsc2hs-ghc-9.10.3
Using hscolour version 1.25 found on system at:
/nix/store/hvlf3xzdw0p5s3kybdkch6iqyz0740rc-hscolour-1.25/bin/HsColour
No jhc found
Using ld found on system at:
/nix/store/788mx070y81zjlg5ipcl0cra3afviw9k-gcc-wrapper-15.2.0/bin/ld
No pkg-config found
Using runghc version 9.10.3 found on system at:
/nix/store/k493jzz83044mqayvlb6247l35780kxy-ghc-9.10.3/bin/runghc-9.10.3
Using strip version 2.46 found on system at:
/nix/store/788mx070y81zjlg5ipcl0cra3afviw9k-gcc-wrapper-15.2.0/bin/strip
Using tar found on system at:
/nix/store/k5akwnrn9x2afaj2va7g4a2zpdim8l43-gnutar-1.35/bin/tar
No uhc found
Error: [Cabal-4345]
Missing dependency on a foreign library:
* Missing (or bad) header file: nvvm.h
* Missing (or bad) C library: nvvm
If the header file does exist, it may contain errors that are caught by the C compiler at the preprocessing stage. In this case you can re-run configure with the verbosity flag -v3 to see the error messages.
</pre>

haskellPackages.nvvm
<pre>        Actual: String
    • In the expression: &quot;chs&quot;
      In the first argument of ‘(:)’, namely ‘(&quot;chs&quot;, pp_c2hs)’
      In the expression:
        (&quot;chs&quot;, pp_c2hs) : filter (\ x -&gt; fst x /= &quot;chs&quot;) preprocessors
    |
109 |         , hookedPreProcessors = (&quot;chs&quot;, pp_c2hs) : filter (\x -&gt; fst x /= &quot;chs&quot;) preprocessors
    |                                  ^^^^^

Setup.hs:109:75: error: [8;;https://errors.haskell.org/messages/GHC-83865GHC-838658;;]
    • Couldn&#x27;t match type ‘[Char]’ with ‘Suffix’
      Expected: Suffix
        Actual: String
    • In the second argument of ‘(/=)’, namely ‘&quot;chs&quot;’
      In the expression: fst x /= &quot;chs&quot;
      In the first argument of ‘filter’, namely ‘(\ x -&gt; fst x /= &quot;chs&quot;)’
    |
109 |         , hookedPreProcessors = (&quot;chs&quot;, pp_c2hs) : filter (\x -&gt; fst x /= &quot;chs&quot;) preprocessors
    |                                                                           ^^^^^
</pre>

linuxKernel.packages.linux_5_10.nvidia_x11_production_open
<pre>  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_perf_thrashing.o
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_perf_prefetch.o
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_ats.o
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_ats_faults.o
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_ats_sva.o
/build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.c:3282:42: warning: &#x27;struct folio&#x27; declared inside parameter list will not be visible outside of this definition or declaration
 3282 | static void device_p2p_folio_free(struct folio *folio)
      |                                          ^~~~~
/build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.c: In function &#x27;device_p2p_folio_free&#x27;:
/build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.c:3284:32: error: invalid use of undefined type &#x27;struct folio&#x27;
 3284 |     device_p2p_page_free(&amp;folio-&gt;page);
      |                                ^~
make[4]: *** [/nix/store/b8yp6jf5jlvnq8s85v6zg63kkp6j9rca-linux-5.10.257-dev/lib/modules/5.10.257/source/scripts/Makefile.build:286: /build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.o] Error 1
make[4]: *** Waiting for unfinished jobs....
make[3]: *** [/nix/store/b8yp6jf5jlvnq8s85v6zg63kkp6j9rca-linux-5.10.257-dev/lib/modules/5.10.257/source/Makefile:1853: /build/source/kernel-open] Error 2
make[2]: *** [Makefile:192: __sub-make] Error 2
make[2]: Leaving directory &#x27;/nix/store/b8yp6jf5jlvnq8s85v6zg63kkp6j9rca-linux-5.10.257-dev/lib/modules/5.10.257/source&#x27;
make[1]: *** [Makefile:115: modules] Error 2
make[1]: Leaving directory &#x27;/build/source/kernel-open&#x27;
make: *** [Makefile:59: modules] Error 2</pre>

linuxKernel.packages.linux_5_15.nvidia_x11_production_open
<pre>  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_ats_faults.o
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_ats_sva.o
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_conf_computing.o
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_test.o
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_test_rng.o
/build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.c:3282:42: warning: &#x27;struct folio&#x27; declared inside parameter list will not be visible outside of this definition or declaration
 3282 | static void device_p2p_folio_free(struct folio *folio)
      |                                          ^~~~~
/build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.c: In function &#x27;device_p2p_folio_free&#x27;:
/build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.c:3284:32: error: invalid use of undefined type &#x27;struct folio&#x27;
 3284 |     device_p2p_page_free(&amp;folio-&gt;page);
      |                                ^~
make[4]: *** [/nix/store/gpvxhi1jgaj5812d1dfs0lmqx7i12inn-linux-5.15.208-dev/lib/modules/5.15.208/source/scripts/Makefile.build:289: /build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.o] Error 1
make[4]: *** Waiting for unfinished jobs....
make[3]: *** [/nix/store/gpvxhi1jgaj5812d1dfs0lmqx7i12inn-linux-5.15.208-dev/lib/modules/5.15.208/source/Makefile:1924: /build/source/kernel-open] Error 2
make[2]: *** [Makefile:226: __sub-make] Error 2
make[2]: Leaving directory &#x27;/nix/store/gpvxhi1jgaj5812d1dfs0lmqx7i12inn-linux-5.15.208-dev/lib/modules/5.15.208/source&#x27;
make[1]: *** [Makefile:115: modules] Error 2
make[1]: Leaving directory &#x27;/build/source/kernel-open&#x27;
make: *** [Makefile:59: modules] Error 2</pre>

tuxclocker-nvidia-plugin
<pre>  156 |         Range&lt;int&gt; range{values.u.range.min / 2, values.u.range.max / 2};
      |                          ~~~~~~~~~~~~~~~~~~~^~~
../src/plugins/Nvidia.cpp:156:69: warning: narrowing conversion of &#x27;(values._NVCTRLAttributeValidValues::u._NVCTRLAttributeValidValues::&lt;unnamed union&gt;::range._NVCTRLAttributeValidValues::&lt;unnamed union&gt;::&lt;unnamed struct&gt;::max / 2)&#x27; from &#x27;int64_t&#x27; {aka &#x27;long int&#x27;} to &#x27;int&#x27; [-Wnarrowing]
  156 |         Range&lt;int&gt; range{values.u.range.min / 2, values.u.range.max / 2};
      |                                                  ~~~~~~~~~~~~~~~~~~~^~~
../src/plugins/Nvidia.cpp: In function &#x27;std::vector&lt;TuxClocker::TreeNode&lt;TuxClocker::Device::DeviceNode&gt; &gt; getCoreClockWrite(NvidiaGPUData)&#x27;:
../src/plugins/Nvidia.cpp:231:41: warning: narrowing conversion of &#x27;values._NVCTRLAttributeValidValues::u._NVCTRLAttributeValidValues::&lt;unnamed union&gt;::range._NVCTRLAttributeValidValues::&lt;unnamed union&gt;::&lt;unnamed struct&gt;::min&#x27; from &#x27;int64_t&#x27; {aka &#x27;long int&#x27;} to &#x27;int&#x27; [-Wnarrowing]
  231 |         Range&lt;int&gt; range{values.u.range.min, values.u.range.max};
      |                          ~~~~~~~~~~~~~~~^~~
../src/plugins/Nvidia.cpp:231:61: warning: narrowing conversion of &#x27;values._NVCTRLAttributeValidValues::u._NVCTRLAttributeValidValues::&lt;unnamed union&gt;::range._NVCTRLAttributeValidValues::&lt;unnamed union&gt;::&lt;unnamed struct&gt;::max&#x27; from &#x27;int64_t&#x27; {aka &#x27;long int&#x27;} to &#x27;int&#x27; [-Wnarrowing]
  231 |         Range&lt;int&gt; range{values.u.range.min, values.u.range.max};
      |                                              ~~~~~~~~~~~~~~~^~~
../src/plugins/Nvidia.cpp: In function &#x27;std::vector&lt;TuxClocker::TreeNode&lt;TuxClocker::Device::DeviceNode&gt; &gt; getVoltageOffset(NvidiaGPUData)&#x27;:
../src/plugins/Nvidia.cpp:780:45: warning: narrowing conversion of &#x27;(values._NVCTRLAttributeValidValues::u._NVCTRLAttributeValidValues::&lt;unnamed union&gt;::range._NVCTRLAttributeValidValues::&lt;unnamed union&gt;::&lt;unnamed struct&gt;::min / 1000)&#x27; from &#x27;int64_t&#x27; {aka &#x27;long int&#x27;} to &#x27;int&#x27; [-Wnarrowing]
  780 |         Range&lt;int&gt; range{values.u.range.min / 1000, values.u.range.max / 1000};
      |                          ~~~~~~~~~~~~~~~~~~~^~~~~~
../src/plugins/Nvidia.cpp:780:72: warning: narrowing conversion of &#x27;(values._NVCTRLAttributeValidValues::u._NVCTRLAttributeValidValues::&lt;unnamed union&gt;::range._NVCTRLAttributeValidValues::&lt;unnamed union&gt;::&lt;unnamed struct&gt;::max / 1000)&#x27; from &#x27;int64_t&#x27; {aka &#x27;long int&#x27;} to &#x27;int&#x27; [-Wnarrowing]
  780 |         Range&lt;int&gt; range{values.u.range.min / 1000, values.u.range.max / 1000};
      |                                                     ~~~~~~~~~~~~~~~~~~~^~~~~~
ninja: build stopped: subcommand failed.</pre>

xpraWithNvenc
<pre>
/nix/store/15h9askp4k1lx44d9871wid23j2a8ijp-glibc-2.42-61-dev/include/bits/stdio2.h(305): error: linkage specification is incompatible with previous &quot;fgets&quot; (declared at line 654 of /nix/store/15h9askp4k1lx44d9871wid23j2a8ijp-glibc-2.42-61-dev/include/stdio.h)
  fgets (char * __restrict const __attribute__ ((__pass_object_size__ (2 &gt; 1))) __s, int __n,
  ^

/nix/store/15h9askp4k1lx44d9871wid23j2a8ijp-glibc-2.42-61-dev/include/bits/stdio2.h(322): error: linkage specification is incompatible with previous &quot;fread&quot; (declared at line 728 of /nix/store/15h9askp4k1lx44d9871wid23j2a8ijp-glibc-2.42-61-dev/include/stdio.h)
  fread (void * __restrict const __attribute__ ((__pass_object_size__ (2 &gt; 1))) __ptr,
  ^

/nix/store/15h9askp4k1lx44d9871wid23j2a8ijp-glibc-2.42-61-dev/include/bits/stdio2.h(342): error: linkage specification is incompatible with previous &quot;fgets_unlocked&quot; (declared at line 677 of /nix/store/15h9askp4k1lx44d9871wid23j2a8ijp-glibc-2.42-61-dev/include/stdio.h)
  fgets_unlocked (char * __restrict const __attribute__ ((__pass_object_size__ (2 &gt; 1))) __s,
  ^

/nix/store/15h9askp4k1lx44d9871wid23j2a8ijp-glibc-2.42-61-dev/include/bits/stdio2.h(362): error: linkage specification is incompatible with previous &quot;fread_unlocked&quot; (declared at line 756 of /nix/store/15h9askp4k1lx44d9871wid23j2a8ijp-glibc-2.42-61-dev/include/stdio.h)
  fread_unlocked (void * __restrict const __attribute__ ((__pass_object_size__ (0))) __ptr,
  ^

21 errors detected in the compilation of &quot;fs/share/xpra/cuda/BGRA_to_RGBAP.cu&quot;.

failed to rebuild the cuda kernels [&#x27;XRGB_to_NV12&#x27;, &#x27;XRGB_to_YUV444&#x27;, &#x27;BGRX_to_NV12&#x27;, &#x27;BGRX_to_YUV444&#x27;, &#x27;BGRX_to_RGB&#x27;, &#x27;RGBX_to_RGB&#x27;, &#x27;RGBA_to_RGBAP&#x27;, &#x27;BGRA_to_RGBAP&#x27;]</pre>
