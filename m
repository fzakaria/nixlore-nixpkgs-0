From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.production: 595.58.03 -> 595.71.05
Date: Wed, 29 Apr 2026 11:56:36 +0000
Message-ID: <514481.c4343436495@nixpkgs.nixlore.dev>
In-Reply-To: <514481@nixpkgs.nixlore.dev>
References: <514481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514481#issuecomment-4343436495
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 514481 --extra-nixpkgs-config '{ nvidia.acceptLicense = true; }' --checkout commit`
Commit: `6b3ad531894bdbff7e6116d65947e36276ab66d8`

---
### `x86_64-linux`

  :fast_forward: 26 packages marked as broken and skipped:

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
- haskellPackages.accelerate-llvm-ptx
- haskellPackages.accelerate-llvm-ptx.doc
- haskellPackages.wigner-ville-accelerate
- haskellPackages.wigner-ville-accelerate.doc
- primus

  :x: 24 packages failed to build:

- bottles
- goverlay
- goverlay.man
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
- linuxKernel.packages.linux_5_10.nvidia_x11_latest_open
- linuxKernel.packages.linux_5_15.nvidia_x11_latest_open
- tuxclocker
- tuxclocker-nvidia-plugin
- tuxclocker-plugins-with-unfree
- xpraWithNvenc
- xpraWithNvenc.dist

  :white_check_mark: 63 packages built:

- bottles-unwrapped
- gl-gsync-demo
- gwe
- libvibrant
- linuxKernel.packages.linux_5_10.nvidia_x11
- linuxKernel.packages.linux_5_10.nvidia_x11.bin
- linuxKernel.packages.linux_5_10.nvidia_x11.firmware
- linuxKernel.packages.linux_5_10.nvidia_x11.lib32
- linuxKernel.packages.linux_5_15.nvidia_x11
- linuxKernel.packages.linux_5_15.nvidia_x11.bin
- linuxKernel.packages.linux_5_15.nvidia_x11.firmware
- linuxKernel.packages.linux_5_15.nvidia_x11.lib32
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
- linuxKernel.packages.linux_7_0.nvidia_x11
- linuxKernel.packages.linux_7_0.nvidia_x11.bin
- linuxKernel.packages.linux_7_0.nvidia_x11.firmware
- linuxKernel.packages.linux_7_0.nvidia_x11.lib32
- linuxKernel.packages.linux_7_0.nvidia_x11_latest_open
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
- nvfancontrol
- pantheon.elementary-greeter
- pantheon.elementary-monitor
- pantheon.wingpanel-with-indicators
- vibrantlinux
- xfce4-sensors-plugin

---

Error logs: `x86_64-linux`

goverlay
<pre>Hint: (lazarus) normal output directory of package LazOpenGLContext 0.0.1 is not writable: &quot;/nix/store/k1a1ddvkmc4vhrg32qnzzm3jbpa6hyvc-lazarus-qt6-4.4-0/share/lazarus/components/opengl/lib/x86_64-linux/qt6/&quot;
Hint: (lazarus) Fallback output directory of LazOpenGLContext: /build/tmp.mjWi08FYiO/.lazarus/lib/LazOpenGLContext/lib/x86_64-linux/qt6
Hint: (lazarus) Missing state file of LazOpenGLContext 0.0.1: /build/tmp.mjWi08FYiO/.lazarus/lib/LazOpenGLContext/lib/x86_64-linux/qt6/lazopenglcontext.compiled
[FORMS.PP] ExceptionOccurred
  Sender=EThread
  Exception=Failed to create new thread
  Stack trace:
  $0000000000445286
  $00000000004456A1
  $000000000097A874  WORK,  line 1378 of exttools.pas
  $00000000009789D8  EXECUTE,  line 947 of exttools.pas
  $0000000000513CFA  EXECUTE,  line 946 of ideexterntoolintf.pas
  $000000000058C022  COMPILEREQUIREDPACKAGES,  line 4294 of packagesystem.pas
  $0000000000405DF7  STARTBUILDING,  line 893 of lazbuild.lpr
  $0000000000405675  BUILDPROJECT,  line 1046 of lazbuild.lpr
  $00000000004039DA  BUILDFILE,  line 487 of lazbuild.lpr
  $00000000004092ED  RUN,  line 1525 of lazbuild.lpr
  $000000000040C1ED  main,  line 1934 of lazbuild.lpr
Exception at 0000000000445286: EThread:
Failed to create new thread.</pre>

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

linuxKernel.packages.linux_5_10.nvidia_x11_latest_open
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
make[4]: *** [/nix/store/z0hgwr511k13cyyfxl2lb7lh5707a9hx-linux-5.10.253-dev/lib/modules/5.10.253/source/scripts/Makefile.build:286: /build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.o] Error 1
make[4]: *** Waiting for unfinished jobs....
make[3]: *** [/nix/store/z0hgwr511k13cyyfxl2lb7lh5707a9hx-linux-5.10.253-dev/lib/modules/5.10.253/source/Makefile:1853: /build/source/kernel-open] Error 2
make[2]: *** [Makefile:192: __sub-make] Error 2
make[2]: Leaving directory &#x27;/nix/store/z0hgwr511k13cyyfxl2lb7lh5707a9hx-linux-5.10.253-dev/lib/modules/5.10.253/source&#x27;
make[1]: *** [Makefile:115: modules] Error 2
make[1]: Leaving directory &#x27;/build/source/kernel-open&#x27;
make: *** [Makefile:59: modules] Error 2</pre>

linuxKernel.packages.linux_5_15.nvidia_x11_latest_open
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
make[4]: *** [/nix/store/zdkq545w78f3167cwk1h0knqdmnzd4j3-linux-5.15.203-dev/lib/modules/5.15.203/source/scripts/Makefile.build:289: /build/source/kernel-open/nvidia-uvm/uvm_pmm_gpu.o] Error 1
make[4]: *** Waiting for unfinished jobs....
make[3]: *** [/nix/store/zdkq545w78f3167cwk1h0knqdmnzd4j3-linux-5.15.203-dev/lib/modules/5.15.203/source/Makefile:1924: /build/source/kernel-open] Error 2
make[2]: *** [Makefile:226: __sub-make] Error 2
make[2]: Leaving directory &#x27;/nix/store/zdkq545w78f3167cwk1h0knqdmnzd4j3-linux-5.15.203-dev/lib/modules/5.15.203/source&#x27;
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
/nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/bits/stdio2.h(305): error: linkage specification is incompatible with previous &quot;fgets&quot; (declared at line 654 of /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/stdio.h)
  fgets (char * __restrict const __attribute__ ((__pass_object_size__ (2 &gt; 1))) __s, int __n,
  ^

/nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/bits/stdio2.h(322): error: linkage specification is incompatible with previous &quot;fread&quot; (declared at line 728 of /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/stdio.h)
  fread (void * __restrict const __attribute__ ((__pass_object_size__ (2 &gt; 1))) __ptr,
  ^

/nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/bits/stdio2.h(342): error: linkage specification is incompatible with previous &quot;fgets_unlocked&quot; (declared at line 677 of /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/stdio.h)
  fgets_unlocked (char * __restrict const __attribute__ ((__pass_object_size__ (2 &gt; 1))) __s,
  ^

/nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/bits/stdio2.h(362): error: linkage specification is incompatible with previous &quot;fread_unlocked&quot; (declared at line 756 of /nix/store/fbbw928argckfii0j322346ihmllg7a7-glibc-2.42-61-dev/include/stdio.h)
  fread_unlocked (void * __restrict const __attribute__ ((__pass_object_size__ (0))) __ptr,
  ^

21 errors detected in the compilation of &quot;fs/share/xpra/cuda/XRGB_to_YUV444.cu&quot;.

failed to rebuild the cuda kernels [&#x27;XRGB_to_NV12&#x27;, &#x27;XRGB_to_YUV444&#x27;, &#x27;BGRX_to_NV12&#x27;, &#x27;BGRX_to_YUV444&#x27;, &#x27;BGRX_to_RGB&#x27;, &#x27;RGBX_to_RGB&#x27;, &#x27;RGBA_to_RGBAP&#x27;, &#x27;BGRA_to_RGBAP&#x27;]</pre>
