From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.nvidiaPackages.new_feature: 590.48.01 -> 610.43.02
Date: Wed, 27 May 2026 12:05:47 +0000
Message-ID: <524509.c4554326556@nixpkgs.nixlore.dev>
In-Reply-To: <524509@nixpkgs.nixlore.dev>
References: <524509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524509#issuecomment-4554326556
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 524509 --extra-nixpkgs-config '{ nvidia.acceptLicense = true; }' --checkout commit`
Commit: `feb48e9d957aff5e8356633a7db517c0fe57ffcd`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- linuxKernel.packages.linux_5_10.nvidia_x11_production_open
- linuxKernel.packages.linux_5_15.nvidia_x11_production_open

  :white_check_mark: 23 packages built:

- linuxKernel.packages.linux_6_1.nvidia_x11_latest (linuxKernel.packages.linux_5_10.nvidia_x11_latest, linuxKernel.packages.linux_6_12.nvidia_x11_latest, linuxKernel.packages.linux_6_18.nvidia_x11_latest, linuxKernel.packages.linux_6_6.nvidia_x11_latest, linuxKernel.packages.linux_7_0.nvidia_x11_latest, linuxKernel.packages.linux_xanmod.nvidia_x11_latest, linuxKernel.packages.linux_xanmod_latest.nvidia_x11_latest, linuxKernel.packages.linux_xanmod_stable.nvidia_x11_latest, linuxKernel.packages.linux_zen.nvidia_x11_latest)
- linuxKernel.packages.linux_6_1.nvidia_x11_latest.bin (linuxKernel.packages.linux_5_10.nvidia_x11_latest.bin, linuxKernel.packages.linux_6_12.nvidia_x11_latest.bin, linuxKernel.packages.linux_6_18.nvidia_x11_latest.bin, linuxKernel.packages.linux_6_6.nvidia_x11_latest.bin, linuxKernel.packages.linux_7_0.nvidia_x11_latest.bin, linuxKernel.packages.linux_xanmod.nvidia_x11_latest.bin, linuxKernel.packages.linux_xanmod_latest.nvidia_x11_latest.bin, linuxKernel.packages.linux_xanmod_stable.nvidia_x11_latest.bin, linuxKernel.packages.linux_zen.nvidia_x11_latest.bin)
- linuxKernel.packages.linux_6_1.nvidia_x11_latest.firmware (linuxKernel.packages.linux_5_10.nvidia_x11_latest.firmware, linuxKernel.packages.linux_6_12.nvidia_x11_latest.firmware, linuxKernel.packages.linux_6_18.nvidia_x11_latest.firmware, linuxKernel.packages.linux_6_6.nvidia_x11_latest.firmware, linuxKernel.packages.linux_7_0.nvidia_x11_latest.firmware, linuxKernel.packages.linux_xanmod.nvidia_x11_latest.firmware, linuxKernel.packages.linux_xanmod_latest.nvidia_x11_latest.firmware, linuxKernel.packages.linux_xanmod_stable.nvidia_x11_latest.firmware, linuxKernel.packages.linux_zen.nvidia_x11_latest.firmware)
- linuxKernel.packages.linux_6_1.nvidia_x11_latest.lib32 (linuxKernel.packages.linux_5_10.nvidia_x11_latest.lib32, linuxKernel.packages.linux_6_12.nvidia_x11_latest.lib32, linuxKernel.packages.linux_6_18.nvidia_x11_latest.lib32, linuxKernel.packages.linux_6_6.nvidia_x11_latest.lib32, linuxKernel.packages.linux_7_0.nvidia_x11_latest.lib32, linuxKernel.packages.linux_xanmod.nvidia_x11_latest.lib32, linuxKernel.packages.linux_xanmod_latest.nvidia_x11_latest.lib32, linuxKernel.packages.linux_xanmod_stable.nvidia_x11_latest.lib32, linuxKernel.packages.linux_zen.nvidia_x11_latest.lib32)
- linuxKernel.packages.linux_6_1.nvidia_x11_latest.modsrc (linuxKernel.packages.linux_5_10.nvidia_x11_latest.modsrc, linuxKernel.packages.linux_6_12.nvidia_x11_latest.modsrc, linuxKernel.packages.linux_6_18.nvidia_x11_latest.modsrc, linuxKernel.packages.linux_6_6.nvidia_x11_latest.modsrc, linuxKernel.packages.linux_7_0.nvidia_x11_latest.modsrc, linuxKernel.packages.linux_xanmod.nvidia_x11_latest.modsrc, linuxKernel.packages.linux_xanmod_latest.nvidia_x11_latest.modsrc, linuxKernel.packages.linux_xanmod_stable.nvidia_x11_latest.modsrc, linuxKernel.packages.linux_zen.nvidia_x11_latest.modsrc)
- linuxKernel.packages.linux_5_10.nvidia_x11_latest_open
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

linuxKernel.packages.linux_5_10.nvidia_x11_production_open
<pre>  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_ats.o
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_ats_faults.o
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_ats_sva.o
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_conf_computing.o
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_test.o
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
<pre>  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_test.o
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
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_gpu_semaphore_test.o
make[4]: *** [/nix/store/gpvxhi1jgaj5812d1dfs0lmqx7i12inn-linux-5.15.208-dev/lib/modules/5.15.208/source/scripts/Makefile.build:289: /build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.o] Error 1
make[4]: *** Waiting for unfinished jobs....
make[3]: *** [/nix/store/gpvxhi1jgaj5812d1dfs0lmqx7i12inn-linux-5.15.208-dev/lib/modules/5.15.208/source/Makefile:1924: /build/source/kernel-open] Error 2
make[2]: *** [Makefile:226: __sub-make] Error 2
make[2]: Leaving directory &#x27;/nix/store/gpvxhi1jgaj5812d1dfs0lmqx7i12inn-linux-5.15.208-dev/lib/modules/5.15.208/source&#x27;
make[1]: *** [Makefile:115: modules] Error 2
make[1]: Leaving directory &#x27;/build/source/kernel-open&#x27;
make: *** [Makefile:59: modules] Error 2</pre>
