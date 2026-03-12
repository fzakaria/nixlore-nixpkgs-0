From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.production: 580.126.18 -> 580.142
Date: Thu, 12 Mar 2026 00:10:57 +0000
Message-ID: <498595.c4043021842@nixpkgs.nixlore.dev>
In-Reply-To: <498595@nixpkgs.nixlore.dev>
References: <498595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498595#issuecomment-4043021842
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#498595](https://github.com/NixOS/nixpkgs/pull/498595)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 498595`
Commit: [`0319fd06b4a316f76b5b5e6e527412065c9910c1`](https://github.com/NixOS/nixpkgs/commit/0319fd06b4a316f76b5b5e6e527412065c9910c1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0319fd06b4a316f76b5b5e6e527412065c9910c1..pull/498595/head))
Merge: [`a2be9d761f72a06c98266049cda98d856e91ab0c`](https://github.com/NixOS/nixpkgs/commit/a2be9d761f72a06c98266049cda98d856e91ab0c)

Logs: https://github.com/NickCao/nixpkgs-review-gha/actions/runs/22977782998

---
### `x86_64-linux`

  :x: 7 packages failed to build:

- linuxKernel.packages.linux_5_10.nvidia_x11_stable_open (linuxKernel.packages.linux_5_10.nvidia_x11_production_open)
- linuxKernel.packages.linux_5_15.nvidia_x11_stable_open (linuxKernel.packages.linux_5_15.nvidia_x11_production_open)
- tuxclocker
- tuxclocker-nvidia-plugin
- tuxclocker-plugins-with-unfree
- xpraWithNvenc
- xpraWithNvenc.dist

  :white_check_mark: 76 packages built:

- bottles
- bottles-unwrapped
- gl-gsync-demo
- goverlay
- goverlay.man
- gwe
- libvibrant
- linuxKernel.packages.linux_5_10.nvidia_x11 (linuxKernel.packages.linux_5_10.nvidia_x11_production)
- linuxKernel.packages.linux_5_10.nvidia_x11.bin (linuxKernel.packages.linux_5_10.nvidia_x11_production.bin)
- linuxKernel.packages.linux_5_10.nvidia_x11.firmware (linuxKernel.packages.linux_5_10.nvidia_x11_production.firmware)
- linuxKernel.packages.linux_5_10.nvidia_x11.lib32 (linuxKernel.packages.linux_5_10.nvidia_x11_production.lib32)
- linuxKernel.packages.linux_5_15.nvidia_x11 (linuxKernel.packages.linux_5_15.nvidia_x11_production)
- linuxKernel.packages.linux_5_15.nvidia_x11.bin (linuxKernel.packages.linux_5_15.nvidia_x11_production.bin)
- linuxKernel.packages.linux_5_15.nvidia_x11.firmware (linuxKernel.packages.linux_5_15.nvidia_x11_production.firmware)
- linuxKernel.packages.linux_5_15.nvidia_x11.lib32 (linuxKernel.packages.linux_5_15.nvidia_x11_production.lib32)
- linuxKernel.packages.linux_6_1.nvidia_x11 (linuxKernel.packages.linux_6_1.nvidia_x11_production)
- linuxKernel.packages.linux_6_1.nvidia_x11.bin (linuxKernel.packages.linux_6_1.nvidia_x11_production.bin)
- linuxKernel.packages.linux_6_1.nvidia_x11.firmware (linuxKernel.packages.linux_6_1.nvidia_x11_production.firmware)
- linuxKernel.packages.linux_6_1.nvidia_x11.lib32 (linuxKernel.packages.linux_6_1.nvidia_x11_production.lib32)
- linuxKernel.packages.linux_6_1.nvidia_x11_stable_open (linuxKernel.packages.linux_6_1.nvidia_x11_production_open)
- linuxKernel.packages.linux_6_12.nvidia_x11 (linuxKernel.packages.linux_6_12.nvidia_x11_production)
- linuxKernel.packages.linux_6_12.nvidia_x11.bin (linuxKernel.packages.linux_6_12.nvidia_x11_production.bin)
- linuxKernel.packages.linux_6_12.nvidia_x11.firmware (linuxKernel.packages.linux_6_12.nvidia_x11_production.firmware)
- linuxKernel.packages.linux_6_12.nvidia_x11.lib32 (linuxKernel.packages.linux_6_12.nvidia_x11_production.lib32)
- linuxKernel.packages.linux_6_12.nvidia_x11_stable_open (linuxKernel.packages.linux_6_12.nvidia_x11_production_open)
- linuxKernel.packages.linux_hardened.nvidia_x11 (linuxKernel.packages.linux_6_12_hardened.nvidia_x11, linuxKernel.packages.linux_hardened.nvidia_x11_production)
- linuxKernel.packages.linux_hardened.nvidia_x11.bin (linuxKernel.packages.linux_6_12_hardened.nvidia_x11.bin, linuxKernel.packages.linux_hardened.nvidia_x11_production.bin)
- linuxKernel.packages.linux_hardened.nvidia_x11.firmware (linuxKernel.packages.linux_6_12_hardened.nvidia_x11.firmware, linuxKernel.packages.linux_hardened.nvidia_x11_production.firmware)
- linuxKernel.packages.linux_hardened.nvidia_x11.lib32 (linuxKernel.packages.linux_6_12_hardened.nvidia_x11.lib32, linuxKernel.packages.linux_hardened.nvidia_x11_production.lib32)
- linuxKernel.packages.linux_hardened.nvidia_x11_stable_open (linuxKernel.packages.linux_hardened.nvidia_x11_production_open)
- linuxPackages.nvidia_x11 (linuxKernel.packages.linux_6_18.nvidia_x11, linuxPackages.nvidia_x11_production)
- linuxPackages.nvidia_x11.bin (linuxKernel.packages.linux_6_18.nvidia_x11.bin, linuxPackages.nvidia_x11_production.bin)
- linuxPackages.nvidia_x11.firmware (linuxKernel.packages.linux_6_18.nvidia_x11.firmware, linuxPackages.nvidia_x11_production.firmware)
- linuxPackages.nvidia_x11.lib32 (linuxKernel.packages.linux_6_18.nvidia_x11.lib32, linuxPackages.nvidia_x11_production.lib32)
- linuxPackages.nvidia_x11_stable_open (linuxPackages.nvidia_x11_production_open)
- linuxPackages_latest.nvidia_x11 (linuxKernel.packages.linux_6_19.nvidia_x11, linuxPackages_latest.nvidia_x11_production)
- linuxPackages_latest.nvidia_x11.bin (linuxKernel.packages.linux_6_19.nvidia_x11.bin, linuxPackages_latest.nvidia_x11_production.bin)
- linuxPackages_latest.nvidia_x11.firmware (linuxKernel.packages.linux_6_19.nvidia_x11.firmware, linuxPackages_latest.nvidia_x11_production.firmware)
- linuxPackages_latest.nvidia_x11.lib32 (linuxKernel.packages.linux_6_19.nvidia_x11.lib32, linuxPackages_latest.nvidia_x11_production.lib32)
- linuxPackages_latest.nvidia_x11_stable_open (linuxPackages_latest.nvidia_x11_production_open)
- linuxKernel.packages.linux_6_6.nvidia_x11 (linuxKernel.packages.linux_6_6.nvidia_x11_production)
- linuxKernel.packages.linux_6_6.nvidia_x11.bin (linuxKernel.packages.linux_6_6.nvidia_x11_production.bin)
- linuxKernel.packages.linux_6_6.nvidia_x11.firmware (linuxKernel.packages.linux_6_6.nvidia_x11_production.firmware)
- linuxKernel.packages.linux_6_6.nvidia_x11.lib32 (linuxKernel.packages.linux_6_6.nvidia_x11_production.lib32)
- linuxKernel.packages.linux_6_6.nvidia_x11_stable_open (linuxKernel.packages.linux_6_6.nvidia_x11_production_open)
- linuxPackages_lqx.nvidia_x11 (linuxKernel.packages.linux_lqx.nvidia_x11, linuxPackages_lqx.nvidia_x11_production)
- linuxPackages_lqx.nvidia_x11.bin (linuxKernel.packages.linux_lqx.nvidia_x11.bin, linuxPackages_lqx.nvidia_x11_production.bin)
- linuxPackages_lqx.nvidia_x11.firmware (linuxKernel.packages.linux_lqx.nvidia_x11.firmware, linuxPackages_lqx.nvidia_x11_production.firmware)
- linuxPackages_lqx.nvidia_x11.lib32 (linuxKernel.packages.linux_lqx.nvidia_x11.lib32, linuxPackages_lqx.nvidia_x11_production.lib32)
- linuxPackages_lqx.nvidia_x11_stable_open (linuxPackages_lqx.nvidia_x11_production_open)
- linuxPackages_xanmod.nvidia_x11 (linuxKernel.packages.linux_xanmod.nvidia_x11, linuxPackages_xanmod.nvidia_x11_production)
- linuxPackages_xanmod.nvidia_x11.bin (linuxKernel.packages.linux_xanmod.nvidia_x11.bin, linuxPackages_xanmod.nvidia_x11_production.bin)
- linuxPackages_xanmod.nvidia_x11.firmware (linuxKernel.packages.linux_xanmod.nvidia_x11.firmware, linuxPackages_xanmod.nvidia_x11_production.firmware)
- linuxPackages_xanmod.nvidia_x11.lib32 (linuxKernel.packages.linux_xanmod.nvidia_x11.lib32, linuxPackages_xanmod.nvidia_x11_production.lib32)
- linuxPackages_xanmod.nvidia_x11_stable_open (linuxPackages_xanmod.nvidia_x11_production_open)
- linuxPackages_xanmod_latest.nvidia_x11 (linuxKernel.packages.linux_xanmod_latest.nvidia_x11, linuxPackages_xanmod_latest.nvidia_x11_production, linuxPackages_xanmod_stable.nvidia_x11, linuxPackages_xanmod_stable.nvidia_x11_production)
- linuxPackages_xanmod_latest.nvidia_x11.bin (linuxKernel.packages.linux_xanmod_latest.nvidia_x11.bin, linuxPackages_xanmod_latest.nvidia_x11_production.bin, linuxPackages_xanmod_stable.nvidia_x11.bin, linuxPackages_xanmod_stable.nvidia_x11_production.bin)
- linuxPackages_xanmod_latest.nvidia_x11.firmware (linuxKernel.packages.linux_xanmod_latest.nvidia_x11.firmware, linuxPackages_xanmod_latest.nvidia_x11_production.firmware, linuxPackages_xanmod_stable.nvidia_x11.firmware, linuxPackages_xanmod_stable.nvidia_x11_production.firmware)
- linuxPackages_xanmod_latest.nvidia_x11.lib32 (linuxKernel.packages.linux_xanmod_latest.nvidia_x11.lib32, linuxPackages_xanmod_latest.nvidia_x11_production.lib32, linuxPackages_xanmod_stable.nvidia_x11.lib32, linuxPackages_xanmod_stable.nvidia_x11_production.lib32)
- linuxPackages_xanmod_latest.nvidia_x11_stable_open (linuxPackages_xanmod_latest.nvidia_x11_production_open, linuxPackages_xanmod_stable.nvidia_x11_production_open, linuxPackages_xanmod_stable.nvidia_x11_stable_open)
- linuxPackages_zen.nvidia_x11 (linuxKernel.packages.linux_zen.nvidia_x11, linuxPackages_zen.nvidia_x11_production)
- linuxPackages_zen.nvidia_x11.bin (linuxKernel.packages.linux_zen.nvidia_x11.bin, linuxPackages_zen.nvidia_x11_production.bin)
- linuxPackages_zen.nvidia_x11.firmware (linuxKernel.packages.linux_zen.nvidia_x11.firmware, linuxPackages_zen.nvidia_x11_production.firmware)
- linuxPackages_zen.nvidia_x11.lib32 (linuxKernel.packages.linux_zen.nvidia_x11.lib32, linuxPackages_zen.nvidia_x11_production.lib32)
- linuxPackages_zen.nvidia_x11_stable_open (linuxPackages_zen.nvidia_x11_production_open)
- mangohud
- mangohud.doc
- mangohud.man
- mangojuice
- nero-umu
- nvfancontrol
- pantheon.elementary-greeter
- pantheon.elementary-monitor
- pantheon.wingpanel-with-indicators
- vibrantlinux
- xfce4-sensors-plugin

---

Error logs: `x86_64-linux`

linuxKernel.packages.linux_5_10.nvidia_x11_stable_open
<pre>  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_kvmalloc.o
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_pmm_sysmem.o
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.o
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_migrate.o
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_populate_pageable.o
/build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.c:3310:42: warning: &#x27;struct folio&#x27; declared inside parameter list will not be visible outside of this definition or declaration
 3310 | static void device_p2p_folio_free(struct folio *folio)
      |                                          ^~~~~
/build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.c: In function &#x27;device_p2p_folio_free&#x27;:
/build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.c:3312:32: error: invalid use of undefined type &#x27;struct folio&#x27;
 3312 |     device_p2p_page_free(&amp;folio-&gt;page);
      |                                ^~
make[4]: *** [/nix/store/w2gymfgamhg5pg06wjj9dch4myfbm15i-linux-5.10.252-dev/lib/modules/5.10.252/source/scripts/Makefile.build:286: /build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.o] Error 1
make[4]: *** Waiting for unfinished jobs....
make[3]: *** [/nix/store/w2gymfgamhg5pg06wjj9dch4myfbm15i-linux-5.10.252-dev/lib/modules/5.10.252/source/Makefile:1853: /build/source/kernel-open] Error 2
make[2]: *** [Makefile:192: __sub-make] Error 2
make[2]: Leaving directory &#x27;/nix/store/w2gymfgamhg5pg06wjj9dch4myfbm15i-linux-5.10.252-dev/lib/modules/5.10.252/source&#x27;
make[1]: *** [Makefile:138: modules] Error 2
make[1]: Leaving directory &#x27;/build/source/kernel-open&#x27;
make: *** [Makefile:59: modules] Error 2</pre>

linuxKernel.packages.linux_5_15.nvidia_x11_stable_open
<pre>  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_kvmalloc.o
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_pmm_sysmem.o
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.o
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_migrate.o
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_populate_pageable.o
/build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.c:3310:42: warning: &#x27;struct folio&#x27; declared inside parameter list will not be visible outside of this definition or declaration
 3310 | static void device_p2p_folio_free(struct folio *folio)
      |                                          ^~~~~
/build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.c: In function &#x27;device_p2p_folio_free&#x27;:
/build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.c:3312:32: error: invalid use of undefined type &#x27;struct folio&#x27;
 3312 |     device_p2p_page_free(&amp;folio-&gt;page);
      |                                ^~
make[4]: *** [/nix/store/4grc0q7r3hk3qazrajj4wvc2z6jfg53m-linux-5.15.202-dev/lib/modules/5.15.202/source/scripts/Makefile.build:289: /build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.o] Error 1
make[4]: *** Waiting for unfinished jobs....
make[3]: *** [/nix/store/4grc0q7r3hk3qazrajj4wvc2z6jfg53m-linux-5.15.202-dev/lib/modules/5.15.202/source/Makefile:1924: /build/source/kernel-open] Error 2
make[2]: *** [Makefile:226: __sub-make] Error 2
make[2]: Leaving directory &#x27;/nix/store/4grc0q7r3hk3qazrajj4wvc2z6jfg53m-linux-5.15.202-dev/lib/modules/5.15.202/source&#x27;
make[1]: *** [Makefile:138: modules] Error 2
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
/nix/store/j8irrc0mpx029dw0rmadsjylg7h31ync-glibc-2.42-51-dev/include/bits/stdio2.h(305): error: linkage specification is incompatible with previous &quot;fgets&quot; (declared at line 654 of /nix/store/j8irrc0mpx029dw0rmadsjylg7h31ync-glibc-2.42-51-dev/include/stdio.h)
  fgets (char * __restrict const __attribute__ ((__pass_object_size__ (2 &gt; 1))) __s, int __n,
  ^

/nix/store/j8irrc0mpx029dw0rmadsjylg7h31ync-glibc-2.42-51-dev/include/bits/stdio2.h(322): error: linkage specification is incompatible with previous &quot;fread&quot; (declared at line 728 of /nix/store/j8irrc0mpx029dw0rmadsjylg7h31ync-glibc-2.42-51-dev/include/stdio.h)
  fread (void * __restrict const __attribute__ ((__pass_object_size__ (2 &gt; 1))) __ptr,
  ^

/nix/store/j8irrc0mpx029dw0rmadsjylg7h31ync-glibc-2.42-51-dev/include/bits/stdio2.h(342): error: linkage specification is incompatible with previous &quot;fgets_unlocked&quot; (declared at line 677 of /nix/store/j8irrc0mpx029dw0rmadsjylg7h31ync-glibc-2.42-51-dev/include/stdio.h)
  fgets_unlocked (char * __restrict const __attribute__ ((__pass_object_size__ (2 &gt; 1))) __s,
  ^

/nix/store/j8irrc0mpx029dw0rmadsjylg7h31ync-glibc-2.42-51-dev/include/bits/stdio2.h(362): error: linkage specification is incompatible with previous &quot;fread_unlocked&quot; (declared at line 756 of /nix/store/j8irrc0mpx029dw0rmadsjylg7h31ync-glibc-2.42-51-dev/include/stdio.h)
  fread_unlocked (void * __restrict const __attribute__ ((__pass_object_size__ (0))) __ptr,
  ^

21 errors detected in the compilation of &quot;fs/share/xpra/cuda/BGRX_to_NV12.cu&quot;.

failed to rebuild the cuda kernels [&#x27;XRGB_to_NV12&#x27;, &#x27;XRGB_to_YUV444&#x27;, &#x27;BGRX_to_NV12&#x27;, &#x27;BGRX_to_YUV444&#x27;, &#x27;BGRX_to_RGB&#x27;, &#x27;RGBX_to_RGB&#x27;, &#x27;RGBA_to_RGBAP&#x27;, &#x27;BGRA_to_RGBAP&#x27;]</pre>

---
### `aarch64-linux`

  :x: 7 packages failed to build:

- linuxKernel.packages.linux_5_10.nvidia_x11_stable_open (linuxKernel.packages.linux_5_10.nvidia_x11_production_open)
- linuxKernel.packages.linux_5_15.nvidia_x11_stable_open (linuxKernel.packages.linux_5_15.nvidia_x11_production_open)
- tuxclocker
- tuxclocker-nvidia-plugin
- tuxclocker-plugins-with-unfree
- xpraWithNvenc
- xpraWithNvenc.dist

  :white_check_mark: 46 packages built:

- bottles
- bottles-unwrapped
- bumblebee
- gl-gsync-demo
- gwe
- libvibrant
- linuxKernel.packages.linux_5_10.nvidia_x11 (linuxKernel.packages.linux_5_10.nvidia_x11_production)
- linuxKernel.packages.linux_5_10.nvidia_x11.bin (linuxKernel.packages.linux_5_10.nvidia_x11_production.bin)
- linuxKernel.packages.linux_5_10.nvidia_x11.firmware (linuxKernel.packages.linux_5_10.nvidia_x11_production.firmware)
- linuxKernel.packages.linux_5_15.nvidia_x11 (linuxKernel.packages.linux_5_15.nvidia_x11_production)
- linuxKernel.packages.linux_5_15.nvidia_x11.bin (linuxKernel.packages.linux_5_15.nvidia_x11_production.bin)
- linuxKernel.packages.linux_5_15.nvidia_x11.firmware (linuxKernel.packages.linux_5_15.nvidia_x11_production.firmware)
- linuxKernel.packages.linux_6_1.nvidia_x11 (linuxKernel.packages.linux_6_1.nvidia_x11_production)
- linuxKernel.packages.linux_6_1.nvidia_x11.bin (linuxKernel.packages.linux_6_1.nvidia_x11_production.bin)
- linuxKernel.packages.linux_6_1.nvidia_x11.firmware (linuxKernel.packages.linux_6_1.nvidia_x11_production.firmware)
- linuxKernel.packages.linux_6_1.nvidia_x11_stable_open (linuxKernel.packages.linux_6_1.nvidia_x11_production_open)
- linuxKernel.packages.linux_6_12.nvidia_x11 (linuxKernel.packages.linux_6_12.nvidia_x11_production)
- linuxKernel.packages.linux_6_12.nvidia_x11.bin (linuxKernel.packages.linux_6_12.nvidia_x11_production.bin)
- linuxKernel.packages.linux_6_12.nvidia_x11.firmware (linuxKernel.packages.linux_6_12.nvidia_x11_production.firmware)
- linuxKernel.packages.linux_6_12.nvidia_x11_stable_open (linuxKernel.packages.linux_6_12.nvidia_x11_production_open)
- linuxKernel.packages.linux_hardened.nvidia_x11 (linuxKernel.packages.linux_6_12_hardened.nvidia_x11, linuxKernel.packages.linux_hardened.nvidia_x11_production)
- linuxKernel.packages.linux_hardened.nvidia_x11.bin (linuxKernel.packages.linux_6_12_hardened.nvidia_x11.bin, linuxKernel.packages.linux_hardened.nvidia_x11_production.bin)
- linuxKernel.packages.linux_hardened.nvidia_x11.firmware (linuxKernel.packages.linux_6_12_hardened.nvidia_x11.firmware, linuxKernel.packages.linux_hardened.nvidia_x11_production.firmware)
- linuxKernel.packages.linux_hardened.nvidia_x11_stable_open (linuxKernel.packages.linux_hardened.nvidia_x11_production_open)
- linuxPackages.nvidia_x11 (linuxKernel.packages.linux_6_18.nvidia_x11, linuxPackages.nvidia_x11_production)
- linuxPackages.nvidia_x11.bin (linuxKernel.packages.linux_6_18.nvidia_x11.bin, linuxPackages.nvidia_x11_production.bin)
- linuxPackages.nvidia_x11.firmware (linuxKernel.packages.linux_6_18.nvidia_x11.firmware, linuxPackages.nvidia_x11_production.firmware)
- linuxPackages.nvidia_x11_stable_open (linuxPackages.nvidia_x11_production_open)
- linuxPackages_latest.nvidia_x11 (linuxKernel.packages.linux_6_19.nvidia_x11, linuxPackages_latest.nvidia_x11_production)
- linuxPackages_latest.nvidia_x11.bin (linuxKernel.packages.linux_6_19.nvidia_x11.bin, linuxPackages_latest.nvidia_x11_production.bin)
- linuxPackages_latest.nvidia_x11.firmware (linuxKernel.packages.linux_6_19.nvidia_x11.firmware, linuxPackages_latest.nvidia_x11_production.firmware)
- linuxPackages_latest.nvidia_x11_stable_open (linuxPackages_latest.nvidia_x11_production_open)
- linuxKernel.packages.linux_6_6.nvidia_x11 (linuxKernel.packages.linux_6_6.nvidia_x11_production)
- linuxKernel.packages.linux_6_6.nvidia_x11.bin (linuxKernel.packages.linux_6_6.nvidia_x11_production.bin)
- linuxKernel.packages.linux_6_6.nvidia_x11.firmware (linuxKernel.packages.linux_6_6.nvidia_x11_production.firmware)
- linuxKernel.packages.linux_6_6.nvidia_x11_stable_open (linuxKernel.packages.linux_6_6.nvidia_x11_production_open)
- mangohud
- mangohud.doc
- mangohud.man
- mangojuice
- nvfancontrol
- pantheon.elementary-greeter
- pantheon.elementary-monitor
- pantheon.wingpanel-with-indicators
- vibrantlinux
- xfce4-sensors-plugin

---

Error logs: `aarch64-linux`

linuxKernel.packages.linux_5_10.nvidia_x11_stable_open
<pre>  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_kvmalloc.o
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_pmm_sysmem.o
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.o
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_migrate.o
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_populate_pageable.o
/build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.c:3310:42: warning: &#x27;struct folio&#x27; declared inside parameter list will not be visible outside of this definition or declaration
 3310 | static void device_p2p_folio_free(struct folio *folio)
      |                                          ^~~~~
/build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.c: In function &#x27;device_p2p_folio_free&#x27;:
/build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.c:3312:32: error: invalid use of undefined type &#x27;struct folio&#x27;
 3312 |     device_p2p_page_free(&amp;folio-&gt;page);
      |                                ^~
make[4]: *** [/nix/store/sn1dv1l6lb706bacz61y6dg490lbph51-linux-5.10.252-dev/lib/modules/5.10.252/source/scripts/Makefile.build:286: /build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.o] Error 1
make[4]: *** Waiting for unfinished jobs....
make[3]: *** [/nix/store/sn1dv1l6lb706bacz61y6dg490lbph51-linux-5.10.252-dev/lib/modules/5.10.252/source/Makefile:1853: /build/source/kernel-open] Error 2
make[2]: *** [Makefile:192: __sub-make] Error 2
make[2]: Leaving directory &#x27;/nix/store/sn1dv1l6lb706bacz61y6dg490lbph51-linux-5.10.252-dev/lib/modules/5.10.252/source&#x27;
make[1]: *** [Makefile:138: modules] Error 2
make[1]: Leaving directory &#x27;/build/source/kernel-open&#x27;
make: *** [Makefile:59: modules] Error 2</pre>

linuxKernel.packages.linux_5_15.nvidia_x11_stable_open
<pre>  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_kvmalloc.o
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_pmm_sysmem.o
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.o
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_migrate.o
  CC [M]  /build/source/kernel-open/nvidia-uvm/uvm_populate_pageable.o
/build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.c:3310:42: warning: &#x27;struct folio&#x27; declared inside parameter list will not be visible outside of this definition or declaration
 3310 | static void device_p2p_folio_free(struct folio *folio)
      |                                          ^~~~~
/build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.c: In function &#x27;device_p2p_folio_free&#x27;:
/build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.c:3312:32: error: invalid use of undefined type &#x27;struct folio&#x27;
 3312 |     device_p2p_page_free(&amp;folio-&gt;page);
      |                                ^~
make[4]: *** [/nix/store/dxl3sswhl2jbw6shsp4qm7dknadiz9b3-linux-5.15.202-dev/lib/modules/5.15.202/source/scripts/Makefile.build:289: /build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.o] Error 1
make[4]: *** Waiting for unfinished jobs....
make[3]: *** [/nix/store/dxl3sswhl2jbw6shsp4qm7dknadiz9b3-linux-5.15.202-dev/lib/modules/5.15.202/source/Makefile:1924: /build/source/kernel-open] Error 2
make[2]: *** [Makefile:226: __sub-make] Error 2
make[2]: Leaving directory &#x27;/nix/store/dxl3sswhl2jbw6shsp4qm7dknadiz9b3-linux-5.15.202-dev/lib/modules/5.15.202/source&#x27;
make[1]: *** [Makefile:138: modules] Error 2
make[1]: Leaving directory &#x27;/build/source/kernel-open&#x27;
make: *** [Makefile:59: modules] Error 2</pre>

tuxclocker-nvidia-plugin
<pre>../src/plugins/Nvidia.cpp:231:61: warning: narrowing conversion of &#x27;values._NVCTRLAttributeValidValues::u._NVCTRLAttributeValidValues::&lt;unnamed union&gt;::range._NVCTRLAttributeValidValues::&lt;unnamed union&gt;::&lt;unnamed struct&gt;::max&#x27; from &#x27;int64_t&#x27; {aka &#x27;long int&#x27;} to &#x27;int&#x27; [-Wnarrowing]
  231 |         Range&lt;int&gt; range{values.u.range.min, values.u.range.max};
      |                                              ~~~~~~~~~~~~~~~^~~
../src/plugins/Nvidia.cpp: In function &#x27;std::vector&lt;TuxClocker::TreeNode&lt;TuxClocker::Device::DeviceNode&gt; &gt; getVoltageOffset(NvidiaGPUData)&#x27;:
../src/plugins/Nvidia.cpp:780:45: warning: narrowing conversion of &#x27;(values._NVCTRLAttributeValidValues::u._NVCTRLAttributeValidValues::&lt;unnamed union&gt;::range._NVCTRLAttributeValidValues::&lt;unnamed union&gt;::&lt;unnamed struct&gt;::min / 1000)&#x27; from &#x27;int64_t&#x27; {aka &#x27;long int&#x27;} to &#x27;int&#x27; [-Wnarrowing]
  780 |         Range&lt;int&gt; range{values.u.range.min / 1000, values.u.range.max / 1000};
      |                          ~~~~~~~~~~~~~~~~~~~^~~~~~
../src/plugins/Nvidia.cpp:780:72: warning: narrowing conversion of &#x27;(values._NVCTRLAttributeValidValues::u._NVCTRLAttributeValidValues::&lt;unnamed union&gt;::range._NVCTRLAttributeValidValues::&lt;unnamed union&gt;::&lt;unnamed struct&gt;::max / 1000)&#x27; from &#x27;int64_t&#x27; {aka &#x27;long int&#x27;} to &#x27;int&#x27; [-Wnarrowing]
  780 |         Range&lt;int&gt; range{values.u.range.min / 1000, values.u.range.max / 1000};
      |                                                     ~~~~~~~~~~~~~~~~~~~^~~~~~
In file included from ../src/include/deps/FunctionalPlus/include/fplus/fplus.hpp:11,
                 from ../src/plugins/Nvidia.cpp:8:
../src/include/deps/FunctionalPlus/include/fplus/container_common.hpp: In instantiation of &#x27;std::pair&lt;_FIter, _FIter&gt; fplus::mean_stddev(const Container&amp;) [with Result = double; Container = std::vector&lt;double&gt;]&#x27;:
../src/include/deps/FunctionalPlus/include/fplus/benchmark_session.hpp:76:55:   required from here
   76 |         auto mean_and_dev = fplus::mean_stddev&lt;double&gt;(times);
      |                             ~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~
../src/include/deps/FunctionalPlus/include/fplus/container_common.hpp:2092:27: note: parameter passing for argument of type &#x27;std::pair&lt;double, double&gt;&#x27; when C++17 is enabled changed to match C++14 in GCC 10.1
 2092 | std::pair&lt;Result, Result&gt; mean_stddev(const Container&amp; xs)
      |                           ^~~~~~~~~~~
ninja: build stopped: subcommand failed.</pre>

xpraWithNvenc
<pre>
/nix/store/3s5wwsbvb03zznqqwx6ksmjwkmy7rjq0-glibc-2.42-51-dev/include/bits/stdio2.h(305): error: linkage specification is incompatible with previous &quot;fgets&quot; (declared at line 654 of /nix/store/3s5wwsbvb03zznqqwx6ksmjwkmy7rjq0-glibc-2.42-51-dev/include/stdio.h)
  fgets (char * __restrict const __attribute__ ((__pass_object_size__ (2 &gt; 1))) __s, int __n,
  ^

/nix/store/3s5wwsbvb03zznqqwx6ksmjwkmy7rjq0-glibc-2.42-51-dev/include/bits/stdio2.h(322): error: linkage specification is incompatible with previous &quot;fread&quot; (declared at line 728 of /nix/store/3s5wwsbvb03zznqqwx6ksmjwkmy7rjq0-glibc-2.42-51-dev/include/stdio.h)
  fread (void * __restrict const __attribute__ ((__pass_object_size__ (2 &gt; 1))) __ptr,
  ^

/nix/store/3s5wwsbvb03zznqqwx6ksmjwkmy7rjq0-glibc-2.42-51-dev/include/bits/stdio2.h(342): error: linkage specification is incompatible with previous &quot;fgets_unlocked&quot; (declared at line 677 of /nix/store/3s5wwsbvb03zznqqwx6ksmjwkmy7rjq0-glibc-2.42-51-dev/include/stdio.h)
  fgets_unlocked (char * __restrict const __attribute__ ((__pass_object_size__ (2 &gt; 1))) __s,
  ^

/nix/store/3s5wwsbvb03zznqqwx6ksmjwkmy7rjq0-glibc-2.42-51-dev/include/bits/stdio2.h(362): error: linkage specification is incompatible with previous &quot;fread_unlocked&quot; (declared at line 756 of /nix/store/3s5wwsbvb03zznqqwx6ksmjwkmy7rjq0-glibc-2.42-51-dev/include/stdio.h)
  fread_unlocked (void * __restrict const __attribute__ ((__pass_object_size__ (0))) __ptr,
  ^

21 errors detected in the compilation of &quot;fs/share/xpra/cuda/BGRX_to_NV12.cu&quot;.

failed to rebuild the cuda kernels [&#x27;XRGB_to_NV12&#x27;, &#x27;XRGB_to_YUV444&#x27;, &#x27;BGRX_to_NV12&#x27;, &#x27;BGRX_to_YUV444&#x27;, &#x27;BGRX_to_RGB&#x27;, &#x27;RGBX_to_RGB&#x27;, &#x27;RGBA_to_RGBAP&#x27;, &#x27;BGRA_to_RGBAP&#x27;]</pre>

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
