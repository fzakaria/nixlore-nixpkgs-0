From: "amaanq" <amaanq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-x11: strip debug info from the kernel modules at install
Date: Sun, 21 Jun 2026 21:41:10 +0000
Message-ID: <534025.c4763372300@nixpkgs.nixlore.dev>
In-Reply-To: <534025@nixpkgs.nixlore.dev>
References: <534025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534025#issuecomment-4763372300
X-GitHub-Login: amaanq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 534025`
Commit: `0a7f341dc15318e2bef66178bc0005477ffb4924`

---
### `x86_64-linux`

  :x: 5 packages failed to build:

- linuxKernel.packages.linux_5_10.nvidia_x11_beta_open
- linuxKernel.packages.linux_5_10.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_5_15.nvidia_x11_beta_open
- linuxKernel.packages.linux_5_15.nvidia_x11_vulkan_beta_open
- linuxPackages_latest.nvidia_x11_beta_open (linuxKernel.packages.linux_7_1.nvidia_x11_beta_open)

  :white_check_mark: 39 packages built:

- linuxKernel.packages.linux_5_10.nvidia_x11_latest_open
- linuxKernel.packages.linux_5_10.nvidia_x11_stable_open (linuxKernel.packages.linux_5_10.nvidia_x11_production_open)
- linuxKernel.packages.linux_5_15.nvidia_x11_latest_open
- linuxKernel.packages.linux_5_15.nvidia_x11_stable_open (linuxKernel.packages.linux_5_15.nvidia_x11_production_open)
- linuxKernel.packages.linux_6_1.nvidia_x11_beta_open
- linuxKernel.packages.linux_6_1.nvidia_x11_latest_open
- linuxKernel.packages.linux_6_1.nvidia_x11_stable_open (linuxKernel.packages.linux_6_1.nvidia_x11_production_open)
- linuxKernel.packages.linux_6_1.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_6_12.nvidia_x11_beta_open
- linuxKernel.packages.linux_6_12.nvidia_x11_latest_open
- linuxKernel.packages.linux_6_12.nvidia_x11_stable_open (linuxKernel.packages.linux_6_12.nvidia_x11_production_open)
- linuxKernel.packages.linux_6_12.nvidia_x11_vulkan_beta_open
- linuxPackages.nvidia_x11_beta_open (linuxKernel.packages.linux_6_18.nvidia_x11_beta_open)
- linuxPackages.nvidia_x11_latest_open (linuxKernel.packages.linux_6_18.nvidia_x11_latest_open)
- linuxPackages.nvidia_x11_stable_open (linuxPackages.nvidia_x11_production_open)
- linuxPackages.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_6_18.nvidia_x11_vulkan_beta_open)
- linuxKernel.packages.linux_6_6.nvidia_x11_beta_open
- linuxKernel.packages.linux_6_6.nvidia_x11_latest_open
- linuxKernel.packages.linux_6_6.nvidia_x11_stable_open (linuxKernel.packages.linux_6_6.nvidia_x11_production_open)
- linuxKernel.packages.linux_6_6.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_7_0.nvidia_x11_beta_open
- linuxKernel.packages.linux_7_0.nvidia_x11_latest_open
- linuxKernel.packages.linux_7_0.nvidia_x11_stable_open (linuxKernel.packages.linux_7_0.nvidia_x11_production_open)
- linuxKernel.packages.linux_7_0.nvidia_x11_vulkan_beta_open
- linuxPackages_latest.nvidia_x11_latest_open (linuxKernel.packages.linux_7_1.nvidia_x11_latest_open)
- linuxPackages_latest.nvidia_x11_stable_open (linuxPackages_latest.nvidia_x11_production_open)
- linuxPackages_latest.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_7_1.nvidia_x11_vulkan_beta_open)
- linuxPackages_xanmod.nvidia_x11_beta_open (linuxKernel.packages.linux_xanmod.nvidia_x11_beta_open)
- linuxPackages_xanmod.nvidia_x11_latest_open (linuxKernel.packages.linux_xanmod.nvidia_x11_latest_open)
- linuxPackages_xanmod.nvidia_x11_stable_open (linuxPackages_xanmod.nvidia_x11_production_open)
- linuxPackages_xanmod.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_xanmod.nvidia_x11_vulkan_beta_open)
- linuxPackages_xanmod_latest.nvidia_x11_beta_open (linuxKernel.packages.linux_xanmod_latest.nvidia_x11_beta_open, linuxPackages_xanmod_stable.nvidia_x11_beta_open)
- linuxPackages_xanmod_latest.nvidia_x11_latest_open (linuxKernel.packages.linux_xanmod_latest.nvidia_x11_latest_open, linuxPackages_xanmod_stable.nvidia_x11_latest_open)
- linuxPackages_xanmod_latest.nvidia_x11_stable_open (linuxPackages_xanmod_latest.nvidia_x11_production_open, linuxPackages_xanmod_stable.nvidia_x11_production_open, linuxPackages_xanmod_stable.nvidia_x11_stable_open)
- linuxPackages_xanmod_latest.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_xanmod_latest.nvidia_x11_vulkan_beta_open, linuxPackages_xanmod_stable.nvidia_x11_vulkan_beta_open)
- linuxPackages_zen.nvidia_x11_beta_open (linuxKernel.packages.linux_zen.nvidia_x11_beta_open)
- linuxPackages_zen.nvidia_x11_latest_open (linuxKernel.packages.linux_zen.nvidia_x11_latest_open)
- linuxPackages_zen.nvidia_x11_stable_open (linuxPackages_zen.nvidia_x11_production_open)
- linuxPackages_zen.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_zen.nvidia_x11_vulkan_beta_open)

---

Error logs: `x86_64-linux`

linuxKernel.packages.linux_5_10.nvidia_x11_beta_open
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
make[4]: *** [/nix/store/l9fvqsav68h9f6dawc1icvdax39p8xkp-linux-5.10.259-dev/lib/modules/5.10.259/source/scripts/Makefile.build:286: /build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.o] Error 1
make[4]: *** Waiting for unfinished jobs....
make[3]: *** [/nix/store/l9fvqsav68h9f6dawc1icvdax39p8xkp-linux-5.10.259-dev/lib/modules/5.10.259/source/Makefile:1853: /build/source/kernel-open] Error 2
make[2]: *** [Makefile:192: __sub-make] Error 2
make[2]: Leaving directory &#x27;/nix/store/l9fvqsav68h9f6dawc1icvdax39p8xkp-linux-5.10.259-dev/lib/modules/5.10.259/source&#x27;
make[1]: *** [Makefile:138: modules] Error 2
make[1]: Leaving directory &#x27;/build/source/kernel-open&#x27;
make: *** [Makefile:59: modules] Error 2</pre>

linuxKernel.packages.linux_5_10.nvidia_x11_vulkan_beta_open
<pre>  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_rm_mem_test.o
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_page_tree_test.o
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_tracker_test.o
/build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.c:3282:42: warning: &#x27;struct folio&#x27; declared inside parameter list will not be visible outside of this definition or declaration
 3282 | static void device_p2p_folio_free(struct folio *folio)
      |                                          ^~~~~
/build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.c: In function &#x27;device_p2p_folio_free&#x27;:
/build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.c:3284:32: error: invalid use of undefined type &#x27;struct folio&#x27;
 3284 |     device_p2p_page_free(&amp;folio-&gt;page);
      |                                ^~
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_push_test.o
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_channel_test.o
make[4]: *** [/nix/store/l9fvqsav68h9f6dawc1icvdax39p8xkp-linux-5.10.259-dev/lib/modules/5.10.259/source/scripts/Makefile.build:286: /build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.o] Error 1
make[4]: *** Waiting for unfinished jobs....
make[3]: *** [/nix/store/l9fvqsav68h9f6dawc1icvdax39p8xkp-linux-5.10.259-dev/lib/modules/5.10.259/source/Makefile:1853: /build/source/kernel-open] Error 2
make[2]: *** [Makefile:192: __sub-make] Error 2
make[2]: Leaving directory &#x27;/nix/store/l9fvqsav68h9f6dawc1icvdax39p8xkp-linux-5.10.259-dev/lib/modules/5.10.259/source&#x27;
make[1]: *** [Makefile:115: modules] Error 2
make[1]: Leaving directory &#x27;/build/source/kernel-open&#x27;
make: *** [Makefile:59: modules] Error 2</pre>

linuxKernel.packages.linux_5_15.nvidia_x11_beta_open
<pre>  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_tracker_test.o
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_push_test.o
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_channel_test.o
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_ce_test.o
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_host_test.o
/build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.c:3282:42: warning: &#x27;struct folio&#x27; declared inside parameter list will not be visible outside of this definition or declaration
 3282 | static void device_p2p_folio_free(struct folio *folio)
      |                                          ^~~~~
/build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.c: In function &#x27;device_p2p_folio_free&#x27;:
/build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.c:3284:32: error: invalid use of undefined type &#x27;struct folio&#x27;
 3284 |     device_p2p_page_free(&amp;folio-&gt;page);
      |                                ^~
make[4]: *** [/nix/store/ycipbgvzs6svnmb0ix5842w3609izir8-linux-5.15.210-dev/lib/modules/5.15.210/source/scripts/Makefile.build:290: /build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.o] Error 1
make[4]: *** Waiting for unfinished jobs....
make[3]: *** [/nix/store/ycipbgvzs6svnmb0ix5842w3609izir8-linux-5.15.210-dev/lib/modules/5.15.210/source/Makefile:1924: /build/source/kernel-open] Error 2
make[2]: *** [Makefile:226: __sub-make] Error 2
make[2]: Leaving directory &#x27;/nix/store/ycipbgvzs6svnmb0ix5842w3609izir8-linux-5.15.210-dev/lib/modules/5.15.210/source&#x27;
make[1]: *** [Makefile:138: modules] Error 2
make[1]: Leaving directory &#x27;/build/source/kernel-open&#x27;
make: *** [Makefile:59: modules] Error 2</pre>

linuxKernel.packages.linux_5_15.nvidia_x11_vulkan_beta_open
<pre>  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_ats_sva.o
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
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_range_tree_test.o
make[4]: *** [/nix/store/ycipbgvzs6svnmb0ix5842w3609izir8-linux-5.15.210-dev/lib/modules/5.15.210/source/scripts/Makefile.build:289: /build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.o] Error 1
make[4]: *** Waiting for unfinished jobs....
make[3]: *** [/nix/store/ycipbgvzs6svnmb0ix5842w3609izir8-linux-5.15.210-dev/lib/modules/5.15.210/source/Makefile:1924: /build/source/kernel-open] Error 2
make[2]: *** [Makefile:226: __sub-make] Error 2
make[2]: Leaving directory &#x27;/nix/store/ycipbgvzs6svnmb0ix5842w3609izir8-linux-5.15.210-dev/lib/modules/5.15.210/source&#x27;
make[1]: *** [Makefile:115: modules] Error 2
make[1]: Leaving directory &#x27;/build/source/kernel-open&#x27;
make: *** [Makefile:59: modules] Error 2</pre>

linuxPackages_latest.nvidia_x11_beta_open
<pre>In file included from nvidia/nv-dsi-parse-panel-props.c:27:
././common/inc/nv-linux.h:1730:10: fatal error: linux/of_gpio.h: No such file or directory
 1730 | #include &lt;linux/of_gpio.h&gt;
      |          ^~~~~~~~~~~~~~~~~
compilation terminated.
make[5]: *** [/nix/store/c9qala32z9w2wy1k8svcskh1ph0n4hx0-linux-7.1.1-dev/lib/modules/7.1.1/source/scripts/Makefile.build:289: nvidia/nv-dsi-parse-panel-props.o] Error 1
In file included from nvidia/nv-imp.c:27:
././common/inc/nv-linux.h:1730:10: fatal error: linux/of_gpio.h: No such file or directory
 1730 | #include &lt;linux/of_gpio.h&gt;
      |          ^~~~~~~~~~~~~~~~~
compilation terminated.
make[5]: *** [/nix/store/c9qala32z9w2wy1k8svcskh1ph0n4hx0-linux-7.1.1-dev/lib/modules/7.1.1/source/scripts/Makefile.build:289: nvidia/nv-imp.o] Error 1
make[4]: *** [/nix/store/c9qala32z9w2wy1k8svcskh1ph0n4hx0-linux-7.1.1-dev/lib/modules/7.1.1/source/Makefile:2144: .] Error 2
make[3]: *** [/nix/store/c9qala32z9w2wy1k8svcskh1ph0n4hx0-linux-7.1.1-dev/lib/modules/7.1.1/source/Makefile:248: __sub-make] Error 2
make[3]: Leaving directory &#x27;/build/source/kernel-open&#x27;
make[2]: *** [Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/nix/store/c9qala32z9w2wy1k8svcskh1ph0n4hx0-linux-7.1.1-dev/lib/modules/7.1.1/source&#x27;
make[1]: *** [Makefile:138: modules] Error 2
make[1]: Leaving directory &#x27;/build/source/kernel-open&#x27;
make: *** [Makefile:59: modules] Error 2</pre>
