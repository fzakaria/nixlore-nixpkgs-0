From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.beta: 590.44.01 -> 595.45.04
Date: Thu, 05 Mar 2026 17:49:35 +0000
Message-ID: <496945.c4006673253@nixpkgs.nixlore.dev>
In-Reply-To: <496945@nixpkgs.nixlore.dev>
References: <496945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496945#issuecomment-4006673253
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 496945 --extra-nixpkgs-config '{ nvidia.acceptLicense = true; }' --checkout commit`
Commit: `ec0a282f18c1f156cd4fccb82ad517d9a959cda5`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- linuxKernel.packages.linux_5_10.nvidia_x11_beta_open
- linuxKernel.packages.linux_5_15.nvidia_x11_beta_open
- linuxKernel.packages.linux_6_19.nvidia_x11_latest_open
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_latest_open (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_latest_open)

  :white_check_mark: 117 packages built:

- linuxKernel.packages.linux_5_10.nvidia_x11_beta
- linuxKernel.packages.linux_5_10.nvidia_x11_beta.bin
- linuxKernel.packages.linux_5_10.nvidia_x11_beta.firmware
- linuxKernel.packages.linux_5_10.nvidia_x11_beta.lib32
- linuxKernel.packages.linux_5_10.nvidia_x11_latest
- linuxKernel.packages.linux_5_10.nvidia_x11_latest.bin
- linuxKernel.packages.linux_5_10.nvidia_x11_latest.firmware
- linuxKernel.packages.linux_5_10.nvidia_x11_latest.lib32
- linuxKernel.packages.linux_5_10.nvidia_x11_latest_open
- linuxKernel.packages.linux_5_15.nvidia_x11_beta
- linuxKernel.packages.linux_5_15.nvidia_x11_beta.bin
- linuxKernel.packages.linux_5_15.nvidia_x11_beta.firmware
- linuxKernel.packages.linux_5_15.nvidia_x11_beta.lib32
- linuxKernel.packages.linux_5_15.nvidia_x11_latest
- linuxKernel.packages.linux_5_15.nvidia_x11_latest.bin
- linuxKernel.packages.linux_5_15.nvidia_x11_latest.firmware
- linuxKernel.packages.linux_5_15.nvidia_x11_latest.lib32
- linuxKernel.packages.linux_5_15.nvidia_x11_latest_open
- linuxKernel.packages.linux_6_1.nvidia_x11_beta
- linuxKernel.packages.linux_6_1.nvidia_x11_beta.bin
- linuxKernel.packages.linux_6_1.nvidia_x11_beta.firmware
- linuxKernel.packages.linux_6_1.nvidia_x11_beta.lib32
- linuxKernel.packages.linux_6_1.nvidia_x11_beta_open
- linuxKernel.packages.linux_6_1.nvidia_x11_latest
- linuxKernel.packages.linux_6_1.nvidia_x11_latest.bin
- linuxKernel.packages.linux_6_1.nvidia_x11_latest.firmware
- linuxKernel.packages.linux_6_1.nvidia_x11_latest.lib32
- linuxKernel.packages.linux_6_1.nvidia_x11_latest_open
- linuxKernel.packages.linux_6_12.nvidia_x11_beta
- linuxKernel.packages.linux_6_12.nvidia_x11_beta.bin
- linuxKernel.packages.linux_6_12.nvidia_x11_beta.firmware
- linuxKernel.packages.linux_6_12.nvidia_x11_beta.lib32
- linuxKernel.packages.linux_6_12.nvidia_x11_beta_open
- linuxKernel.packages.linux_6_12.nvidia_x11_latest
- linuxKernel.packages.linux_6_12.nvidia_x11_latest.bin
- linuxKernel.packages.linux_6_12.nvidia_x11_latest.firmware
- linuxKernel.packages.linux_6_12.nvidia_x11_latest.lib32
- linuxKernel.packages.linux_6_12.nvidia_x11_latest_open
- linuxKernel.packages.linux_hardened.nvidia_x11_beta (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_beta)
- linuxKernel.packages.linux_hardened.nvidia_x11_beta.bin (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_beta.bin)
- linuxKernel.packages.linux_hardened.nvidia_x11_beta.firmware (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_beta.firmware)
- linuxKernel.packages.linux_hardened.nvidia_x11_beta.lib32 (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_beta.lib32)
- linuxKernel.packages.linux_hardened.nvidia_x11_beta_open (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_beta_open)
- linuxKernel.packages.linux_hardened.nvidia_x11_latest (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_latest)
- linuxKernel.packages.linux_hardened.nvidia_x11_latest.bin (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_latest.bin)
- linuxKernel.packages.linux_hardened.nvidia_x11_latest.firmware (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_latest.firmware)
- linuxKernel.packages.linux_hardened.nvidia_x11_latest.lib32 (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_latest.lib32)
- linuxKernel.packages.linux_hardened.nvidia_x11_latest_open (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_latest_open)
- linuxKernel.packages.linux_6_18.nvidia_x11_beta
- linuxKernel.packages.linux_6_18.nvidia_x11_beta.bin
- linuxKernel.packages.linux_6_18.nvidia_x11_beta.firmware
- linuxKernel.packages.linux_6_18.nvidia_x11_beta.lib32
- linuxKernel.packages.linux_6_18.nvidia_x11_beta_open
- linuxKernel.packages.linux_6_18.nvidia_x11_latest
- linuxKernel.packages.linux_6_18.nvidia_x11_latest.bin
- linuxKernel.packages.linux_6_18.nvidia_x11_latest.firmware
- linuxKernel.packages.linux_6_18.nvidia_x11_latest.lib32
- linuxKernel.packages.linux_6_18.nvidia_x11_latest_open
- linuxKernel.packages.linux_6_19.nvidia_x11_beta
- linuxKernel.packages.linux_6_19.nvidia_x11_beta.bin
- linuxKernel.packages.linux_6_19.nvidia_x11_beta.firmware
- linuxKernel.packages.linux_6_19.nvidia_x11_beta.lib32
- linuxKernel.packages.linux_6_19.nvidia_x11_beta_open
- linuxKernel.packages.linux_6_19.nvidia_x11_latest
- linuxKernel.packages.linux_6_19.nvidia_x11_latest.bin
- linuxKernel.packages.linux_6_19.nvidia_x11_latest.firmware
- linuxKernel.packages.linux_6_19.nvidia_x11_latest.lib32
- linuxKernel.packages.linux_6_6.nvidia_x11_beta
- linuxKernel.packages.linux_6_6.nvidia_x11_beta.bin
- linuxKernel.packages.linux_6_6.nvidia_x11_beta.firmware
- linuxKernel.packages.linux_6_6.nvidia_x11_beta.lib32
- linuxKernel.packages.linux_6_6.nvidia_x11_beta_open
- linuxKernel.packages.linux_6_6.nvidia_x11_latest
- linuxKernel.packages.linux_6_6.nvidia_x11_latest.bin
- linuxKernel.packages.linux_6_6.nvidia_x11_latest.firmware
- linuxKernel.packages.linux_6_6.nvidia_x11_latest.lib32
- linuxKernel.packages.linux_6_6.nvidia_x11_latest_open
- linuxKernel.packages.linux_lqx.nvidia_x11_beta
- linuxKernel.packages.linux_lqx.nvidia_x11_beta.bin
- linuxKernel.packages.linux_lqx.nvidia_x11_beta.firmware
- linuxKernel.packages.linux_lqx.nvidia_x11_beta.lib32
- linuxKernel.packages.linux_lqx.nvidia_x11_beta_open
- linuxKernel.packages.linux_lqx.nvidia_x11_latest
- linuxKernel.packages.linux_lqx.nvidia_x11_latest.bin
- linuxKernel.packages.linux_lqx.nvidia_x11_latest.firmware
- linuxKernel.packages.linux_lqx.nvidia_x11_latest.lib32
- linuxKernel.packages.linux_lqx.nvidia_x11_latest_open
- linuxKernel.packages.linux_xanmod.nvidia_x11_beta
- linuxKernel.packages.linux_xanmod.nvidia_x11_beta.bin
- linuxKernel.packages.linux_xanmod.nvidia_x11_beta.firmware
- linuxKernel.packages.linux_xanmod.nvidia_x11_beta.lib32
- linuxKernel.packages.linux_xanmod.nvidia_x11_beta_open
- linuxKernel.packages.linux_xanmod.nvidia_x11_latest
- linuxKernel.packages.linux_xanmod.nvidia_x11_latest.bin
- linuxKernel.packages.linux_xanmod.nvidia_x11_latest.firmware
- linuxKernel.packages.linux_xanmod.nvidia_x11_latest.lib32
- linuxKernel.packages.linux_xanmod.nvidia_x11_latest_open
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_beta (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_beta)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_beta.bin (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_beta.bin)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_beta.firmware (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_beta.firmware)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_beta.lib32 (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_beta.lib32)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_beta_open (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_beta_open)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_latest (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_latest)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_latest.bin (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_latest.bin)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_latest.firmware (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_latest.firmware)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_latest.lib32 (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_latest.lib32)
- linuxKernel.packages.linux_zen.nvidia_x11_beta
- linuxKernel.packages.linux_zen.nvidia_x11_beta.bin
- linuxKernel.packages.linux_zen.nvidia_x11_beta.firmware
- linuxKernel.packages.linux_zen.nvidia_x11_beta.lib32
- linuxKernel.packages.linux_zen.nvidia_x11_beta_open
- linuxKernel.packages.linux_zen.nvidia_x11_latest
- linuxKernel.packages.linux_zen.nvidia_x11_latest.bin
- linuxKernel.packages.linux_zen.nvidia_x11_latest.firmware
- linuxKernel.packages.linux_zen.nvidia_x11_latest.lib32
- linuxKernel.packages.linux_zen.nvidia_x11_latest_open
- nixpkgs-manual

---

Error logs: `x86_64-linux`

linuxKernel.packages.linux_5_10.nvidia_x11_beta_open
<pre>  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_ats_faults.o
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_ats_sva.o
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_conf_computing.o
/build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.c:3282:42: warning: &#x27;struct folio&#x27; declared inside parameter list will not be visible outside of this definition or declaration
 3282 | static void device_p2p_folio_free(struct folio *folio)
      |                                          ^~~~~
/build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.c: In function &#x27;device_p2p_folio_free&#x27;:
/build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.c:3284:32: error: invalid use of undefined type &#x27;struct folio&#x27;
 3284 |     device_p2p_page_free(&amp;folio-&gt;page);
      |                                ^~
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_test.o
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_test_rng.o
make[4]: *** [/nix/store/mqw7wvdzc2wwlqzsl1jk04ipwpx4d5wf-linux-5.10.251-dev/lib/modules/5.10.251/source/scripts/Makefile.build:286: /build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.o] Error 1
make[4]: *** Waiting for unfinished jobs....
make[3]: *** [/nix/store/mqw7wvdzc2wwlqzsl1jk04ipwpx4d5wf-linux-5.10.251-dev/lib/modules/5.10.251/source/Makefile:1853: /build/source/kernel-open] Error 2
make[2]: *** [Makefile:192: __sub-make] Error 2
make[2]: Leaving directory &#x27;/nix/store/mqw7wvdzc2wwlqzsl1jk04ipwpx4d5wf-linux-5.10.251-dev/lib/modules/5.10.251/source&#x27;
make[1]: *** [Makefile:138: modules] Error 2
make[1]: Leaving directory &#x27;/build/source/kernel-open&#x27;
make: *** [Makefile:59: modules] Error 2</pre>

linuxKernel.packages.linux_5_15.nvidia_x11_beta_open
<pre>  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_conf_computing.o
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_test.o
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_test_rng.o
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_range_tree_test.o
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_range_allocator_test.o
/build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.c:3282:42: warning: &#x27;struct folio&#x27; declared inside parameter list will not be visible outside of this definition or declaration
 3282 | static void device_p2p_folio_free(struct folio *folio)
      |                                          ^~~~~
/build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.c: In function &#x27;device_p2p_folio_free&#x27;:
/build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.c:3284:32: error: invalid use of undefined type &#x27;struct folio&#x27;
 3284 |     device_p2p_page_free(&amp;folio-&gt;page);
      |                                ^~
make[4]: *** [/nix/store/mmcczxqxsnwchq1czdsrk98cc3q34jsx-linux-5.15.201-dev/lib/modules/5.15.201/source/scripts/Makefile.build:289: /build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.o] Error 1
make[4]: *** Waiting for unfinished jobs....
make[3]: *** [/nix/store/mmcczxqxsnwchq1czdsrk98cc3q34jsx-linux-5.15.201-dev/lib/modules/5.15.201/source/Makefile:1924: /build/source/kernel-open] Error 2
make[2]: *** [Makefile:226: __sub-make] Error 2
make[2]: Leaving directory &#x27;/nix/store/mmcczxqxsnwchq1czdsrk98cc3q34jsx-linux-5.15.201-dev/lib/modules/5.15.201/source&#x27;
make[1]: *** [Makefile:138: modules] Error 2
make[1]: Leaving directory &#x27;/build/source/kernel-open&#x27;
make: *** [Makefile:59: modules] Error 2</pre>

linuxKernel.packages.linux_6_19.nvidia_x11_latest_open
<pre>In file included from /nix/store/bk43j7438dg84k5akmsf55d59wvsp23v-linux-6.19.5-dev/lib/modules/6.19.5/source/include/linux/mm.h:33,
                 from ././common/inc/nv-pgprot.h:30,
                 from ././common/inc/nv-linux.h:33,
                 from nvidia-uvm/uvm_linux.h:40,
                 from nvidia-uvm/uvm_common.h:43,
                 from nvidia-uvm/uvm_va_block_types.h:27,
                 from nvidia-uvm/uvm_hmm.h:29,
                 from nvidia-uvm/uvm_hmm.c:24:
/nix/store/bk43j7438dg84k5akmsf55d59wvsp23v-linux-6.19.5-dev/lib/modules/6.19.5/source/include/linux/memremap.h:227:6: note: declared here
  227 | void zone_device_page_init(struct page *page, struct dev_pagemap *pgmap,
      |      ^~~~~~~~~~~~~~~~~~~~~
make[5]: *** [/nix/store/bk43j7438dg84k5akmsf55d59wvsp23v-linux-6.19.5-dev/lib/modules/6.19.5/source/scripts/Makefile.build:289: nvidia-uvm/uvm_hmm.o] Error 1
make[4]: *** [/nix/store/bk43j7438dg84k5akmsf55d59wvsp23v-linux-6.19.5-dev/lib/modules/6.19.5/source/Makefile:2064: .] Error 2
make[3]: *** [/nix/store/bk43j7438dg84k5akmsf55d59wvsp23v-linux-6.19.5-dev/lib/modules/6.19.5/source/Makefile:248: __sub-make] Error 2
make[3]: Leaving directory &#x27;/build/source/kernel-open&#x27;
make[2]: *** [Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/nix/store/bk43j7438dg84k5akmsf55d59wvsp23v-linux-6.19.5-dev/lib/modules/6.19.5/source&#x27;
make[1]: *** [Makefile:138: modules] Error 2
make[1]: Leaving directory &#x27;/build/source/kernel-open&#x27;
make: *** [Makefile:59: modules] Error 2</pre>

linuxKernel.packages.linux_xanmod_latest.nvidia_x11_latest_open
<pre>                 from ././common/inc/nv-linux.h:33,
                 from nvidia-uvm/uvm_linux.h:40,
                 from nvidia-uvm/uvm_common.h:43,
                 from nvidia-uvm/uvm_va_block_types.h:27,
                 from nvidia-uvm/uvm_hmm.h:29,
                 from nvidia-uvm/uvm_hmm.c:24:
/nix/store/bmsrcpmxrvh3n5q0prgk5j5ikvqflygn-linux-xanmod-6.19.5-dev/lib/modules/6.19.5-xanmod1/source/include/linux/memremap.h:227:6: note: declared here
  227 | void zone_device_page_init(struct page *page, struct dev_pagemap *pgmap,
      |      ^~~~~~~~~~~~~~~~~~~~~
make[5]: *** [/nix/store/bmsrcpmxrvh3n5q0prgk5j5ikvqflygn-linux-xanmod-6.19.5-dev/lib/modules/6.19.5-xanmod1/source/scripts/Makefile.build:289: nvidia-uvm/uvm_pmm_gpu.o] Error 1
make[5]: *** Waiting for unfinished jobs....
make[5]: *** [/nix/store/bmsrcpmxrvh3n5q0prgk5j5ikvqflygn-linux-xanmod-6.19.5-dev/lib/modules/6.19.5-xanmod1/source/scripts/Makefile.build:289: nvidia-uvm/uvm_hmm.o] Error 1
make[4]: *** [/nix/store/bmsrcpmxrvh3n5q0prgk5j5ikvqflygn-linux-xanmod-6.19.5-dev/lib/modules/6.19.5-xanmod1/source/Makefile:2069: .] Error 2
make[3]: *** [/nix/store/bmsrcpmxrvh3n5q0prgk5j5ikvqflygn-linux-xanmod-6.19.5-dev/lib/modules/6.19.5-xanmod1/source/Makefile:248: __sub-make] Error 2
make[3]: Leaving directory &#x27;/build/source/kernel-open&#x27;
make[2]: *** [Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/nix/store/bmsrcpmxrvh3n5q0prgk5j5ikvqflygn-linux-xanmod-6.19.5-dev/lib/modules/6.19.5-xanmod1/source&#x27;
make[1]: *** [Makefile:138: modules] Error 2
make[1]: Leaving directory &#x27;/build/source/kernel-open&#x27;
make: *** [Makefile:59: modules] Error 2</pre>
