From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages_latest.nvidia_x11_open: fix build
Date: Mon, 02 Mar 2026 10:05:10 +0000
Message-ID: <495704.c3983375452@nixpkgs.nixlore.dev>
In-Reply-To: <495704@nixpkgs.nixlore.dev>
References: <495704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495704#issuecomment-3983375452
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 495704`
Commit: [`ae9730dacab60fbdba50940167a1515d9410dea8`](https://github.com/NixOS/nixpkgs/commit/ae9730dacab60fbdba50940167a1515d9410dea8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ae9730dacab60fbdba50940167a1515d9410dea8..pull/495704/head))
Merge: [`8e3777aa92a1435e0311a78a6e6f68e6849c4b8c`](https://github.com/NixOS/nixpkgs/commit/8e3777aa92a1435e0311a78a6e6f68e6849c4b8c)

Logs: https://github.com/ccicnce113424/nixpkgs-review-gha/actions/runs/22567516211

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- linuxKernel.packages.linux_5_10.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_5_15.nvidia_x11_vulkan_beta_open

  :white_check_mark: 22 packages built:

- linuxKernel.packages.linux_5_10.nvidia_x11_beta_open (linuxKernel.packages.linux_5_10.nvidia_x11_latest_open)
- linuxKernel.packages.linux_5_15.nvidia_x11_beta_open (linuxKernel.packages.linux_5_15.nvidia_x11_latest_open)
- linuxKernel.packages.linux_6_1.nvidia_x11_beta_open (linuxKernel.packages.linux_6_1.nvidia_x11_latest_open)
- linuxKernel.packages.linux_6_1.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_6_12.nvidia_x11_beta_open (linuxKernel.packages.linux_6_12.nvidia_x11_latest_open)
- linuxKernel.packages.linux_6_12.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_hardened.nvidia_x11_beta_open (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_beta_open, linuxKernel.packages.linux_hardened.nvidia_x11_latest_open)
- linuxKernel.packages.linux_hardened.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_vulkan_beta_open)
- linuxPackages.nvidia_x11_beta_open (linuxKernel.packages.linux_6_18.nvidia_x11_beta_open, linuxPackages.nvidia_x11_latest_open)
- linuxPackages.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_6_18.nvidia_x11_vulkan_beta_open)
- linuxPackages_latest.nvidia_x11_beta_open (linuxKernel.packages.linux_6_19.nvidia_x11_beta_open, linuxPackages_latest.nvidia_x11_latest_open)
- linuxPackages_latest.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_6_19.nvidia_x11_vulkan_beta_open)
- linuxKernel.packages.linux_6_6.nvidia_x11_beta_open (linuxKernel.packages.linux_6_6.nvidia_x11_latest_open)
- linuxKernel.packages.linux_6_6.nvidia_x11_vulkan_beta_open
- linuxPackages_lqx.nvidia_x11_beta_open (linuxKernel.packages.linux_lqx.nvidia_x11_beta_open, linuxPackages_lqx.nvidia_x11_latest_open)
- linuxPackages_lqx.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_lqx.nvidia_x11_vulkan_beta_open)
- linuxPackages_xanmod.nvidia_x11_beta_open (linuxKernel.packages.linux_xanmod.nvidia_x11_beta_open, linuxPackages_xanmod.nvidia_x11_latest_open)
- linuxPackages_xanmod.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_xanmod.nvidia_x11_vulkan_beta_open)
- linuxPackages_xanmod_latest.nvidia_x11_beta_open (linuxKernel.packages.linux_xanmod_latest.nvidia_x11_beta_open, linuxPackages_xanmod_latest.nvidia_x11_latest_open, linuxPackages_xanmod_stable.nvidia_x11_beta_open, linuxPackages_xanmod_stable.nvidia_x11_latest_open)
- linuxPackages_xanmod_latest.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_xanmod_latest.nvidia_x11_vulkan_beta_open, linuxPackages_xanmod_stable.nvidia_x11_vulkan_beta_open)
- linuxPackages_zen.nvidia_x11_beta_open (linuxKernel.packages.linux_zen.nvidia_x11_beta_open, linuxPackages_zen.nvidia_x11_latest_open)
- linuxPackages_zen.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_zen.nvidia_x11_vulkan_beta_open)

---

Error logs: `x86_64-linux`

linuxKernel.packages.linux_5_10.nvidia_x11_vulkan_beta_open
<pre>  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_kvmalloc.o
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_pmm_sysmem.o
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.o
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_migrate.o
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_populate_pageable.o
/build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.c:3285:42: warning: &#x27;struct folio&#x27; declared inside parameter list will not be visible outside of this definition or declaration
 3285 | static void device_p2p_folio_free(struct folio *folio)
      |                                          ^~~~~
/build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.c: In function &#x27;device_p2p_folio_free&#x27;:
/build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.c:3287:32: error: invalid use of undefined type &#x27;struct folio&#x27;
 3287 |     device_p2p_page_free(&amp;folio-&gt;page);
      |                                ^~
make[4]: *** [/nix/store/mqw7wvdzc2wwlqzsl1jk04ipwpx4d5wf-linux-5.10.251-dev/lib/modules/5.10.251/source/scripts/Makefile.build:286: /build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.o] Error 1
make[4]: *** Waiting for unfinished jobs....
make[3]: *** [/nix/store/mqw7wvdzc2wwlqzsl1jk04ipwpx4d5wf-linux-5.10.251-dev/lib/modules/5.10.251/source/Makefile:1853: /build/source/kernel-open] Error 2
make[2]: *** [Makefile:192: __sub-make] Error 2
make[2]: Leaving directory &#x27;/nix/store/mqw7wvdzc2wwlqzsl1jk04ipwpx4d5wf-linux-5.10.251-dev/lib/modules/5.10.251/source&#x27;
make[1]: *** [Makefile:138: modules] Error 2
make[1]: Leaving directory &#x27;/build/source/kernel-open&#x27;
make: *** [Makefile:59: modules] Error 2</pre>

linuxKernel.packages.linux_5_15.nvidia_x11_vulkan_beta_open
<pre>  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_kvmalloc.o
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_pmm_sysmem.o
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.o
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_migrate.o
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_populate_pageable.o
/build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.c:3285:42: warning: &#x27;struct folio&#x27; declared inside parameter list will not be visible outside of this definition or declaration
 3285 | static void device_p2p_folio_free(struct folio *folio)
      |                                          ^~~~~
/build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.c: In function &#x27;device_p2p_folio_free&#x27;:
/build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.c:3287:32: error: invalid use of undefined type &#x27;struct folio&#x27;
 3287 |     device_p2p_page_free(&amp;folio-&gt;page);
      |                                ^~
make[4]: *** [/nix/store/mmcczxqxsnwchq1czdsrk98cc3q34jsx-linux-5.15.201-dev/lib/modules/5.15.201/source/scripts/Makefile.build:289: /build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.o] Error 1
make[4]: *** Waiting for unfinished jobs....
make[3]: *** [/nix/store/mmcczxqxsnwchq1czdsrk98cc3q34jsx-linux-5.15.201-dev/lib/modules/5.15.201/source/Makefile:1924: /build/source/kernel-open] Error 2
make[2]: *** [Makefile:226: __sub-make] Error 2
make[2]: Leaving directory &#x27;/nix/store/mmcczxqxsnwchq1czdsrk98cc3q34jsx-linux-5.15.201-dev/lib/modules/5.15.201/source&#x27;
make[1]: *** [Makefile:138: modules] Error 2
make[1]: Leaving directory &#x27;/build/source/kernel-open&#x27;
make: *** [Makefile:59: modules] Error 2</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- linuxKernel.packages.linux_5_10.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_5_15.nvidia_x11_vulkan_beta_open

  :white_check_mark: 14 packages built:

- linuxKernel.packages.linux_5_10.nvidia_x11_beta_open (linuxKernel.packages.linux_5_10.nvidia_x11_latest_open)
- linuxKernel.packages.linux_5_15.nvidia_x11_beta_open (linuxKernel.packages.linux_5_15.nvidia_x11_latest_open)
- linuxKernel.packages.linux_6_1.nvidia_x11_beta_open (linuxKernel.packages.linux_6_1.nvidia_x11_latest_open)
- linuxKernel.packages.linux_6_1.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_6_12.nvidia_x11_beta_open (linuxKernel.packages.linux_6_12.nvidia_x11_latest_open)
- linuxKernel.packages.linux_6_12.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_hardened.nvidia_x11_beta_open (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_beta_open, linuxKernel.packages.linux_hardened.nvidia_x11_latest_open)
- linuxKernel.packages.linux_hardened.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_vulkan_beta_open)
- linuxPackages.nvidia_x11_beta_open (linuxKernel.packages.linux_6_18.nvidia_x11_beta_open, linuxPackages.nvidia_x11_latest_open)
- linuxPackages.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_6_18.nvidia_x11_vulkan_beta_open)
- linuxPackages_latest.nvidia_x11_beta_open (linuxKernel.packages.linux_6_19.nvidia_x11_beta_open, linuxPackages_latest.nvidia_x11_latest_open)
- linuxPackages_latest.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_6_19.nvidia_x11_vulkan_beta_open)
- linuxKernel.packages.linux_6_6.nvidia_x11_beta_open (linuxKernel.packages.linux_6_6.nvidia_x11_latest_open)
- linuxKernel.packages.linux_6_6.nvidia_x11_vulkan_beta_open

---

Error logs: `aarch64-linux`

linuxKernel.packages.linux_5_10.nvidia_x11_vulkan_beta_open
<pre>  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_kvmalloc.o
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_pmm_sysmem.o
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.o
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_migrate.o
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_populate_pageable.o
/build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.c:3285:42: warning: &#x27;struct folio&#x27; declared inside parameter list will not be visible outside of this definition or declaration
 3285 | static void device_p2p_folio_free(struct folio *folio)
      |                                          ^~~~~
/build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.c: In function &#x27;device_p2p_folio_free&#x27;:
/build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.c:3287:32: error: invalid use of undefined type &#x27;struct folio&#x27;
 3287 |     device_p2p_page_free(&amp;folio-&gt;page);
      |                                ^~
make[4]: *** [/nix/store/1y9vxjc7xwcr3wwrf3xmcwj9g8px5lf1-linux-5.10.251-dev/lib/modules/5.10.251/source/scripts/Makefile.build:287: /build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.o] Error 1
make[4]: *** Waiting for unfinished jobs....
make[3]: *** [/nix/store/1y9vxjc7xwcr3wwrf3xmcwj9g8px5lf1-linux-5.10.251-dev/lib/modules/5.10.251/source/Makefile:1853: /build/source/kernel-open] Error 2
make[2]: *** [Makefile:192: __sub-make] Error 2
make[2]: Leaving directory &#x27;/nix/store/1y9vxjc7xwcr3wwrf3xmcwj9g8px5lf1-linux-5.10.251-dev/lib/modules/5.10.251/source&#x27;
make[1]: *** [Makefile:138: modules] Error 2
make[1]: Leaving directory &#x27;/build/source/kernel-open&#x27;
make: *** [Makefile:59: modules] Error 2</pre>

linuxKernel.packages.linux_5_15.nvidia_x11_vulkan_beta_open
<pre>  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_kvmalloc.o
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_pmm_sysmem.o
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.o
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_migrate.o
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_populate_pageable.o
/build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.c:3285:42: warning: &#x27;struct folio&#x27; declared inside parameter list will not be visible outside of this definition or declaration
 3285 | static void device_p2p_folio_free(struct folio *folio)
      |                                          ^~~~~
/build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.c: In function &#x27;device_p2p_folio_free&#x27;:
/build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.c:3287:32: error: invalid use of undefined type &#x27;struct folio&#x27;
 3287 |     device_p2p_page_free(&amp;folio-&gt;page);
      |                                ^~
make[4]: *** [/nix/store/25rkmv95zybvkg09rxlx1k263fdcksv0-linux-5.15.201-dev/lib/modules/5.15.201/source/scripts/Makefile.build:289: /build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.o] Error 1
make[4]: *** Waiting for unfinished jobs....
make[3]: *** [/nix/store/25rkmv95zybvkg09rxlx1k263fdcksv0-linux-5.15.201-dev/lib/modules/5.15.201/source/Makefile:1924: /build/source/kernel-open] Error 2
make[2]: *** [Makefile:226: __sub-make] Error 2
make[2]: Leaving directory &#x27;/nix/store/25rkmv95zybvkg09rxlx1k263fdcksv0-linux-5.15.201-dev/lib/modules/5.15.201/source&#x27;
make[1]: *** [Makefile:138: modules] Error 2
make[1]: Leaving directory &#x27;/build/source/kernel-open&#x27;
make: *** [Makefile:59: modules] Error 2</pre>
