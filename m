From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.production: 580.105.08 -> 580.119.02
Date: Fri, 12 Dec 2025 20:21:39 +0000
Message-ID: <470229.c3648022548@nixpkgs.nixlore.dev>
In-Reply-To: <470229@nixpkgs.nixlore.dev>
References: <470229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470229#issuecomment-3648022548
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 470229 --extra-nixpkgs-config '{ nvidia.acceptLicense = true; }' --checkout commit`
Commit: `0c58fa01ea6b04da0e71a85d821ee5f3cca18380`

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

  :x: 21 packages failed to build:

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
- linuxKernel.packages.linux_5_10.nvidia_x11
- linuxKernel.packages.linux_5_10.nvidia_x11.bin
- linuxKernel.packages.linux_5_10.nvidia_x11.firmware
- linuxKernel.packages.linux_5_10.nvidia_x11.lib32
- linuxKernel.packages.linux_5_10.nvidia_x11_latest_open
- xpraWithNvenc
- xpraWithNvenc.dist

  :white_check_mark: 79 packages built:

- bottles
- bottles-unwrapped
- bumblebee
- gl-gsync-demo
- goverlay
- goverlay.man
- gwe
- libvibrant
- linuxKernel.packages.linux_5_15.nvidia_x11
- linuxKernel.packages.linux_5_15.nvidia_x11.bin
- linuxKernel.packages.linux_5_15.nvidia_x11.firmware
- linuxKernel.packages.linux_5_15.nvidia_x11.lib32
- linuxKernel.packages.linux_5_15.nvidia_x11_latest_open
- linuxKernel.packages.linux_6_1.nvidia_x11
- linuxKernel.packages.linux_6_1.nvidia_x11.bin
- linuxKernel.packages.linux_6_1.nvidia_x11.firmware
- linuxKernel.packages.linux_6_1.nvidia_x11.lib32
- linuxKernel.packages.linux_6_1.nvidia_x11_latest_open
- linuxKernel.packages.linux_6_12.nvidia_x11
- linuxKernel.packages.linux_6_12.nvidia_x11.bin
- linuxKernel.packages.linux_6_12.nvidia_x11.firmware
- linuxKernel.packages.linux_6_12.nvidia_x11.lib32
- linuxKernel.packages.linux_6_12.nvidia_x11_latest_open
- linuxKernel.packages.linux_hardened.nvidia_x11 (linuxKernel.packages.linux_6_12_hardened.nvidia_x11)
- linuxKernel.packages.linux_hardened.nvidia_x11.bin (linuxKernel.packages.linux_6_12_hardened.nvidia_x11.bin)
- linuxKernel.packages.linux_hardened.nvidia_x11.firmware (linuxKernel.packages.linux_6_12_hardened.nvidia_x11.firmware)
- linuxKernel.packages.linux_hardened.nvidia_x11.lib32 (linuxKernel.packages.linux_6_12_hardened.nvidia_x11.lib32)
- linuxKernel.packages.linux_hardened.nvidia_x11_latest_open (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_latest_open)
- linuxKernel.packages.linux_6_17.nvidia_x11
- linuxKernel.packages.linux_6_17.nvidia_x11.bin
- linuxKernel.packages.linux_6_17.nvidia_x11.firmware
- linuxKernel.packages.linux_6_17.nvidia_x11.lib32
- linuxKernel.packages.linux_6_17.nvidia_x11_latest_open
- linuxKernel.packages.linux_6_18.nvidia_x11
- linuxKernel.packages.linux_6_18.nvidia_x11.bin
- linuxKernel.packages.linux_6_18.nvidia_x11.firmware
- linuxKernel.packages.linux_6_18.nvidia_x11.lib32
- linuxKernel.packages.linux_6_18.nvidia_x11_latest_open
- linuxKernel.packages.linux_6_6.nvidia_x11
- linuxKernel.packages.linux_6_6.nvidia_x11.bin
- linuxKernel.packages.linux_6_6.nvidia_x11.firmware
- linuxKernel.packages.linux_6_6.nvidia_x11.lib32
- linuxKernel.packages.linux_6_6.nvidia_x11_latest_open
- linuxKernel.packages.linux_lqx.nvidia_x11
- linuxKernel.packages.linux_lqx.nvidia_x11.bin
- linuxKernel.packages.linux_lqx.nvidia_x11.firmware
- linuxKernel.packages.linux_lqx.nvidia_x11.lib32
- linuxKernel.packages.linux_lqx.nvidia_x11_latest_open
- linuxKernel.packages.linux_xanmod.nvidia_x11
- linuxKernel.packages.linux_xanmod.nvidia_x11.bin
- linuxKernel.packages.linux_xanmod.nvidia_x11.firmware
- linuxKernel.packages.linux_xanmod.nvidia_x11.lib32
- linuxKernel.packages.linux_xanmod.nvidia_x11_latest_open
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11 (linuxKernel.packages.linux_xanmod_stable.nvidia_x11)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11.bin (linuxKernel.packages.linux_xanmod_stable.nvidia_x11.bin)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11.firmware (linuxKernel.packages.linux_xanmod_stable.nvidia_x11.firmware)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11.lib32 (linuxKernel.packages.linux_xanmod_stable.nvidia_x11.lib32)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_latest_open (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_latest_open)
- linuxKernel.packages.linux_zen.nvidia_x11
- linuxKernel.packages.linux_zen.nvidia_x11.bin
- linuxKernel.packages.linux_zen.nvidia_x11.firmware
- linuxKernel.packages.linux_zen.nvidia_x11.lib32
- linuxKernel.packages.linux_zen.nvidia_x11_latest_open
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
    • In the expression: &quot;chs&quot;
      In the first argument of ‘(:)’, namely ‘(&quot;chs&quot;, ppC2hs)’
      In the expression:
        (&quot;chs&quot;, ppC2hs) : filter (\ x -&gt; fst x /= &quot;chs&quot;) preprocessors
   |
90 |         , hookedPreProcessors = (&quot;chs&quot;, ppC2hs) : filter (\x -&gt; fst x /= &quot;chs&quot;) preprocessors
   |                                  ^^^^^

Setup.hs:90:74: error: [8;;https://errors.haskell.org/messages/GHC-83865GHC-838658;;]
    • Couldn&#x27;t match type ‘[Char]’ with ‘Suffix’
      Expected: Suffix
        Actual: String
    • In the second argument of ‘(/=)’, namely ‘&quot;chs&quot;’
      In the expression: fst x /= &quot;chs&quot;
      In the first argument of ‘filter’, namely ‘(\ x -&gt; fst x /= &quot;chs&quot;)’
   |
90 |         , hookedPreProcessors = (&quot;chs&quot;, ppC2hs) : filter (\x -&gt; fst x /= &quot;chs&quot;) preprocessors
   |                                                                          ^^^^^
</pre>

xpraWithNvenc
<pre>
/nix/store/gi4cz4ir3zlwhf1azqfgxqdnczfrwsr7-glibc-2.40-66-dev/include/bits/stdio2.h(305): error: linkage specification is incompatible with previous &quot;fgets&quot; (declared at line 654 of /nix/store/gi4cz4ir3zlwhf1azqfgxqdnczfrwsr7-glibc-2.40-66-dev/include/stdio.h)
  fgets (char * __restrict const __attribute__ ((__pass_object_size__ (2 &gt; 1))) __s, int __n,
  ^

/nix/store/gi4cz4ir3zlwhf1azqfgxqdnczfrwsr7-glibc-2.40-66-dev/include/bits/stdio2.h(322): error: linkage specification is incompatible with previous &quot;fread&quot; (declared at line 728 of /nix/store/gi4cz4ir3zlwhf1azqfgxqdnczfrwsr7-glibc-2.40-66-dev/include/stdio.h)
  fread (void * __restrict const __attribute__ ((__pass_object_size__ (2 &gt; 1))) __ptr,
  ^

/nix/store/gi4cz4ir3zlwhf1azqfgxqdnczfrwsr7-glibc-2.40-66-dev/include/bits/stdio2.h(342): error: linkage specification is incompatible with previous &quot;fgets_unlocked&quot; (declared at line 677 of /nix/store/gi4cz4ir3zlwhf1azqfgxqdnczfrwsr7-glibc-2.40-66-dev/include/stdio.h)
  fgets_unlocked (char * __restrict const __attribute__ ((__pass_object_size__ (2 &gt; 1))) __s,
  ^

/nix/store/gi4cz4ir3zlwhf1azqfgxqdnczfrwsr7-glibc-2.40-66-dev/include/bits/stdio2.h(362): error: linkage specification is incompatible with previous &quot;fread_unlocked&quot; (declared at line 756 of /nix/store/gi4cz4ir3zlwhf1azqfgxqdnczfrwsr7-glibc-2.40-66-dev/include/stdio.h)
  fread_unlocked (void * __restrict const __attribute__ ((__pass_object_size__ (0))) __ptr,
  ^

21 errors detected in the compilation of &quot;fs/share/xpra/cuda/XRGB_to_NV12.cu&quot;.

failed to rebuild the cuda kernels [&#x27;XRGB_to_NV12&#x27;, &#x27;XRGB_to_YUV444&#x27;, &#x27;BGRX_to_NV12&#x27;, &#x27;BGRX_to_YUV444&#x27;, &#x27;BGRX_to_RGB&#x27;, &#x27;RGBX_to_RGB&#x27;, &#x27;RGBA_to_RGBAP&#x27;, &#x27;BGRA_to_RGBAP&#x27;]</pre>
