From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.production: 580.119.02 -> 580.126.09
Date: Thu, 15 Jan 2026 23:04:49 +0000
Message-ID: <480484.c3757306166@nixpkgs.nixlore.dev>
In-Reply-To: <480484@nixpkgs.nixlore.dev>
References: <480484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480484#issuecomment-3757306166
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 480484 --extra-nixpkgs-config '{ nvidia.acceptLicense = true; }' --checkout commit`
Commit: `aef9d52330f7f4f567687a6d3c0d3d9f8197841e`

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

  :x: 22 packages failed to build:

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
- linuxKernel.packages.linux_5_10.nvidia_x11_production_open
- linuxKernel.packages.linux_5_15.nvidia_x11_production_open
- linuxKernel.packages.linux_6_18.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_lqx.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_vulkan_beta_open)
- linuxKernel.packages.linux_zen.nvidia_x11_vulkan_beta_open
- xpraWithNvenc
- xpraWithNvenc.dist

  :white_check_mark: 128 packages built:

- bottles
- bottles-unwrapped
- bumblebee
- gl-gsync-demo
- goverlay
- goverlay.man
- gwe
- libvibrant
- linuxKernel.packages.linux_5_10.nvidia_x11
- linuxKernel.packages.linux_5_10.nvidia_x11.bin
- linuxKernel.packages.linux_5_10.nvidia_x11.firmware
- linuxKernel.packages.linux_5_10.nvidia_x11.lib32
- linuxKernel.packages.linux_5_10.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_5_10.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_5_10.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_5_10.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_5_10.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_5_15.nvidia_x11
- linuxKernel.packages.linux_5_15.nvidia_x11.bin
- linuxKernel.packages.linux_5_15.nvidia_x11.firmware
- linuxKernel.packages.linux_5_15.nvidia_x11.lib32
- linuxKernel.packages.linux_5_15.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_5_15.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_5_15.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_5_15.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_5_15.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_6_1.nvidia_x11
- linuxKernel.packages.linux_6_1.nvidia_x11.bin
- linuxKernel.packages.linux_6_1.nvidia_x11.firmware
- linuxKernel.packages.linux_6_1.nvidia_x11.lib32
- linuxKernel.packages.linux_6_1.nvidia_x11_production_open
- linuxKernel.packages.linux_6_1.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_6_1.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_6_1.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_6_1.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_6_1.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_6_12.nvidia_x11
- linuxKernel.packages.linux_6_12.nvidia_x11.bin
- linuxKernel.packages.linux_6_12.nvidia_x11.firmware
- linuxKernel.packages.linux_6_12.nvidia_x11.lib32
- linuxKernel.packages.linux_6_12.nvidia_x11_production_open
- linuxKernel.packages.linux_6_12.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_6_12.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_6_12.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_6_12.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_6_12.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_hardened.nvidia_x11 (linuxKernel.packages.linux_6_12_hardened.nvidia_x11)
- linuxKernel.packages.linux_hardened.nvidia_x11.bin (linuxKernel.packages.linux_6_12_hardened.nvidia_x11.bin)
- linuxKernel.packages.linux_hardened.nvidia_x11.firmware (linuxKernel.packages.linux_6_12_hardened.nvidia_x11.firmware)
- linuxKernel.packages.linux_hardened.nvidia_x11.lib32 (linuxKernel.packages.linux_6_12_hardened.nvidia_x11.lib32)
- linuxKernel.packages.linux_hardened.nvidia_x11_production_open (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_production_open)
- linuxKernel.packages.linux_hardened.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_vulkan_beta)
- linuxKernel.packages.linux_hardened.nvidia_x11_vulkan_beta.bin (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_vulkan_beta.bin)
- linuxKernel.packages.linux_hardened.nvidia_x11_vulkan_beta.firmware (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_vulkan_beta.firmware)
- linuxKernel.packages.linux_hardened.nvidia_x11_vulkan_beta.lib32 (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_vulkan_beta.lib32)
- linuxKernel.packages.linux_hardened.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_vulkan_beta_open)
- linuxKernel.packages.linux_6_18.nvidia_x11
- linuxKernel.packages.linux_6_18.nvidia_x11.bin
- linuxKernel.packages.linux_6_18.nvidia_x11.firmware
- linuxKernel.packages.linux_6_18.nvidia_x11.lib32
- linuxKernel.packages.linux_6_18.nvidia_x11_production_open
- linuxKernel.packages.linux_6_18.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_6_18.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_6_18.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_6_18.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_6_6.nvidia_x11
- linuxKernel.packages.linux_6_6.nvidia_x11.bin
- linuxKernel.packages.linux_6_6.nvidia_x11.firmware
- linuxKernel.packages.linux_6_6.nvidia_x11.lib32
- linuxKernel.packages.linux_6_6.nvidia_x11_production_open
- linuxKernel.packages.linux_6_6.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_6_6.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_6_6.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_6_6.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_6_6.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_lqx.nvidia_x11
- linuxKernel.packages.linux_lqx.nvidia_x11.bin
- linuxKernel.packages.linux_lqx.nvidia_x11.firmware
- linuxKernel.packages.linux_lqx.nvidia_x11.lib32
- linuxKernel.packages.linux_lqx.nvidia_x11_production_open
- linuxKernel.packages.linux_lqx.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_lqx.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_lqx.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_lqx.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_xanmod.nvidia_x11
- linuxKernel.packages.linux_xanmod.nvidia_x11.bin
- linuxKernel.packages.linux_xanmod.nvidia_x11.firmware
- linuxKernel.packages.linux_xanmod.nvidia_x11.lib32
- linuxKernel.packages.linux_xanmod.nvidia_x11_production_open
- linuxKernel.packages.linux_xanmod.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_xanmod.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_xanmod.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_xanmod.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_xanmod.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11 (linuxKernel.packages.linux_xanmod_stable.nvidia_x11)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11.bin (linuxKernel.packages.linux_xanmod_stable.nvidia_x11.bin)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11.firmware (linuxKernel.packages.linux_xanmod_stable.nvidia_x11.firmware)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11.lib32 (linuxKernel.packages.linux_xanmod_stable.nvidia_x11.lib32)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_production_open (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_production_open)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_vulkan_beta)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_vulkan_beta.bin (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_vulkan_beta.bin)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_vulkan_beta.firmware (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_vulkan_beta.firmware)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_vulkan_beta.lib32 (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_vulkan_beta.lib32)
- linuxKernel.packages.linux_zen.nvidia_x11
- linuxKernel.packages.linux_zen.nvidia_x11.bin
- linuxKernel.packages.linux_zen.nvidia_x11.firmware
- linuxKernel.packages.linux_zen.nvidia_x11.lib32
- linuxKernel.packages.linux_zen.nvidia_x11_production_open
- linuxKernel.packages.linux_zen.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_zen.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_zen.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_zen.nvidia_x11_vulkan_beta.lib32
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
- xfce4-sensors-plugin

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

linuxKernel.packages.linux_5_10.nvidia_x11_production_open
<pre>  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_gpu_semaphore_test.o
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_mem_test.o
/build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.c:3285:42: warning: &#x27;struct folio&#x27; declared inside parameter list will not be visible outside of this definition or declaration
 3285 | static void device_p2p_folio_free(struct folio *folio)
      |                                          ^~~~~
/build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.c: In function &#x27;device_p2p_folio_free&#x27;:
/build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.c:3287:32: error: invalid use of undefined type &#x27;struct folio&#x27;
 3287 |     device_p2p_page_free(&amp;folio-&gt;page);
      |                                ^~
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_rm_mem_test.o
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_page_tree_test.o
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_tracker_test.o
make[4]: *** [/nix/store/3v1di70zl1sfxzjnfh5bwfrrkngc0n6b-linux-5.10.247-dev/lib/modules/5.10.247/source/scripts/Makefile.build:286: /build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.o] Error 1
make[4]: *** Waiting for unfinished jobs....
make[3]: *** [/nix/store/3v1di70zl1sfxzjnfh5bwfrrkngc0n6b-linux-5.10.247-dev/lib/modules/5.10.247/source/Makefile:1853: /build/source/kernel-open] Error 2
make[2]: *** [Makefile:192: __sub-make] Error 2
make[2]: Leaving directory &#x27;/nix/store/3v1di70zl1sfxzjnfh5bwfrrkngc0n6b-linux-5.10.247-dev/lib/modules/5.10.247/source&#x27;
make[1]: *** [Makefile:138: modules] Error 2
make[1]: Leaving directory &#x27;/build/source/kernel-open&#x27;
make: *** [Makefile:59: modules] Error 2</pre>

linuxKernel.packages.linux_5_15.nvidia_x11_production_open
<pre>  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_range_tree_test.o
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_range_allocator_test.o
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_gpu_semaphore_test.o
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_mem_test.o
/build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.c:3285:42: warning: &#x27;struct folio&#x27; declared inside parameter list will not be visible outside of this definition or declaration
 3285 | static void device_p2p_folio_free(struct folio *folio)
      |                                          ^~~~~
/build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.c: In function &#x27;device_p2p_folio_free&#x27;:
/build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.c:3287:32: error: invalid use of undefined type &#x27;struct folio&#x27;
 3287 |     device_p2p_page_free(&amp;folio-&gt;page);
      |                                ^~
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_rm_mem_test.o
make[4]: *** [/nix/store/yx9qvasrcka1q8z5kqza7yawgmf666wi-linux-5.15.197-dev/lib/modules/5.15.197/source/scripts/Makefile.build:289: /build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.o] Error 1
make[4]: *** Waiting for unfinished jobs....
make[3]: *** [/nix/store/yx9qvasrcka1q8z5kqza7yawgmf666wi-linux-5.15.197-dev/lib/modules/5.15.197/source/Makefile:1924: /build/source/kernel-open] Error 2
make[2]: *** [Makefile:226: __sub-make] Error 2
make[2]: Leaving directory &#x27;/nix/store/yx9qvasrcka1q8z5kqza7yawgmf666wi-linux-5.15.197-dev/lib/modules/5.15.197/source&#x27;
make[1]: *** [Makefile:138: modules] Error 2
make[1]: Leaving directory &#x27;/build/source/kernel-open&#x27;
make: *** [Makefile:59: modules] Error 2</pre>

linuxKernel.packages.linux_6_18.nvidia_x11_vulkan_beta_open
<pre>In file included from /nix/store/p5wfsvkxk567my80zdhw8bnsn0cpjbyy-linux-6.18.5-dev/lib/modules/6.18.5/source/include/linux/mm.h:33,
                 from ././common/inc/nv-pgprot.h:30,
                 from ././common/inc/nv-linux.h:33,
                 from nvidia-uvm/uvm_linux.h:40,
                 from nvidia-uvm/uvm_common.h:43,
                 from nvidia-uvm/uvm_va_range_device_p2p.c:24:
/nix/store/p5wfsvkxk567my80zdhw8bnsn0cpjbyy-linux-6.18.5-dev/lib/modules/6.18.5/source/include/linux/memremap.h:214:21: note: declared here
  214 | struct dev_pagemap *get_dev_pagemap(unsigned long pfn);
      |                     ^~~~~~~~~~~~~~~
  CC [M]  nvidia-uvm/uvm_push.o
make[5]: *** [/nix/store/p5wfsvkxk567my80zdhw8bnsn0cpjbyy-linux-6.18.5-dev/lib/modules/6.18.5/source/scripts/Makefile.build:287: nvidia-uvm/uvm_va_range_device_p2p.o] Error 1
make[5]: *** Waiting for unfinished jobs....
make[4]: *** [/nix/store/p5wfsvkxk567my80zdhw8bnsn0cpjbyy-linux-6.18.5-dev/lib/modules/6.18.5/source/Makefile:2010: .] Error 2
make[3]: *** [/nix/store/p5wfsvkxk567my80zdhw8bnsn0cpjbyy-linux-6.18.5-dev/lib/modules/6.18.5/source/Makefile:248: __sub-make] Error 2
make[3]: Leaving directory &#x27;/build/source/kernel-open&#x27;
make[2]: *** [Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/nix/store/p5wfsvkxk567my80zdhw8bnsn0cpjbyy-linux-6.18.5-dev/lib/modules/6.18.5/source&#x27;
make[1]: *** [Makefile:138: modules] Error 2
make[1]: Leaving directory &#x27;/build/source/kernel-open&#x27;
make: *** [Makefile:59: modules] Error 2</pre>

linuxKernel.packages.linux_lqx.nvidia_x11_vulkan_beta_open
<pre>      |             ^~~~~~~~~~~~~~~
In file included from /nix/store/an30gvrd4n36q08x7f1f8dspqxy3bida-linux-lqx-6.18.4-dev/lib/modules/6.18.4-lqx1/source/include/linux/mm.h:33,
                 from ././common/inc/nv-pgprot.h:30,
                 from ././common/inc/nv-linux.h:33,
                 from nvidia-uvm/uvm_linux.h:40,
                 from nvidia-uvm/uvm_common.h:43,
                 from nvidia-uvm/uvm_va_range_device_p2p.c:24:
/nix/store/an30gvrd4n36q08x7f1f8dspqxy3bida-linux-lqx-6.18.4-dev/lib/modules/6.18.4-lqx1/source/include/linux/memremap.h:214:21: note: declared here
  214 | struct dev_pagemap *get_dev_pagemap(unsigned long pfn);
      |                     ^~~~~~~~~~~~~~~
make[5]: *** [/nix/store/an30gvrd4n36q08x7f1f8dspqxy3bida-linux-lqx-6.18.4-dev/lib/modules/6.18.4-lqx1/source/scripts/Makefile.build:287: nvidia-uvm/uvm_va_range_device_p2p.o] Error 1
make[5]: *** Waiting for unfinished jobs....
make[4]: *** [/nix/store/an30gvrd4n36q08x7f1f8dspqxy3bida-linux-lqx-6.18.4-dev/lib/modules/6.18.4-lqx1/source/Makefile:2008: .] Error 2
make[3]: *** [/nix/store/an30gvrd4n36q08x7f1f8dspqxy3bida-linux-lqx-6.18.4-dev/lib/modules/6.18.4-lqx1/source/Makefile:248: __sub-make] Error 2
make[3]: Leaving directory &#x27;/build/source/kernel-open&#x27;
make[2]: *** [Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/nix/store/an30gvrd4n36q08x7f1f8dspqxy3bida-linux-lqx-6.18.4-dev/lib/modules/6.18.4-lqx1/source&#x27;
make[1]: *** [Makefile:138: modules] Error 2
make[1]: Leaving directory &#x27;/build/source/kernel-open&#x27;
make: *** [Makefile:59: modules] Error 2</pre>

linuxKernel.packages.linux_xanmod_latest.nvidia_x11_vulkan_beta_open
<pre>      |             ^~~~~~~~~~~~~~~
In file included from /nix/store/3brwgg5rs9h1663f26s45jc2r76gpj3g-linux-xanmod-6.18.4-dev/lib/modules/6.18.4-xanmod1/source/include/linux/mm.h:33,
                 from ././common/inc/nv-pgprot.h:30,
                 from ././common/inc/nv-linux.h:33,
                 from nvidia-uvm/uvm_linux.h:40,
                 from nvidia-uvm/uvm_common.h:43,
                 from nvidia-uvm/uvm_va_range_device_p2p.c:24:
/nix/store/3brwgg5rs9h1663f26s45jc2r76gpj3g-linux-xanmod-6.18.4-dev/lib/modules/6.18.4-xanmod1/source/include/linux/memremap.h:214:21: note: declared here
  214 | struct dev_pagemap *get_dev_pagemap(unsigned long pfn);
      |                     ^~~~~~~~~~~~~~~
make[5]: *** [/nix/store/3brwgg5rs9h1663f26s45jc2r76gpj3g-linux-xanmod-6.18.4-dev/lib/modules/6.18.4-xanmod1/source/scripts/Makefile.build:287: nvidia-uvm/uvm_va_range_device_p2p.o] Error 1
make[5]: *** Waiting for unfinished jobs....
make[4]: *** [/nix/store/3brwgg5rs9h1663f26s45jc2r76gpj3g-linux-xanmod-6.18.4-dev/lib/modules/6.18.4-xanmod1/source/Makefile:2015: .] Error 2
make[3]: *** [/nix/store/3brwgg5rs9h1663f26s45jc2r76gpj3g-linux-xanmod-6.18.4-dev/lib/modules/6.18.4-xanmod1/source/Makefile:248: __sub-make] Error 2
make[3]: Leaving directory &#x27;/build/source/kernel-open&#x27;
make[2]: *** [Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/nix/store/3brwgg5rs9h1663f26s45jc2r76gpj3g-linux-xanmod-6.18.4-dev/lib/modules/6.18.4-xanmod1/source&#x27;
make[1]: *** [Makefile:138: modules] Error 2
make[1]: Leaving directory &#x27;/build/source/kernel-open&#x27;
make: *** [Makefile:59: modules] Error 2</pre>

linuxKernel.packages.linux_zen.nvidia_x11_vulkan_beta_open
<pre>      |             ^~~~~~~~~~~~~~~
In file included from /nix/store/zpqgwgibl3hdh9xzlbfmrzb57d5r608f-linux-zen-6.18.4-dev/lib/modules/6.18.4-zen1/source/include/linux/mm.h:33,
                 from ././common/inc/nv-pgprot.h:30,
                 from ././common/inc/nv-linux.h:33,
                 from nvidia-uvm/uvm_linux.h:40,
                 from nvidia-uvm/uvm_common.h:43,
                 from nvidia-uvm/uvm_va_range_device_p2p.c:24:
/nix/store/zpqgwgibl3hdh9xzlbfmrzb57d5r608f-linux-zen-6.18.4-dev/lib/modules/6.18.4-zen1/source/include/linux/memremap.h:214:21: note: declared here
  214 | struct dev_pagemap *get_dev_pagemap(unsigned long pfn);
      |                     ^~~~~~~~~~~~~~~
make[5]: *** [/nix/store/zpqgwgibl3hdh9xzlbfmrzb57d5r608f-linux-zen-6.18.4-dev/lib/modules/6.18.4-zen1/source/scripts/Makefile.build:287: nvidia-uvm/uvm_va_range_device_p2p.o] Error 1
make[5]: *** Waiting for unfinished jobs....
make[4]: *** [/nix/store/zpqgwgibl3hdh9xzlbfmrzb57d5r608f-linux-zen-6.18.4-dev/lib/modules/6.18.4-zen1/source/Makefile:2008: .] Error 2
make[3]: *** [/nix/store/zpqgwgibl3hdh9xzlbfmrzb57d5r608f-linux-zen-6.18.4-dev/lib/modules/6.18.4-zen1/source/Makefile:248: __sub-make] Error 2
make[3]: Leaving directory &#x27;/build/source/kernel-open&#x27;
make[2]: *** [Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/nix/store/zpqgwgibl3hdh9xzlbfmrzb57d5r608f-linux-zen-6.18.4-dev/lib/modules/6.18.4-zen1/source&#x27;
make[1]: *** [Makefile:138: modules] Error 2
make[1]: Leaving directory &#x27;/build/source/kernel-open&#x27;
make: *** [Makefile:59: modules] Error 2</pre>

xpraWithNvenc
<pre>
/nix/store/dj43clc5ff7jjnfmhbaj6q4q0h8kpfpm-glibc-2.40-66-dev/include/bits/stdio2.h(305): error: linkage specification is incompatible with previous &quot;fgets&quot; (declared at line 654 of /nix/store/dj43clc5ff7jjnfmhbaj6q4q0h8kpfpm-glibc-2.40-66-dev/include/stdio.h)
  fgets (char * __restrict const __attribute__ ((__pass_object_size__ (2 &gt; 1))) __s, int __n,
  ^

/nix/store/dj43clc5ff7jjnfmhbaj6q4q0h8kpfpm-glibc-2.40-66-dev/include/bits/stdio2.h(322): error: linkage specification is incompatible with previous &quot;fread&quot; (declared at line 728 of /nix/store/dj43clc5ff7jjnfmhbaj6q4q0h8kpfpm-glibc-2.40-66-dev/include/stdio.h)
  fread (void * __restrict const __attribute__ ((__pass_object_size__ (2 &gt; 1))) __ptr,
  ^

/nix/store/dj43clc5ff7jjnfmhbaj6q4q0h8kpfpm-glibc-2.40-66-dev/include/bits/stdio2.h(342): error: linkage specification is incompatible with previous &quot;fgets_unlocked&quot; (declared at line 677 of /nix/store/dj43clc5ff7jjnfmhbaj6q4q0h8kpfpm-glibc-2.40-66-dev/include/stdio.h)
  fgets_unlocked (char * __restrict const __attribute__ ((__pass_object_size__ (2 &gt; 1))) __s,
  ^

/nix/store/dj43clc5ff7jjnfmhbaj6q4q0h8kpfpm-glibc-2.40-66-dev/include/bits/stdio2.h(362): error: linkage specification is incompatible with previous &quot;fread_unlocked&quot; (declared at line 756 of /nix/store/dj43clc5ff7jjnfmhbaj6q4q0h8kpfpm-glibc-2.40-66-dev/include/stdio.h)
  fread_unlocked (void * __restrict const __attribute__ ((__pass_object_size__ (0))) __ptr,
  ^

21 errors detected in the compilation of &quot;fs/share/xpra/cuda/RGBA_to_RGBAP.cu&quot;.

failed to rebuild the cuda kernels [&#x27;XRGB_to_NV12&#x27;, &#x27;XRGB_to_YUV444&#x27;, &#x27;BGRX_to_NV12&#x27;, &#x27;BGRX_to_YUV444&#x27;, &#x27;BGRX_to_RGB&#x27;, &#x27;RGBX_to_RGB&#x27;, &#x27;RGBA_to_RGBAP&#x27;, &#x27;BGRA_to_RGBAP&#x27;]</pre>
