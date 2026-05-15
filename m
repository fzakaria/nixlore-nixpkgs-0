From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.vulkan_beta: 595.44.06 -> 595.44.08
Date: Fri, 15 May 2026 09:47:32 +0000
Message-ID: <518185.c4458744603@nixpkgs.nixlore.dev>
In-Reply-To: <518185@nixpkgs.nixlore.dev>
References: <518185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518185#issuecomment-4458744603
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 518185 --extra-nixpkgs-config '{ nvidia.acceptLicense = true; }' --checkout commit`
Commit: `bbb45b3ad50454e99663f008c99f7d21f5c40956`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- linuxKernel.packages.linux_5_10.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_5_15.nvidia_x11_vulkan_beta_open

  :white_check_mark: 13 packages built:

- linuxKernel.packages.linux_6_1.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_5_10.nvidia_x11_vulkan_beta, linuxKernel.packages.linux_6_12.nvidia_x11_vulkan_beta, linuxKernel.packages.linux_6_18.nvidia_x11_vulkan_beta, linuxKernel.packages.linux_6_6.nvidia_x11_vulkan_beta, linuxKernel.packages.linux_7_0.nvidia_x11_vulkan_beta, linuxKernel.packages.linux_xanmod.nvidia_x11_vulkan_beta, linuxKernel.packages.linux_xanmod_latest.nvidia_x11_vulkan_beta, linuxKernel.packages.linux_xanmod_stable.nvidia_x11_vulkan_beta, linuxKernel.packages.linux_zen.nvidia_x11_vulkan_beta)
- linuxKernel.packages.linux_6_1.nvidia_x11_vulkan_beta.bin (linuxKernel.packages.linux_5_10.nvidia_x11_vulkan_beta.bin, linuxKernel.packages.linux_6_12.nvidia_x11_vulkan_beta.bin, linuxKernel.packages.linux_6_18.nvidia_x11_vulkan_beta.bin, linuxKernel.packages.linux_6_6.nvidia_x11_vulkan_beta.bin, linuxKernel.packages.linux_7_0.nvidia_x11_vulkan_beta.bin, linuxKernel.packages.linux_xanmod.nvidia_x11_vulkan_beta.bin, linuxKernel.packages.linux_xanmod_latest.nvidia_x11_vulkan_beta.bin, linuxKernel.packages.linux_xanmod_stable.nvidia_x11_vulkan_beta.bin, linuxKernel.packages.linux_zen.nvidia_x11_vulkan_beta.bin)
- linuxKernel.packages.linux_6_1.nvidia_x11_vulkan_beta.firmware (linuxKernel.packages.linux_5_10.nvidia_x11_vulkan_beta.firmware, linuxKernel.packages.linux_6_12.nvidia_x11_vulkan_beta.firmware, linuxKernel.packages.linux_6_18.nvidia_x11_vulkan_beta.firmware, linuxKernel.packages.linux_6_6.nvidia_x11_vulkan_beta.firmware, linuxKernel.packages.linux_7_0.nvidia_x11_vulkan_beta.firmware, linuxKernel.packages.linux_xanmod.nvidia_x11_vulkan_beta.firmware, linuxKernel.packages.linux_xanmod_latest.nvidia_x11_vulkan_beta.firmware, linuxKernel.packages.linux_xanmod_stable.nvidia_x11_vulkan_beta.firmware, linuxKernel.packages.linux_zen.nvidia_x11_vulkan_beta.firmware)
- linuxKernel.packages.linux_6_1.nvidia_x11_vulkan_beta.lib32 (linuxKernel.packages.linux_5_10.nvidia_x11_vulkan_beta.lib32, linuxKernel.packages.linux_6_12.nvidia_x11_vulkan_beta.lib32, linuxKernel.packages.linux_6_18.nvidia_x11_vulkan_beta.lib32, linuxKernel.packages.linux_6_6.nvidia_x11_vulkan_beta.lib32, linuxKernel.packages.linux_7_0.nvidia_x11_vulkan_beta.lib32, linuxKernel.packages.linux_xanmod.nvidia_x11_vulkan_beta.lib32, linuxKernel.packages.linux_xanmod_latest.nvidia_x11_vulkan_beta.lib32, linuxKernel.packages.linux_xanmod_stable.nvidia_x11_vulkan_beta.lib32, linuxKernel.packages.linux_zen.nvidia_x11_vulkan_beta.lib32)
- linuxKernel.packages.linux_6_1.nvidia_x11_vulkan_beta.modsrc (linuxKernel.packages.linux_5_10.nvidia_x11_vulkan_beta.modsrc, linuxKernel.packages.linux_6_12.nvidia_x11_vulkan_beta.modsrc, linuxKernel.packages.linux_6_18.nvidia_x11_vulkan_beta.modsrc, linuxKernel.packages.linux_6_6.nvidia_x11_vulkan_beta.modsrc, linuxKernel.packages.linux_7_0.nvidia_x11_vulkan_beta.modsrc, linuxKernel.packages.linux_xanmod.nvidia_x11_vulkan_beta.modsrc, linuxKernel.packages.linux_xanmod_latest.nvidia_x11_vulkan_beta.modsrc, linuxKernel.packages.linux_xanmod_stable.nvidia_x11_vulkan_beta.modsrc, linuxKernel.packages.linux_zen.nvidia_x11_vulkan_beta.modsrc)
- linuxKernel.packages.linux_6_1.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_6_12.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_6_18.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_6_6.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_7_0.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_xanmod.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_vulkan_beta_open)
- linuxKernel.packages.linux_zen.nvidia_x11_vulkan_beta_open

---

Error logs: `x86_64-linux`

linuxKernel.packages.linux_5_10.nvidia_x11_vulkan_beta_open
<pre>  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_populate_pageable.o
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_migrate_pageable.o
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_map_external.o
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_user_channel.o
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_hmm.o
/build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.c:3282:42: warning: &#x27;struct folio&#x27; declared inside parameter list will not be visible outside of this definition or declaration
 3282 | static void device_p2p_folio_free(struct folio *folio)
      |                                          ^~~~~
/build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.c: In function &#x27;device_p2p_folio_free&#x27;:
/build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.c:3284:32: error: invalid use of undefined type &#x27;struct folio&#x27;
 3284 |     device_p2p_page_free(&amp;folio-&gt;page);
      |                                ^~
make[4]: *** [/nix/store/0vg5kn9dv11app996vds64n1ixhmwmlp-linux-5.10.254-dev/lib/modules/5.10.254/source/scripts/Makefile.build:286: /build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.o] Error 1
make[4]: *** Waiting for unfinished jobs....
make[3]: *** [/nix/store/0vg5kn9dv11app996vds64n1ixhmwmlp-linux-5.10.254-dev/lib/modules/5.10.254/source/Makefile:1853: /build/source/kernel-open] Error 2
make[2]: *** [Makefile:192: __sub-make] Error 2
make[2]: Leaving directory &#x27;/nix/store/0vg5kn9dv11app996vds64n1ixhmwmlp-linux-5.10.254-dev/lib/modules/5.10.254/source&#x27;
make[1]: *** [Makefile:115: modules] Error 2
make[1]: Leaving directory &#x27;/build/source/kernel-open&#x27;
make: *** [Makefile:59: modules] Error 2</pre>

linuxKernel.packages.linux_5_15.nvidia_x11_vulkan_beta_open
<pre>  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_range_allocator_test.o
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_gpu_semaphore_test.o
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_mem_test.o
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_rm_mem_test.o
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_page_tree_test.o
/build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.c:3282:42: warning: &#x27;struct folio&#x27; declared inside parameter list will not be visible outside of this definition or declaration
 3282 | static void device_p2p_folio_free(struct folio *folio)
      |                                          ^~~~~
/build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.c: In function &#x27;device_p2p_folio_free&#x27;:
/build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.c:3284:32: error: invalid use of undefined type &#x27;struct folio&#x27;
 3284 |     device_p2p_page_free(&amp;folio-&gt;page);
      |                                ^~
make[4]: *** [/nix/store/ka8mw9wyp33p62a84j9r84pdps5rwcf4-linux-5.15.204-dev/lib/modules/5.15.204/source/scripts/Makefile.build:289: /build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.o] Error 1
make[4]: *** Waiting for unfinished jobs....
make[3]: *** [/nix/store/ka8mw9wyp33p62a84j9r84pdps5rwcf4-linux-5.15.204-dev/lib/modules/5.15.204/source/Makefile:1924: /build/source/kernel-open] Error 2
make[2]: *** [Makefile:226: __sub-make] Error 2
make[2]: Leaving directory &#x27;/nix/store/ka8mw9wyp33p62a84j9r84pdps5rwcf4-linux-5.15.204-dev/lib/modules/5.15.204/source&#x27;
make[1]: *** [Makefile:115: modules] Error 2
make[1]: Leaving directory &#x27;/build/source/kernel-open&#x27;
make: *** [Makefile:59: modules] Error 2</pre>
