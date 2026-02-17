From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.vulkan_beta: 580.94.17 -> 580.94.18
Date: Tue, 17 Feb 2026 21:19:08 +0000
Message-ID: <491501.c3917140959@nixpkgs.nixlore.dev>
In-Reply-To: <491501@nixpkgs.nixlore.dev>
References: <491501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491501#issuecomment-3917140959
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 491501 --extra-nixpkgs-config '{ nvidia.acceptLicense = true; }' --checkout commit`
Commit: `71aff07dc84f9a499b00285773790e205636aadf`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- linuxKernel.packages.linux_5_10.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_5_15.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_6_19.nvidia_x11_vulkan_beta_open

  :white_check_mark: 58 packages built:

- linuxKernel.packages.linux_5_10.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_5_10.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_5_10.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_5_10.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_5_15.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_5_15.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_5_15.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_5_15.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_6_1.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_6_1.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_6_1.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_6_1.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_6_1.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_6_12.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_6_12.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_6_12.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_6_12.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_6_12.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_hardened.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_vulkan_beta)
- linuxKernel.packages.linux_hardened.nvidia_x11_vulkan_beta.bin (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_vulkan_beta.bin)
- linuxKernel.packages.linux_hardened.nvidia_x11_vulkan_beta.firmware (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_vulkan_beta.firmware)
- linuxKernel.packages.linux_hardened.nvidia_x11_vulkan_beta.lib32 (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_vulkan_beta.lib32)
- linuxKernel.packages.linux_hardened.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_vulkan_beta_open)
- linuxKernel.packages.linux_6_18.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_6_18.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_6_18.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_6_18.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_6_18.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_6_19.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_6_19.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_6_19.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_6_19.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_6_6.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_6_6.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_6_6.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_6_6.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_6_6.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_lqx.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_lqx.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_lqx.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_lqx.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_lqx.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_xanmod.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_xanmod.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_xanmod.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_xanmod.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_xanmod.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_vulkan_beta)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_vulkan_beta.bin (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_vulkan_beta.bin)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_vulkan_beta.firmware (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_vulkan_beta.firmware)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_vulkan_beta.lib32 (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_vulkan_beta.lib32)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_vulkan_beta_open)
- linuxKernel.packages.linux_zen.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_zen.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_zen.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_zen.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_zen.nvidia_x11_vulkan_beta_open
- nixpkgs-manual

---

Error logs: `x86_64-linux`

linuxKernel.packages.linux_5_10.nvidia_x11_vulkan_beta_open
<pre>  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_ats.o
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_ats_faults.o
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_ats_sva.o
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_conf_computing.o
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_test.o
/build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.c:3285:42: warning: &#x27;struct folio&#x27; declared inside parameter list will not be visible outside of this definition or declaration
 3285 | static void device_p2p_folio_free(struct folio *folio)
      |                                          ^~~~~
/build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.c: In function &#x27;device_p2p_folio_free&#x27;:
/build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.c:3287:32: error: invalid use of undefined type &#x27;struct folio&#x27;
 3287 |     device_p2p_page_free(&amp;folio-&gt;page);
      |                                ^~
make[4]: *** [/nix/store/73wjymxjy2h7hq3cyyzvwmcj9crafdpp-linux-5.10.250-dev/lib/modules/5.10.250/source/scripts/Makefile.build:286: /build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.o] Error 1
make[4]: *** Waiting for unfinished jobs....
make[3]: *** [/nix/store/73wjymxjy2h7hq3cyyzvwmcj9crafdpp-linux-5.10.250-dev/lib/modules/5.10.250/source/Makefile:1853: /build/source/kernel-open] Error 2
make[2]: *** [Makefile:192: __sub-make] Error 2
make[2]: Leaving directory &#x27;/nix/store/73wjymxjy2h7hq3cyyzvwmcj9crafdpp-linux-5.10.250-dev/lib/modules/5.10.250/source&#x27;
make[1]: *** [Makefile:138: modules] Error 2
make[1]: Leaving directory &#x27;/build/source/kernel-open&#x27;
make: *** [Makefile:59: modules] Error 2</pre>

linuxKernel.packages.linux_5_15.nvidia_x11_vulkan_beta_open
<pre>  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_test_rng.o
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_range_tree_test.o
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_range_allocator_test.o
/build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.c:3285:42: warning: &#x27;struct folio&#x27; declared inside parameter list will not be visible outside of this definition or declaration
 3285 | static void device_p2p_folio_free(struct folio *folio)
      |                                          ^~~~~
/build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.c: In function &#x27;device_p2p_folio_free&#x27;:
/build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.c:3287:32: error: invalid use of undefined type &#x27;struct folio&#x27;
 3287 |     device_p2p_page_free(&amp;folio-&gt;page);
      |                                ^~
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_gpu_semaphore_test.o
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_mem_test.o
make[4]: *** [/nix/store/m7lvharrl73wrf9di3bkd37jb1ccmapm-linux-5.15.200-dev/lib/modules/5.15.200/source/scripts/Makefile.build:289: /build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.o] Error 1
make[4]: *** Waiting for unfinished jobs....
make[3]: *** [/nix/store/m7lvharrl73wrf9di3bkd37jb1ccmapm-linux-5.15.200-dev/lib/modules/5.15.200/source/Makefile:1924: /build/source/kernel-open] Error 2
make[2]: *** [Makefile:226: __sub-make] Error 2
make[2]: Leaving directory &#x27;/nix/store/m7lvharrl73wrf9di3bkd37jb1ccmapm-linux-5.15.200-dev/lib/modules/5.15.200/source&#x27;
make[1]: *** [Makefile:138: modules] Error 2
make[1]: Leaving directory &#x27;/build/source/kernel-open&#x27;
make: *** [Makefile:59: modules] Error 2</pre>

linuxKernel.packages.linux_6_19.nvidia_x11_vulkan_beta_open
<pre>                 from ././common/inc/nv-linux.h:33,
                 from nvidia-uvm/uvm_linux.h:40,
                 from nvidia-uvm/uvm_common.h:43,
                 from nvidia-uvm/uvm_va_block_types.h:27,
                 from nvidia-uvm/uvm_hmm.h:29,
                 from nvidia-uvm/uvm_hmm.c:24:
/nix/store/b4kf7sphmydjzswhm3yyn90qj2a7v4iv-linux-6.19-dev/lib/modules/6.19.0/source/include/linux/memremap.h:227:6: note: declared here
  227 | void zone_device_page_init(struct page *page, struct dev_pagemap *pgmap,
      |      ^~~~~~~~~~~~~~~~~~~~~
  CC [M]  nvidia-uvm/uvm_rm_mem_test.o
make[5]: *** [/nix/store/b4kf7sphmydjzswhm3yyn90qj2a7v4iv-linux-6.19-dev/lib/modules/6.19.0/source/scripts/Makefile.build:289: nvidia-uvm/uvm_hmm.o] Error 1
make[5]: *** Waiting for unfinished jobs....
make[4]: *** [/nix/store/b4kf7sphmydjzswhm3yyn90qj2a7v4iv-linux-6.19-dev/lib/modules/6.19.0/source/Makefile:2055: .] Error 2
make[3]: *** [/nix/store/b4kf7sphmydjzswhm3yyn90qj2a7v4iv-linux-6.19-dev/lib/modules/6.19.0/source/Makefile:248: __sub-make] Error 2
make[3]: Leaving directory &#x27;/build/source/kernel-open&#x27;
make[2]: *** [Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/nix/store/b4kf7sphmydjzswhm3yyn90qj2a7v4iv-linux-6.19-dev/lib/modules/6.19.0/source&#x27;
make[1]: *** [Makefile:138: modules] Error 2
make[1]: Leaving directory &#x27;/build/source/kernel-open&#x27;
make: *** [Makefile:59: modules] Error 2</pre>
