From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.dc_570: init at 570.172.08
Date: Tue, 29 Jul 2025 21:13:39 +0000
Message-ID: <429440.c3134096120@nixpkgs.nixlore.dev>
In-Reply-To: <429440@nixpkgs.nixlore.dev>
References: <429440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429440#issuecomment-3134096120
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 429440 --extra-nixpkgs-config '{ nvidia.acceptLicense = true; }' --checkout commit`
Commit: `72629f772bf2aec6d4ed862b0f1b5e8f32d0c259`

---
### `x86_64-linux`

  :fast_forward: 8 packages marked as broken and skipped:

- linuxKernel.packages.linux_5_4_hardened.nvidia_dc
- linuxKernel.packages.linux_5_4_hardened.nvidia_dc.bin
- linuxKernel.packages.linux_5_4_hardened.nvidia_dc.firmware
- linuxKernel.packages.linux_5_4_hardened.nvidia_dc.lib32
- linuxKernel.packages.linux_5_4_hardened.nvidia_dc_565
- linuxKernel.packages.linux_5_4_hardened.nvidia_dc_565.bin
- linuxKernel.packages.linux_5_4_hardened.nvidia_dc_565.firmware
- linuxKernel.packages.linux_5_4_hardened.nvidia_dc_565.lib32

  :x: 36 packages failed to build:

- linuxKernel.packages.linux_5_4.nvidia_dc_565
- linuxKernel.packages.linux_5_4.nvidia_dc_565.bin
- linuxKernel.packages.linux_5_4.nvidia_dc_565.firmware
- linuxKernel.packages.linux_5_4.nvidia_dc_565.lib32
- linuxKernel.packages.linux_6_15.nvidia_dc_565
- linuxKernel.packages.linux_6_15.nvidia_dc_565.bin
- linuxKernel.packages.linux_6_15.nvidia_dc_565.firmware
- linuxKernel.packages.linux_6_15.nvidia_dc_565.lib32
- linuxKernel.packages.linux_latest_libre.nvidia_dc
- linuxKernel.packages.linux_latest_libre.nvidia_dc.bin
- linuxKernel.packages.linux_latest_libre.nvidia_dc.firmware
- linuxKernel.packages.linux_latest_libre.nvidia_dc.lib32
- linuxKernel.packages.linux_latest_libre.nvidia_dc_565
- linuxKernel.packages.linux_latest_libre.nvidia_dc_565.bin
- linuxKernel.packages.linux_latest_libre.nvidia_dc_565.firmware
- linuxKernel.packages.linux_latest_libre.nvidia_dc_565.lib32
- linuxKernel.packages.linux_libre.nvidia_dc
- linuxKernel.packages.linux_libre.nvidia_dc.bin
- linuxKernel.packages.linux_libre.nvidia_dc.firmware
- linuxKernel.packages.linux_libre.nvidia_dc.lib32
- linuxKernel.packages.linux_libre.nvidia_dc_565
- linuxKernel.packages.linux_libre.nvidia_dc_565.bin
- linuxKernel.packages.linux_libre.nvidia_dc_565.firmware
- linuxKernel.packages.linux_libre.nvidia_dc_565.lib32
- linuxKernel.packages.linux_lqx.nvidia_dc_565
- linuxKernel.packages.linux_lqx.nvidia_dc_565.bin
- linuxKernel.packages.linux_lqx.nvidia_dc_565.firmware
- linuxKernel.packages.linux_lqx.nvidia_dc_565.lib32
- linuxKernel.packages.linux_xanmod_latest.nvidia_dc_565 (linuxKernel.packages.linux_xanmod_stable.nvidia_dc_565)
- linuxKernel.packages.linux_xanmod_latest.nvidia_dc_565.bin (linuxKernel.packages.linux_xanmod_stable.nvidia_dc_565.bin)
- linuxKernel.packages.linux_xanmod_latest.nvidia_dc_565.firmware (linuxKernel.packages.linux_xanmod_stable.nvidia_dc_565.firmware)
- linuxKernel.packages.linux_xanmod_latest.nvidia_dc_565.lib32 (linuxKernel.packages.linux_xanmod_stable.nvidia_dc_565.lib32)
- linuxKernel.packages.linux_zen.nvidia_dc_565
- linuxKernel.packages.linux_zen.nvidia_dc_565.bin
- linuxKernel.packages.linux_zen.nvidia_dc_565.firmware
- linuxKernel.packages.linux_zen.nvidia_dc_565.lib32

  :white_check_mark: 109 packages built:

- linuxKernel.packages.linux_5_10.nvidia_dc
- linuxKernel.packages.linux_5_10.nvidia_dc.bin
- linuxKernel.packages.linux_5_10.nvidia_dc.firmware
- linuxKernel.packages.linux_5_10.nvidia_dc.lib32
- linuxKernel.packages.linux_5_10.nvidia_dc_565
- linuxKernel.packages.linux_5_10.nvidia_dc_565.bin
- linuxKernel.packages.linux_5_10.nvidia_dc_565.firmware
- linuxKernel.packages.linux_5_10.nvidia_dc_565.lib32
- linuxKernel.packages.linux_5_10_hardened.nvidia_dc
- linuxKernel.packages.linux_5_10_hardened.nvidia_dc.bin
- linuxKernel.packages.linux_5_10_hardened.nvidia_dc.firmware
- linuxKernel.packages.linux_5_10_hardened.nvidia_dc.lib32
- linuxKernel.packages.linux_5_10_hardened.nvidia_dc_565
- linuxKernel.packages.linux_5_10_hardened.nvidia_dc_565.bin
- linuxKernel.packages.linux_5_10_hardened.nvidia_dc_565.firmware
- linuxKernel.packages.linux_5_10_hardened.nvidia_dc_565.lib32
- linuxKernel.packages.linux_5_15.nvidia_dc
- linuxKernel.packages.linux_5_15.nvidia_dc.bin
- linuxKernel.packages.linux_5_15.nvidia_dc.firmware
- linuxKernel.packages.linux_5_15.nvidia_dc.lib32
- linuxKernel.packages.linux_5_15.nvidia_dc_565
- linuxKernel.packages.linux_5_15.nvidia_dc_565.bin
- linuxKernel.packages.linux_5_15.nvidia_dc_565.firmware
- linuxKernel.packages.linux_5_15.nvidia_dc_565.lib32
- linuxKernel.packages.linux_5_15_hardened.nvidia_dc
- linuxKernel.packages.linux_5_15_hardened.nvidia_dc.bin
- linuxKernel.packages.linux_5_15_hardened.nvidia_dc.firmware
- linuxKernel.packages.linux_5_15_hardened.nvidia_dc.lib32
- linuxKernel.packages.linux_5_15_hardened.nvidia_dc_565
- linuxKernel.packages.linux_5_15_hardened.nvidia_dc_565.bin
- linuxKernel.packages.linux_5_15_hardened.nvidia_dc_565.firmware
- linuxKernel.packages.linux_5_15_hardened.nvidia_dc_565.lib32
- linuxKernel.packages.linux_5_4.nvidia_dc
- linuxKernel.packages.linux_5_4.nvidia_dc.bin
- linuxKernel.packages.linux_5_4.nvidia_dc.firmware
- linuxKernel.packages.linux_5_4.nvidia_dc.lib32
- linuxKernel.packages.linux_6_1.nvidia_dc
- linuxKernel.packages.linux_6_1.nvidia_dc.bin
- linuxKernel.packages.linux_6_1.nvidia_dc.firmware
- linuxKernel.packages.linux_6_1.nvidia_dc.lib32
- linuxKernel.packages.linux_6_1.nvidia_dc_565
- linuxKernel.packages.linux_6_1.nvidia_dc_565.bin
- linuxKernel.packages.linux_6_1.nvidia_dc_565.firmware
- linuxKernel.packages.linux_6_1.nvidia_dc_565.lib32
- linuxKernel.packages.linux_6_12.nvidia_dc
- linuxKernel.packages.linux_6_12.nvidia_dc.bin
- linuxKernel.packages.linux_6_12.nvidia_dc.firmware
- linuxKernel.packages.linux_6_12.nvidia_dc.lib32
- linuxKernel.packages.linux_6_12.nvidia_dc_565
- linuxKernel.packages.linux_6_12.nvidia_dc_565.bin
- linuxKernel.packages.linux_6_12.nvidia_dc_565.firmware
- linuxKernel.packages.linux_6_12.nvidia_dc_565.lib32
- linuxKernel.packages.linux_hardened.nvidia_dc (linuxKernel.packages.linux_6_12_hardened.nvidia_dc)
- linuxKernel.packages.linux_hardened.nvidia_dc.bin (linuxKernel.packages.linux_6_12_hardened.nvidia_dc.bin)
- linuxKernel.packages.linux_hardened.nvidia_dc.firmware (linuxKernel.packages.linux_6_12_hardened.nvidia_dc.firmware)
- linuxKernel.packages.linux_hardened.nvidia_dc.lib32 (linuxKernel.packages.linux_6_12_hardened.nvidia_dc.lib32)
- linuxKernel.packages.linux_hardened.nvidia_dc_565 (linuxKernel.packages.linux_6_12_hardened.nvidia_dc_565)
- linuxKernel.packages.linux_hardened.nvidia_dc_565.bin (linuxKernel.packages.linux_6_12_hardened.nvidia_dc_565.bin)
- linuxKernel.packages.linux_hardened.nvidia_dc_565.firmware (linuxKernel.packages.linux_6_12_hardened.nvidia_dc_565.firmware)
- linuxKernel.packages.linux_hardened.nvidia_dc_565.lib32 (linuxKernel.packages.linux_6_12_hardened.nvidia_dc_565.lib32)
- linuxKernel.packages.linux_6_15.nvidia_dc
- linuxKernel.packages.linux_6_15.nvidia_dc.bin
- linuxKernel.packages.linux_6_15.nvidia_dc.firmware
- linuxKernel.packages.linux_6_15.nvidia_dc.lib32
- linuxKernel.packages.linux_6_1_hardened.nvidia_dc
- linuxKernel.packages.linux_6_1_hardened.nvidia_dc.bin
- linuxKernel.packages.linux_6_1_hardened.nvidia_dc.firmware
- linuxKernel.packages.linux_6_1_hardened.nvidia_dc.lib32
- linuxKernel.packages.linux_6_1_hardened.nvidia_dc_565
- linuxKernel.packages.linux_6_1_hardened.nvidia_dc_565.bin
- linuxKernel.packages.linux_6_1_hardened.nvidia_dc_565.firmware
- linuxKernel.packages.linux_6_1_hardened.nvidia_dc_565.lib32
- linuxKernel.packages.linux_6_6.nvidia_dc
- linuxKernel.packages.linux_6_6.nvidia_dc.bin
- linuxKernel.packages.linux_6_6.nvidia_dc.firmware
- linuxKernel.packages.linux_6_6.nvidia_dc.lib32
- linuxKernel.packages.linux_6_6.nvidia_dc_565
- linuxKernel.packages.linux_6_6.nvidia_dc_565.bin
- linuxKernel.packages.linux_6_6.nvidia_dc_565.firmware
- linuxKernel.packages.linux_6_6.nvidia_dc_565.lib32
- linuxKernel.packages.linux_6_6_hardened.nvidia_dc
- linuxKernel.packages.linux_6_6_hardened.nvidia_dc.bin
- linuxKernel.packages.linux_6_6_hardened.nvidia_dc.firmware
- linuxKernel.packages.linux_6_6_hardened.nvidia_dc.lib32
- linuxKernel.packages.linux_6_6_hardened.nvidia_dc_565
- linuxKernel.packages.linux_6_6_hardened.nvidia_dc_565.bin
- linuxKernel.packages.linux_6_6_hardened.nvidia_dc_565.firmware
- linuxKernel.packages.linux_6_6_hardened.nvidia_dc_565.lib32
- linuxKernel.packages.linux_lqx.nvidia_dc
- linuxKernel.packages.linux_lqx.nvidia_dc.bin
- linuxKernel.packages.linux_lqx.nvidia_dc.firmware
- linuxKernel.packages.linux_lqx.nvidia_dc.lib32
- linuxKernel.packages.linux_xanmod.nvidia_dc
- linuxKernel.packages.linux_xanmod.nvidia_dc.bin
- linuxKernel.packages.linux_xanmod.nvidia_dc.firmware
- linuxKernel.packages.linux_xanmod.nvidia_dc.lib32
- linuxKernel.packages.linux_xanmod.nvidia_dc_565
- linuxKernel.packages.linux_xanmod.nvidia_dc_565.bin
- linuxKernel.packages.linux_xanmod.nvidia_dc_565.firmware
- linuxKernel.packages.linux_xanmod.nvidia_dc_565.lib32
- linuxKernel.packages.linux_xanmod_latest.nvidia_dc (linuxKernel.packages.linux_xanmod_stable.nvidia_dc)
- linuxKernel.packages.linux_xanmod_latest.nvidia_dc.bin (linuxKernel.packages.linux_xanmod_stable.nvidia_dc.bin)
- linuxKernel.packages.linux_xanmod_latest.nvidia_dc.firmware (linuxKernel.packages.linux_xanmod_stable.nvidia_dc.firmware)
- linuxKernel.packages.linux_xanmod_latest.nvidia_dc.lib32 (linuxKernel.packages.linux_xanmod_stable.nvidia_dc.lib32)
- linuxKernel.packages.linux_zen.nvidia_dc
- linuxKernel.packages.linux_zen.nvidia_dc.bin
- linuxKernel.packages.linux_zen.nvidia_dc.firmware
- linuxKernel.packages.linux_zen.nvidia_dc.lib32
- nixpkgs-manual

---

Error logs: `x86_64-linux`

linuxKernel.packages.linux_5_4.nvidia_dc_565
<pre>      |     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/kernel/nvidia-drm/nvidia-drm-helper.h:510:5: note: each undeclared identifier is reported only once for each function it appears in
  510 |     drm_connector_for_each_possible_encoder(connector, encoder)
      |     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/kernel/nvidia-drm/nvidia-drm-connector.c:181:5: note: in expansion of macro 'nv_drm_connector_for_each_possible_encoder'
  181 |     nv_drm_connector_for_each_possible_encoder(connector, encoder) {
      |     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/kernel/nvidia-drm/nvidia-drm-connector.c:181:68: error: expected ';' before '{' token
  181 |     nv_drm_connector_for_each_possible_encoder(connector, encoder) {
      |                                                                    ^
/build/kernel/nvidia-drm/nvidia-drm-connector.c:163:25: warning: unused variable 'encoder' [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wno-unused-variable-Wunused-variable8;;]
  163 |     struct drm_encoder *encoder;
      |                         ^~~~~~~
  CC [M]  /build/kernel/nvidia-drm/nvidia-drm-gem-dma-buf.o
make[3]: *** [/nix/store/rrvxi0i29xfsfr3b79g5fpvfssdw4bxh-linux-5.4.296-dev/lib/modules/5.4.296/source/scripts/Makefile.build:262: /build/kernel/nvidia-drm/nvidia-drm-connector.o] Error 1
make[3]: *** Waiting for unfinished jobs....
make[2]: *** [/nix/store/rrvxi0i29xfsfr3b79g5fpvfssdw4bxh-linux-5.4.296-dev/lib/modules/5.4.296/source/Makefile:1770: /build/kernel] Error 2
make[1]: *** [Makefile:186: sub-make] Error 2
make[1]: Leaving directory '/nix/store/rrvxi0i29xfsfr3b79g5fpvfssdw4bxh-linux-5.4.296-dev/lib/modules/5.4.296/source'
make: *** [Makefile:89: modules] Error 2</pre>

linuxKernel.packages.linux_6_15.nvidia_dc_565
<pre>   24 | #include "nv-dmabuf.h"
      |          ^~~~~~~~~~~~~
compilation terminated.
make[4]: *** [/nix/store/8m5ndxv24p7kf97lv0hjg1l2aprxjwsr-linux-6.15.8-dev/lib/modules/6.15.8/source/scripts/Makefile.build:203: nvidia/nv-dmabuf.o] Error 1
nvidia/nv-pci.c:25:10: fatal error: nv-pci-types.h: No such file or directory
   25 | #include "nv-pci-types.h"
      |          ^~~~~~~~~~~~~~~~
compilation terminated.
make[4]: *** [/nix/store/8m5ndxv24p7kf97lv0hjg1l2aprxjwsr-linux-6.15.8-dev/lib/modules/6.15.8/source/scripts/Makefile.build:203: nvidia/nv-pci.o] Error 1
nvidia/nv-i2c.c:28:10: fatal error: os-interface.h: No such file or directory
   28 | #include "os-interface.h"
      |          ^~~~~~~~~~~~~~~~
compilation terminated.
make[4]: *** [/nix/store/8m5ndxv24p7kf97lv0hjg1l2aprxjwsr-linux-6.15.8-dev/lib/modules/6.15.8/source/scripts/Makefile.build:203: nvidia/nv-i2c.o] Error 1
make[3]: *** [/nix/store/8m5ndxv24p7kf97lv0hjg1l2aprxjwsr-linux-6.15.8-dev/lib/modules/6.15.8/source/Makefile:2003: .] Error 2
make[2]: *** [/nix/store/8m5ndxv24p7kf97lv0hjg1l2aprxjwsr-linux-6.15.8-dev/lib/modules/6.15.8/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory '/build/NVIDIA-Linux-x86_64-565.57.01/kernel'
make[1]: *** [Makefile:248: __sub-make] Error 2
make[1]: Leaving directory '/nix/store/8m5ndxv24p7kf97lv0hjg1l2aprxjwsr-linux-6.15.8-dev/lib/modules/6.15.8/source'
make: *** [Makefile:89: modules] Error 2</pre>

linuxKernel.packages.linux_lqx.nvidia_dc_565
<pre>   24 | #include "nv-dmabuf.h"
      |          ^~~~~~~~~~~~~
compilation terminated.
make[4]: *** [/nix/store/l0i53xw26ag2q2ixsyqn7wb3dpc86vgk-linux-lqx-6.15.7-dev/lib/modules/6.15.7-lqx1/source/scripts/Makefile.build:203: nvidia/nv-dmabuf.o] Error 1
nvidia/nv-pci.c:25:10: fatal error: nv-pci-types.h: No such file or directory
   25 | #include "nv-pci-types.h"
      |          ^~~~~~~~~~~~~~~~
compilation terminated.
make[4]: *** [/nix/store/l0i53xw26ag2q2ixsyqn7wb3dpc86vgk-linux-lqx-6.15.7-dev/lib/modules/6.15.7-lqx1/source/scripts/Makefile.build:203: nvidia/nv-pci.o] Error 1
nvidia/nv-i2c.c:28:10: fatal error: os-interface.h: No such file or directory
   28 | #include "os-interface.h"
      |          ^~~~~~~~~~~~~~~~
compilation terminated.
make[4]: *** [/nix/store/l0i53xw26ag2q2ixsyqn7wb3dpc86vgk-linux-lqx-6.15.7-dev/lib/modules/6.15.7-lqx1/source/scripts/Makefile.build:203: nvidia/nv-i2c.o] Error 1
make[3]: *** [/nix/store/l0i53xw26ag2q2ixsyqn7wb3dpc86vgk-linux-lqx-6.15.7-dev/lib/modules/6.15.7-lqx1/source/Makefile:2001: .] Error 2
make[2]: *** [/nix/store/l0i53xw26ag2q2ixsyqn7wb3dpc86vgk-linux-lqx-6.15.7-dev/lib/modules/6.15.7-lqx1/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory '/build/NVIDIA-Linux-x86_64-565.57.01/kernel'
make[1]: *** [Makefile:248: __sub-make] Error 2
make[1]: Leaving directory '/nix/store/l0i53xw26ag2q2ixsyqn7wb3dpc86vgk-linux-lqx-6.15.7-dev/lib/modules/6.15.7-lqx1/source'
make: *** [Makefile:89: modules] Error 2</pre>

linuxKernel.packages.linux_xanmod_latest.nvidia_dc_565
<pre>      |          ^~~~~~~~~~~~~~~
compilation terminated.
make[4]: *** [/nix/store/wdcgsdra4pzsalpdygld8fapa7gym1zy-linux-xanmod-6.15.7-dev/lib/modules/6.15.7-xanmod1/source/scripts/Makefile.build:203: nvidia/nv-dmabuf.o] Error 1
nvidia/nv-i2c.c:28:10: fatal error: os-interface.h: No such file or directory
   28 | #include "os-interface.h"
      |          ^~~~~~~~~~~~~~~~
compilation terminated.
make[4]: *** [/nix/store/wdcgsdra4pzsalpdygld8fapa7gym1zy-linux-xanmod-6.15.7-dev/lib/modules/6.15.7-xanmod1/source/scripts/Makefile.build:203: nvidia/nv.o] Error 1
make[4]: *** [/nix/store/wdcgsdra4pzsalpdygld8fapa7gym1zy-linux-xanmod-6.15.7-dev/lib/modules/6.15.7-xanmod1/source/scripts/Makefile.build:203: nvidia/nv-i2c.o] Error 1
nvidia/nv-pci.c:25:10: fatal error: nv-pci-types.h: No such file or directory
   25 | #include "nv-pci-types.h"
      |          ^~~~~~~~~~~~~~~~
compilation terminated.
make[4]: *** [/nix/store/wdcgsdra4pzsalpdygld8fapa7gym1zy-linux-xanmod-6.15.7-dev/lib/modules/6.15.7-xanmod1/source/scripts/Makefile.build:203: nvidia/nv-pci.o] Error 1
make[3]: *** [/nix/store/wdcgsdra4pzsalpdygld8fapa7gym1zy-linux-xanmod-6.15.7-dev/lib/modules/6.15.7-xanmod1/source/Makefile:2008: .] Error 2
make[2]: *** [/nix/store/wdcgsdra4pzsalpdygld8fapa7gym1zy-linux-xanmod-6.15.7-dev/lib/modules/6.15.7-xanmod1/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory '/build/NVIDIA-Linux-x86_64-565.57.01/kernel'
make[1]: *** [Makefile:248: __sub-make] Error 2
make[1]: Leaving directory '/nix/store/wdcgsdra4pzsalpdygld8fapa7gym1zy-linux-xanmod-6.15.7-dev/lib/modules/6.15.7-xanmod1/source'
make: *** [Makefile:89: modules] Error 2</pre>

linuxKernel.packages.linux_zen.nvidia_dc_565
<pre>   25 | #include "nv-pci-types.h"
      |          ^~~~~~~~~~~~~~~~
compilation terminated.
make[4]: *** [/nix/store/drrj5f3mb5ffiap3ycgjhy302gddriyb-linux-zen-6.15.7-dev/lib/modules/6.15.7-zen1/source/scripts/Makefile.build:203: nvidia/nv-pci.o] Error 1
nvidia/nv-dmabuf.c:24:10: fatal error: nv-dmabuf.h: No such file or directory
   24 | #include "nv-dmabuf.h"
      |          ^~~~~~~~~~~~~
compilation terminated.
make[4]: *** [/nix/store/drrj5f3mb5ffiap3ycgjhy302gddriyb-linux-zen-6.15.7-dev/lib/modules/6.15.7-zen1/source/scripts/Makefile.build:203: nvidia/nv-dmabuf.o] Error 1
nvidia/nv-i2c.c:28:10: fatal error: os-interface.h: No such file or directory
   28 | #include "os-interface.h"
      |          ^~~~~~~~~~~~~~~~
compilation terminated.
make[4]: *** [/nix/store/drrj5f3mb5ffiap3ycgjhy302gddriyb-linux-zen-6.15.7-dev/lib/modules/6.15.7-zen1/source/scripts/Makefile.build:203: nvidia/nv-i2c.o] Error 1
make[3]: *** [/nix/store/drrj5f3mb5ffiap3ycgjhy302gddriyb-linux-zen-6.15.7-dev/lib/modules/6.15.7-zen1/source/Makefile:2001: .] Error 2
make[2]: *** [/nix/store/drrj5f3mb5ffiap3ycgjhy302gddriyb-linux-zen-6.15.7-dev/lib/modules/6.15.7-zen1/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory '/build/NVIDIA-Linux-x86_64-565.57.01/kernel'
make[1]: *** [Makefile:248: __sub-make] Error 2
make[1]: Leaving directory '/nix/store/drrj5f3mb5ffiap3ycgjhy302gddriyb-linux-zen-6.15.7-dev/lib/modules/6.15.7-zen1/source'
make: *** [Makefile:89: modules] Error 2</pre>
