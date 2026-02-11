From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux/hardened/patches/6.12: v6.12.66-hardened1 -> v6.12.69-hardened1
Date: Wed, 11 Feb 2026 15:54:20 +0000
Message-ID: <489392.c3885342883@nixpkgs.nixlore.dev>
In-Reply-To: <489392@nixpkgs.nixlore.dev>
References: <489392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489392#issuecomment-3885342883
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 489392`
Commit: [`0d75ec717aa566eeaf61588aea4ec1bca276133d`](https://github.com/NixOS/nixpkgs/commit/0d75ec717aa566eeaf61588aea4ec1bca276133d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0d75ec717aa566eeaf61588aea4ec1bca276133d..pull/489392/head))
Merge: [`f3ef725ccd5762f6540879be61b0c5e54059513c`](https://github.com/NixOS/nixpkgs/commit/f3ef725ccd5762f6540879be61b0c5e54059513c)

Logs: https://github.com/mio-19/nixpkgs-review-gha/actions/runs/21904657025

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- linuxKernel.packages.linux_6_12_hardened.broadcom_sta
- linuxKernel.packages.linux_hardened.broadcom_sta

  :x: 2 packages failed to build:

- linuxKernel.packages.linux_hardened.mba6x_bl (linuxKernel.packages.linux_6_12_hardened.mba6x_bl)
- linuxKernel.packages.linux_hardened.mbp2018-bridge-drv (linuxKernel.packages.linux_6_12_hardened.mbp2018-bridge-drv)

  :white_check_mark: 132 packages built:

- linuxKernel.kernels.linux_hardened (linuxKernel.kernels.linux_6_12_hardened, linuxKernel.packages.linux_6_12_hardened.kernel, linuxKernel.packages.linux_hardened.kernel)
- linuxKernel.kernels.linux_hardened.dev (linuxKernel.kernels.linux_6_12_hardened.dev, linuxKernel.packages.linux_6_12_hardened.kernel.dev, linuxKernel.packages.linux_hardened.kernel.dev)
- linuxKernel.kernels.linux_hardened.modules (linuxKernel.kernels.linux_6_12_hardened.modules, linuxKernel.packages.linux_6_12_hardened.kernel.modules, linuxKernel.packages.linux_hardened.kernel.modules)
- linuxKernel.packages.linux_hardened.acer-wmi-battery (linuxKernel.packages.linux_6_12_hardened.acer-wmi-battery)
- linuxKernel.packages.linux_hardened.acpi_call (linuxKernel.packages.linux_6_12_hardened.acpi_call)
- linuxKernel.packages.linux_hardened.ajantv2 (linuxKernel.packages.linux_6_12_hardened.ajantv2)
- linuxKernel.packages.linux_hardened.akvcam (linuxKernel.packages.linux_6_12_hardened.akvcam)
- linuxKernel.packages.linux_hardened.amdgpu-i2c (linuxKernel.packages.linux_6_12_hardened.amdgpu-i2c)
- linuxKernel.packages.linux_hardened.amneziawg (linuxKernel.packages.linux_6_12_hardened.amneziawg)
- linuxKernel.packages.linux_hardened.apfs (linuxKernel.packages.linux_6_12_hardened.apfs)
- linuxKernel.packages.linux_hardened.asus-ec-sensors (linuxKernel.packages.linux_6_12_hardened.asus-ec-sensors)
- linuxKernel.packages.linux_hardened.batman_adv (linuxKernel.packages.linux_6_12_hardened.batman_adv)
- linuxKernel.packages.linux_hardened.bbswitch (linuxKernel.packages.linux_6_12_hardened.bbswitch)
- linuxKernel.packages.linux_hardened.ch9344 (linuxKernel.packages.linux_6_12_hardened.ch9344)
- linuxKernel.packages.linux_hardened.chipsec (linuxKernel.packages.linux_6_12_hardened.chipsec)
- linuxKernel.packages.linux_hardened.chipsec.dist (linuxKernel.packages.linux_6_12_hardened.chipsec.dist)
- linuxKernel.packages.linux_hardened.corefreq (linuxKernel.packages.linux_6_12_hardened.corefreq)
- linuxKernel.packages.linux_hardened.cpupower (linuxKernel.packages.linux_6_12_hardened.cpupower)
- linuxKernel.packages.linux_hardened.cryptodev (linuxKernel.packages.linux_6_12_hardened.cryptodev)
- linuxKernel.packages.linux_hardened.ddcci-driver (linuxKernel.packages.linux_6_12_hardened.ddcci-driver)
- linuxKernel.packages.linux_hardened.dddvb (linuxKernel.packages.linux_6_12_hardened.dddvb)
- linuxKernel.packages.linux_hardened.decklink (linuxKernel.packages.linux_6_12_hardened.decklink)
- linuxKernel.packages.linux_hardened.digimend (linuxKernel.packages.linux_6_12_hardened.digimend)
- linuxKernel.packages.linux_hardened.dpdk-kmods (linuxKernel.packages.linux_6_12_hardened.dpdk-kmods)
- linuxKernel.packages.linux_hardened.drbd (linuxKernel.packages.linux_6_12_hardened.drbd)
- linuxKernel.packages.linux_hardened.ecapture (linuxKernel.packages.linux_6_12_hardened.ecapture)
- linuxKernel.packages.linux_hardened.ena (linuxKernel.packages.linux_6_12_hardened.ena)
- linuxKernel.packages.linux_hardened.evdi (linuxKernel.packages.linux_6_12_hardened.evdi)
- linuxKernel.packages.linux_hardened.facetimehd (linuxKernel.packages.linux_6_12_hardened.facetimehd)
- linuxKernel.packages.linux_hardened.fanout (linuxKernel.packages.linux_6_12_hardened.fanout)
- linuxKernel.packages.linux_hardened.framework-laptop-kmod (linuxKernel.packages.linux_6_12_hardened.framework-laptop-kmod)
- linuxKernel.packages.linux_hardened.fwts-efi-runtime (linuxKernel.packages.linux_6_12_hardened.fwts-efi-runtime)
- linuxKernel.packages.linux_hardened.gasket (linuxKernel.packages.linux_6_12_hardened.gasket)
- linuxKernel.packages.linux_hardened.gcadapter-oc-kmod (linuxKernel.packages.linux_6_12_hardened.gcadapter-oc-kmod)
- linuxKernel.packages.linux_hardened.hid-fanatecff (linuxKernel.packages.linux_6_12_hardened.hid-fanatecff)
- linuxKernel.packages.linux_hardened.hid-ite8291r3 (linuxKernel.packages.linux_6_12_hardened.hid-ite8291r3)
- linuxKernel.packages.linux_hardened.hid-t150 (linuxKernel.packages.linux_6_12_hardened.hid-t150)
- linuxKernel.packages.linux_hardened.hid-tmff2 (linuxKernel.packages.linux_6_12_hardened.hid-tmff2)
- linuxKernel.packages.linux_hardened.hpuefi-mod (linuxKernel.packages.linux_6_12_hardened.hpuefi-mod)
- linuxKernel.packages.linux_hardened.ipu6-drivers (linuxKernel.packages.linux_6_12_hardened.ipu6-drivers)
- linuxKernel.packages.linux_hardened.it87 (linuxKernel.packages.linux_6_12_hardened.it87)
- linuxKernel.packages.linux_hardened.jool (linuxKernel.packages.linux_6_12_hardened.jool)
- linuxKernel.packages.linux_hardened.kvmfr (linuxKernel.packages.linux_6_12_hardened.kvmfr)
- linuxKernel.packages.linux_hardened.lenovo-legion-module (linuxKernel.packages.linux_6_12_hardened.lenovo-legion-module)
- linuxKernel.packages.linux_hardened.linux-gpib (linuxKernel.packages.linux_6_12_hardened.linux-gpib)
- linuxKernel.packages.linux_hardened.liquidtux (linuxKernel.packages.linux_6_12_hardened.liquidtux)
- linuxKernel.packages.linux_hardened.lkrg (linuxKernel.packages.linux_6_12_hardened.lkrg)
- linuxKernel.packages.linux_hardened.lttng-modules (linuxKernel.packages.linux_6_12_hardened.lttng-modules)
- linuxKernel.packages.linux_hardened.mdio-netlink (linuxKernel.packages.linux_6_12_hardened.mdio-netlink)
- linuxKernel.packages.linux_hardened.msi-ec (linuxKernel.packages.linux_6_12_hardened.msi-ec)
- linuxKernel.packages.linux_hardened.mstflint_access (linuxKernel.packages.linux_6_12_hardened.mstflint_access)
- linuxKernel.packages.linux_hardened.mwprocapture (linuxKernel.packages.linux_6_12_hardened.mwprocapture)
- linuxKernel.packages.linux_hardened.nct6687d (linuxKernel.packages.linux_6_12_hardened.nct6687d)
- linuxKernel.packages.linux_hardened.netatop (linuxKernel.packages.linux_6_12_hardened.netatop)
- linuxKernel.packages.linux_hardened.new-lg4ff (linuxKernel.packages.linux_6_12_hardened.new-lg4ff)
- linuxKernel.packages.linux_hardened.nullfs (linuxKernel.packages.linux_6_12_hardened.nullfs)
- linuxKernel.packages.linux_hardened.nvidia_x11 (linuxKernel.packages.linux_6_12_hardened.nvidia_x11, linuxKernel.packages.linux_hardened.nvidia_x11_production)
- linuxKernel.packages.linux_hardened.nvidia_x11.bin (linuxKernel.packages.linux_6_12_hardened.nvidia_x11.bin, linuxKernel.packages.linux_hardened.nvidia_x11_production.bin)
- linuxKernel.packages.linux_hardened.nvidia_x11.firmware (linuxKernel.packages.linux_6_12_hardened.nvidia_x11.firmware, linuxKernel.packages.linux_hardened.nvidia_x11_production.firmware)
- linuxKernel.packages.linux_hardened.nvidia_x11.lib32 (linuxKernel.packages.linux_6_12_hardened.nvidia_x11.lib32, linuxKernel.packages.linux_hardened.nvidia_x11_production.lib32)
- linuxKernel.packages.linux_hardened.nvidia_x11_beta (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_beta, linuxKernel.packages.linux_hardened.nvidia_x11_latest)
- linuxKernel.packages.linux_hardened.nvidia_x11_beta.bin (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_beta.bin, linuxKernel.packages.linux_hardened.nvidia_x11_latest.bin)
- linuxKernel.packages.linux_hardened.nvidia_x11_beta.firmware (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_beta.firmware, linuxKernel.packages.linux_hardened.nvidia_x11_latest.firmware)
- linuxKernel.packages.linux_hardened.nvidia_x11_beta.lib32 (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_beta.lib32, linuxKernel.packages.linux_hardened.nvidia_x11_latest.lib32)
- linuxKernel.packages.linux_hardened.nvidia_x11_beta_open (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_beta_open, linuxKernel.packages.linux_hardened.nvidia_x11_latest_open)
- linuxKernel.packages.linux_hardened.nvidia_x11_legacy535 (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_legacy535)
- linuxKernel.packages.linux_hardened.nvidia_x11_legacy535.bin (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_legacy535.bin)
- linuxKernel.packages.linux_hardened.nvidia_x11_legacy535.firmware (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_legacy535.firmware)
- linuxKernel.packages.linux_hardened.nvidia_x11_legacy535.lib32 (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_legacy535.lib32)
- linuxKernel.packages.linux_hardened.nvidia_x11_stable_open (linuxKernel.packages.linux_hardened.nvidia_x11_production_open)
- linuxKernel.packages.linux_hardened.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_vulkan_beta)
- linuxKernel.packages.linux_hardened.nvidia_x11_vulkan_beta.bin (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_vulkan_beta.bin)
- linuxKernel.packages.linux_hardened.nvidia_x11_vulkan_beta.firmware (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_vulkan_beta.firmware)
- linuxKernel.packages.linux_hardened.nvidia_x11_vulkan_beta.lib32 (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_vulkan_beta.lib32)
- linuxKernel.packages.linux_hardened.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_vulkan_beta_open)
- linuxKernel.packages.linux_hardened.nxp-pn5xx (linuxKernel.packages.linux_6_12_hardened.nxp-pn5xx)
- linuxKernel.packages.linux_hardened.openrazer (linuxKernel.packages.linux_6_12_hardened.openrazer)
- linuxKernel.packages.linux_hardened.opensnitch-ebpf (linuxKernel.packages.linux_6_12_hardened.opensnitch-ebpf)
- linuxKernel.packages.linux_hardened.qc71_laptop (linuxKernel.packages.linux_6_12_hardened.qc71_laptop)
- linuxKernel.packages.linux_hardened.r8125 (linuxKernel.packages.linux_6_12_hardened.r8125)
- linuxKernel.packages.linux_hardened.r8168 (linuxKernel.packages.linux_6_12_hardened.r8168)
- linuxKernel.packages.linux_hardened.rr-zen_workaround (linuxKernel.packages.linux_6_12_hardened.rr-zen_workaround)
- linuxKernel.packages.linux_hardened.rtl8188eus-aircrack (linuxKernel.packages.linux_6_12_hardened.rtl8188eus-aircrack)
- linuxKernel.packages.linux_hardened.rtl8189es (linuxKernel.packages.linux_6_12_hardened.rtl8189es)
- linuxKernel.packages.linux_hardened.rtl8189fs (linuxKernel.packages.linux_6_12_hardened.rtl8189fs)
- linuxKernel.packages.linux_hardened.rtl8192eu (linuxKernel.packages.linux_6_12_hardened.rtl8192eu)
- linuxKernel.packages.linux_hardened.rtl8723ds (linuxKernel.packages.linux_6_12_hardened.rtl8723ds)
- linuxKernel.packages.linux_hardened.rtl8812au (linuxKernel.packages.linux_6_12_hardened.rtl8812au)
- linuxKernel.packages.linux_hardened.rtl8814au (linuxKernel.packages.linux_6_12_hardened.rtl8814au)
- linuxKernel.packages.linux_hardened.rtl8821au (linuxKernel.packages.linux_6_12_hardened.rtl8821au)
- linuxKernel.packages.linux_hardened.rtl8821ce (linuxKernel.packages.linux_6_12_hardened.rtl8821ce)
- linuxKernel.packages.linux_hardened.rtl8821cu (linuxKernel.packages.linux_6_12_hardened.rtl8821cu)
- linuxKernel.packages.linux_hardened.rtl8852au (linuxKernel.packages.linux_6_12_hardened.rtl8852au)
- linuxKernel.packages.linux_hardened.rtl8852bu (linuxKernel.packages.linux_6_12_hardened.rtl8852bu)
- linuxKernel.packages.linux_hardened.rtl88x2bu (linuxKernel.packages.linux_6_12_hardened.rtl88x2bu)
- linuxKernel.packages.linux_hardened.rtl88xxau-aircrack (linuxKernel.packages.linux_6_12_hardened.rtl88xxau-aircrack)
- linuxKernel.packages.linux_hardened.rtw88 (linuxKernel.packages.linux_6_12_hardened.rtw88)
- linuxKernel.packages.linux_hardened.ryzen-smu (linuxKernel.packages.linux_6_12_hardened.ryzen-smu)
- linuxKernel.packages.linux_hardened.sheep-net (linuxKernel.packages.linux_6_12_hardened.sheep-net)
- linuxKernel.packages.linux_hardened.shufflecake (linuxKernel.packages.linux_6_12_hardened.shufflecake)
- linuxKernel.packages.linux_hardened.shufflecake.bin (linuxKernel.packages.linux_6_12_hardened.shufflecake.bin)
- linuxKernel.packages.linux_hardened.system76 (linuxKernel.packages.linux_6_12_hardened.system76)
- linuxKernel.packages.linux_hardened.system76-acpi (linuxKernel.packages.linux_6_12_hardened.system76-acpi)
- linuxKernel.packages.linux_hardened.system76-io (linuxKernel.packages.linux_6_12_hardened.system76-io)
- linuxKernel.packages.linux_hardened.systemtap (linuxKernel.packages.linux_6_12_hardened.systemtap)
- linuxKernel.packages.linux_hardened.tbs (linuxKernel.packages.linux_6_12_hardened.tbs)
- linuxKernel.packages.linux_hardened.tp_smapi (linuxKernel.packages.linux_6_12_hardened.tp_smapi)
- linuxKernel.packages.linux_hardened.trelay (linuxKernel.packages.linux_6_12_hardened.trelay)
- linuxKernel.packages.linux_hardened.tsme-test (linuxKernel.packages.linux_6_12_hardened.tsme-test)
- linuxKernel.packages.linux_hardened.tt-kmd (linuxKernel.packages.linux_6_12_hardened.tt-kmd)
- linuxKernel.packages.linux_hardened.tuxedo-drivers (linuxKernel.packages.linux_6_12_hardened.tuxedo-drivers)
- linuxKernel.packages.linux_hardened.universal-pidff (linuxKernel.packages.linux_6_12_hardened.universal-pidff)
- linuxKernel.packages.linux_hardened.usbip (linuxKernel.packages.linux_6_12_hardened.usbip)
- linuxKernel.packages.linux_hardened.v4l2loopback (linuxKernel.packages.linux_6_12_hardened.v4l2loopback)
- linuxKernel.packages.linux_hardened.v4l2loopback.bin (linuxKernel.packages.linux_6_12_hardened.v4l2loopback.bin)
- linuxKernel.packages.linux_hardened.v86d (linuxKernel.packages.linux_6_12_hardened.v86d)
- linuxKernel.packages.linux_hardened.veikk-linux-driver (linuxKernel.packages.linux_6_12_hardened.veikk-linux-driver)
- linuxKernel.packages.linux_hardened.vendor-reset (linuxKernel.packages.linux_6_12_hardened.vendor-reset)
- linuxKernel.packages.linux_hardened.vhba (linuxKernel.packages.linux_6_12_hardened.vhba)
- linuxKernel.packages.linux_hardened.virtio_vmmci (linuxKernel.packages.linux_6_12_hardened.virtio_vmmci)
- linuxKernel.packages.linux_hardened.virtualbox (linuxKernel.packages.linux_6_12_hardened.virtualbox)
- linuxKernel.packages.linux_hardened.virtualboxGuestAdditions (linuxKernel.packages.linux_6_12_hardened.virtualboxGuestAdditions)
- linuxKernel.packages.linux_hardened.vmm_clock (linuxKernel.packages.linux_6_12_hardened.vmm_clock)
- linuxKernel.packages.linux_hardened.vmware (linuxKernel.packages.linux_6_12_hardened.vmware)
- linuxKernel.packages.linux_hardened.xone (linuxKernel.packages.linux_6_12_hardened.xone)
- linuxKernel.packages.linux_hardened.xpad-noone (linuxKernel.packages.linux_6_12_hardened.xpad-noone)
- linuxKernel.packages.linux_hardened.xpadneo (linuxKernel.packages.linux_6_12_hardened.xpadneo)
- linuxKernel.packages.linux_hardened.yt6801 (linuxKernel.packages.linux_6_12_hardened.yt6801)
- linuxKernel.packages.linux_hardened.zenergy (linuxKernel.packages.linux_6_12_hardened.zenergy)
- linuxKernel.packages.linux_hardened.zenpower (linuxKernel.packages.linux_6_12_hardened.zenpower)
- linuxKernel.packages.linux_hardened.zfs_2_3 (linuxKernel.packages.linux_6_12_hardened.zfs_2_3)
- linuxKernel.packages.linux_hardened.zfs_2_4 (linuxKernel.packages.linux_6_12_hardened.zfs_2_4, linuxKernel.packages.linux_hardened.zfs_unstable)

---

Error logs: `x86_64-linux`

linuxKernel.packages.linux_hardened.mba6x_bl
<pre>make[1]: Entering directory &#x27;/nix/store/vv9llc2a28sgwc6iykwr7dwslcxj9rlh-linux-hardened-6.12.69-dev/lib/modules/6.12.69-hardened1/build&#x27;
  CC [M]  /build/source/mba6x_bl.o
/build/source/mba6x_bl.c: In function &#x27;platform_probe&#x27;:
/build/source/mba6x_bl.c:325:9: error: implicit declaration of function &#x27;acpi_video_set_dmi_backlight_type&#x27;; did you mean &#x27;acpi_video_get_backlight_type&#x27;? [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
  325 |         acpi_video_set_dmi_backlight_type(acpi_backlight_vendor);
      |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |         acpi_video_get_backlight_type
/build/source/mba6x_bl.c: At top level:
/build/source/mba6x_bl.c:361:27: error: initialization of &#x27;void (*)(struct platform_device *)&#x27; from incompatible pointer type &#x27;int (*)(struct platform_device *)&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
  361 |         .remove         = platform_remove,
      |                           ^~~~~~~~~~~~~~~
/build/source/mba6x_bl.c:361:27: note: (near initialization for &#x27;drv.&lt;anonymous&gt;.remove&#x27;)
/build/source/mba6x_bl.c:334:12: note: &#x27;platform_remove&#x27; declared here
  334 | static int platform_remove(struct platform_device *dev)
      |            ^~~~~~~~~~~~~~~
make[3]: *** [/nix/store/vv9llc2a28sgwc6iykwr7dwslcxj9rlh-linux-hardened-6.12.69-dev/lib/modules/6.12.69-hardened1/source/scripts/Makefile.build:229: /build/source/mba6x_bl.o] Error 1
make[2]: *** [/nix/store/vv9llc2a28sgwc6iykwr7dwslcxj9rlh-linux-hardened-6.12.69-dev/lib/modules/6.12.69-hardened1/source/Makefile:1945: /build/source] Error 2
make[1]: *** [/nix/store/vv9llc2a28sgwc6iykwr7dwslcxj9rlh-linux-hardened-6.12.69-dev/lib/modules/6.12.69-hardened1/source/Makefile:224: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/vv9llc2a28sgwc6iykwr7dwslcxj9rlh-linux-hardened-6.12.69-dev/lib/modules/6.12.69-hardened1/build&#x27;
make: *** [Makefile:8: all] Error 2</pre>

linuxKernel.packages.linux_hardened.mbp2018-bridge-drv
<pre>      |                      struct module *
/build/source/pci.c:393:30: note: in expansion of macro &#x27;THIS_MODULE&#x27;
  393 |     bce_class = class_create(THIS_MODULE, &quot;bce&quot;);
      |                              ^~~~~~~~~~~
In file included from /nix/store/vv9llc2a28sgwc6iykwr7dwslcxj9rlh-linux-hardened-6.12.69-dev/lib/modules/6.12.69-hardened1/source/include/linux/device.h:30,
                 from /nix/store/vv9llc2a28sgwc6iykwr7dwslcxj9rlh-linux-hardened-6.12.69-dev/lib/modules/6.12.69-hardened1/source/include/linux/pci.h:37:
/nix/store/vv9llc2a28sgwc6iykwr7dwslcxj9rlh-linux-hardened-6.12.69-dev/lib/modules/6.12.69-hardened1/source/include/linux/device/class.h:228:54: note: expected &#x27;const char *&#x27; but argument is of type &#x27;struct module *&#x27;
  228 | struct class * __must_check class_create(const char *name);
      |                                          ~~~~~~~~~~~~^~~~
/build/source/pci.c:393:17: error: too many arguments to function &#x27;class_create&#x27;; expected 1, have 2
  393 |     bce_class = class_create(THIS_MODULE, &quot;bce&quot;);
      |                 ^~~~~~~~~~~~              ~~~~~
/nix/store/vv9llc2a28sgwc6iykwr7dwslcxj9rlh-linux-hardened-6.12.69-dev/lib/modules/6.12.69-hardened1/source/include/linux/device/class.h:228:29: note: declared here
  228 | struct class * __must_check class_create(const char *name);
      |                             ^~~~~~~~~~~~
make[2]: *** [/nix/store/vv9llc2a28sgwc6iykwr7dwslcxj9rlh-linux-hardened-6.12.69-dev/lib/modules/6.12.69-hardened1/source/scripts/Makefile.build:229: /build/source/pci.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [/nix/store/vv9llc2a28sgwc6iykwr7dwslcxj9rlh-linux-hardened-6.12.69-dev/lib/modules/6.12.69-hardened1/source/Makefile:1945: /build/source] Error 2
make: *** [/nix/store/vv9llc2a28sgwc6iykwr7dwslcxj9rlh-linux-hardened-6.12.69-dev/lib/modules/6.12.69-hardened1/source/Makefile:224: __sub-make] Error 2
make: Leaving directory &#x27;/nix/store/vv9llc2a28sgwc6iykwr7dwslcxj9rlh-linux-hardened-6.12.69-dev/lib/modules/6.12.69-hardened1/build&#x27;</pre>

---
### `aarch64-linux`

  :x: 10 packages failed to build:

- linuxKernel.packages.linux_hardened.acer-wmi-battery (linuxKernel.packages.linux_6_12_hardened.acer-wmi-battery)
- linuxKernel.packages.linux_hardened.decklink (linuxKernel.packages.linux_6_12_hardened.decklink)
- linuxKernel.packages.linux_hardened.mba6x_bl (linuxKernel.packages.linux_6_12_hardened.mba6x_bl)
- linuxKernel.packages.linux_hardened.mbp2018-bridge-drv (linuxKernel.packages.linux_6_12_hardened.mbp2018-bridge-drv)
- linuxKernel.packages.linux_hardened.mwprocapture (linuxKernel.packages.linux_6_12_hardened.mwprocapture)
- linuxKernel.packages.linux_hardened.nvidia_x11_legacy535 (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_legacy535)
- linuxKernel.packages.linux_hardened.nvidia_x11_legacy535.bin (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_legacy535.bin)
- linuxKernel.packages.linux_hardened.nvidia_x11_legacy535.firmware (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_legacy535.firmware)
- linuxKernel.packages.linux_hardened.tbs (linuxKernel.packages.linux_6_12_hardened.tbs)
- linuxKernel.packages.linux_hardened.tsme-test (linuxKernel.packages.linux_6_12_hardened.tsme-test)

  :white_check_mark: 87 packages built:

- linuxKernel.kernels.linux_hardened (linuxKernel.kernels.linux_6_12_hardened, linuxKernel.packages.linux_6_12_hardened.kernel, linuxKernel.packages.linux_hardened.kernel)
- linuxKernel.kernels.linux_hardened.dev (linuxKernel.kernels.linux_6_12_hardened.dev, linuxKernel.packages.linux_6_12_hardened.kernel.dev, linuxKernel.packages.linux_hardened.kernel.dev)
- linuxKernel.kernels.linux_hardened.modules (linuxKernel.kernels.linux_6_12_hardened.modules, linuxKernel.packages.linux_6_12_hardened.kernel.modules, linuxKernel.packages.linux_hardened.kernel.modules)
- linuxKernel.packages.linux_hardened.acpi_call (linuxKernel.packages.linux_6_12_hardened.acpi_call)
- linuxKernel.packages.linux_hardened.ajantv2 (linuxKernel.packages.linux_6_12_hardened.ajantv2)
- linuxKernel.packages.linux_hardened.akvcam (linuxKernel.packages.linux_6_12_hardened.akvcam)
- linuxKernel.packages.linux_hardened.amdgpu-i2c (linuxKernel.packages.linux_6_12_hardened.amdgpu-i2c)
- linuxKernel.packages.linux_hardened.amneziawg (linuxKernel.packages.linux_6_12_hardened.amneziawg)
- linuxKernel.packages.linux_hardened.apfs (linuxKernel.packages.linux_6_12_hardened.apfs)
- linuxKernel.packages.linux_hardened.batman_adv (linuxKernel.packages.linux_6_12_hardened.batman_adv)
- linuxKernel.packages.linux_hardened.ch9344 (linuxKernel.packages.linux_6_12_hardened.ch9344)
- linuxKernel.packages.linux_hardened.corefreq (linuxKernel.packages.linux_6_12_hardened.corefreq)
- linuxKernel.packages.linux_hardened.cpupower (linuxKernel.packages.linux_6_12_hardened.cpupower)
- linuxKernel.packages.linux_hardened.cryptodev (linuxKernel.packages.linux_6_12_hardened.cryptodev)
- linuxKernel.packages.linux_hardened.ddcci-driver (linuxKernel.packages.linux_6_12_hardened.ddcci-driver)
- linuxKernel.packages.linux_hardened.dddvb (linuxKernel.packages.linux_6_12_hardened.dddvb)
- linuxKernel.packages.linux_hardened.digimend (linuxKernel.packages.linux_6_12_hardened.digimend)
- linuxKernel.packages.linux_hardened.dpdk-kmods (linuxKernel.packages.linux_6_12_hardened.dpdk-kmods)
- linuxKernel.packages.linux_hardened.drbd (linuxKernel.packages.linux_6_12_hardened.drbd)
- linuxKernel.packages.linux_hardened.ecapture (linuxKernel.packages.linux_6_12_hardened.ecapture)
- linuxKernel.packages.linux_hardened.ena (linuxKernel.packages.linux_6_12_hardened.ena)
- linuxKernel.packages.linux_hardened.evdi (linuxKernel.packages.linux_6_12_hardened.evdi)
- linuxKernel.packages.linux_hardened.fanout (linuxKernel.packages.linux_6_12_hardened.fanout)
- linuxKernel.packages.linux_hardened.framework-laptop-kmod (linuxKernel.packages.linux_6_12_hardened.framework-laptop-kmod)
- linuxKernel.packages.linux_hardened.fwts-efi-runtime (linuxKernel.packages.linux_6_12_hardened.fwts-efi-runtime)
- linuxKernel.packages.linux_hardened.gasket (linuxKernel.packages.linux_6_12_hardened.gasket)
- linuxKernel.packages.linux_hardened.gcadapter-oc-kmod (linuxKernel.packages.linux_6_12_hardened.gcadapter-oc-kmod)
- linuxKernel.packages.linux_hardened.hid-fanatecff (linuxKernel.packages.linux_6_12_hardened.hid-fanatecff)
- linuxKernel.packages.linux_hardened.hid-ite8291r3 (linuxKernel.packages.linux_6_12_hardened.hid-ite8291r3)
- linuxKernel.packages.linux_hardened.hid-t150 (linuxKernel.packages.linux_6_12_hardened.hid-t150)
- linuxKernel.packages.linux_hardened.hid-tmff2 (linuxKernel.packages.linux_6_12_hardened.hid-tmff2)
- linuxKernel.packages.linux_hardened.jool (linuxKernel.packages.linux_6_12_hardened.jool)
- linuxKernel.packages.linux_hardened.linux-gpib (linuxKernel.packages.linux_6_12_hardened.linux-gpib)
- linuxKernel.packages.linux_hardened.lkrg (linuxKernel.packages.linux_6_12_hardened.lkrg)
- linuxKernel.packages.linux_hardened.lttng-modules (linuxKernel.packages.linux_6_12_hardened.lttng-modules)
- linuxKernel.packages.linux_hardened.mdio-netlink (linuxKernel.packages.linux_6_12_hardened.mdio-netlink)
- linuxKernel.packages.linux_hardened.msi-ec (linuxKernel.packages.linux_6_12_hardened.msi-ec)
- linuxKernel.packages.linux_hardened.mstflint_access (linuxKernel.packages.linux_6_12_hardened.mstflint_access)
- linuxKernel.packages.linux_hardened.nct6687d (linuxKernel.packages.linux_6_12_hardened.nct6687d)
- linuxKernel.packages.linux_hardened.netatop (linuxKernel.packages.linux_6_12_hardened.netatop)
- linuxKernel.packages.linux_hardened.nullfs (linuxKernel.packages.linux_6_12_hardened.nullfs)
- linuxKernel.packages.linux_hardened.nvidia_x11 (linuxKernel.packages.linux_6_12_hardened.nvidia_x11, linuxKernel.packages.linux_hardened.nvidia_x11_production)
- linuxKernel.packages.linux_hardened.nvidia_x11.bin (linuxKernel.packages.linux_6_12_hardened.nvidia_x11.bin, linuxKernel.packages.linux_hardened.nvidia_x11_production.bin)
- linuxKernel.packages.linux_hardened.nvidia_x11.firmware (linuxKernel.packages.linux_6_12_hardened.nvidia_x11.firmware, linuxKernel.packages.linux_hardened.nvidia_x11_production.firmware)
- linuxKernel.packages.linux_hardened.nvidia_x11_beta (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_beta, linuxKernel.packages.linux_hardened.nvidia_x11_latest)
- linuxKernel.packages.linux_hardened.nvidia_x11_beta.bin (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_beta.bin, linuxKernel.packages.linux_hardened.nvidia_x11_latest.bin)
- linuxKernel.packages.linux_hardened.nvidia_x11_beta.firmware (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_beta.firmware, linuxKernel.packages.linux_hardened.nvidia_x11_latest.firmware)
- linuxKernel.packages.linux_hardened.nvidia_x11_beta_open (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_beta_open, linuxKernel.packages.linux_hardened.nvidia_x11_latest_open)
- linuxKernel.packages.linux_hardened.nvidia_x11_stable_open (linuxKernel.packages.linux_hardened.nvidia_x11_production_open)
- linuxKernel.packages.linux_hardened.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_vulkan_beta_open)
- linuxKernel.packages.linux_hardened.nxp-pn5xx (linuxKernel.packages.linux_6_12_hardened.nxp-pn5xx)
- linuxKernel.packages.linux_hardened.openrazer (linuxKernel.packages.linux_6_12_hardened.openrazer)
- linuxKernel.packages.linux_hardened.opensnitch-ebpf (linuxKernel.packages.linux_6_12_hardened.opensnitch-ebpf)
- linuxKernel.packages.linux_hardened.r8125 (linuxKernel.packages.linux_6_12_hardened.r8125)
- linuxKernel.packages.linux_hardened.r8168 (linuxKernel.packages.linux_6_12_hardened.r8168)
- linuxKernel.packages.linux_hardened.rtl8188eus-aircrack (linuxKernel.packages.linux_6_12_hardened.rtl8188eus-aircrack)
- linuxKernel.packages.linux_hardened.rtl8189es (linuxKernel.packages.linux_6_12_hardened.rtl8189es)
- linuxKernel.packages.linux_hardened.rtl8189fs (linuxKernel.packages.linux_6_12_hardened.rtl8189fs)
- linuxKernel.packages.linux_hardened.rtl8723ds (linuxKernel.packages.linux_6_12_hardened.rtl8723ds)
- linuxKernel.packages.linux_hardened.rtl8812au (linuxKernel.packages.linux_6_12_hardened.rtl8812au)
- linuxKernel.packages.linux_hardened.rtl8814au (linuxKernel.packages.linux_6_12_hardened.rtl8814au)
- linuxKernel.packages.linux_hardened.rtl8821au (linuxKernel.packages.linux_6_12_hardened.rtl8821au)
- linuxKernel.packages.linux_hardened.rtl8821cu (linuxKernel.packages.linux_6_12_hardened.rtl8821cu)
- linuxKernel.packages.linux_hardened.rtl88x2bu (linuxKernel.packages.linux_6_12_hardened.rtl88x2bu)
- linuxKernel.packages.linux_hardened.rtl88xxau-aircrack (linuxKernel.packages.linux_6_12_hardened.rtl88xxau-aircrack)
- linuxKernel.packages.linux_hardened.rtw88 (linuxKernel.packages.linux_6_12_hardened.rtw88)
- linuxKernel.packages.linux_hardened.sheep-net (linuxKernel.packages.linux_6_12_hardened.sheep-net)
- linuxKernel.packages.linux_hardened.shufflecake (linuxKernel.packages.linux_6_12_hardened.shufflecake)
- linuxKernel.packages.linux_hardened.shufflecake.bin (linuxKernel.packages.linux_6_12_hardened.shufflecake.bin)
- linuxKernel.packages.linux_hardened.system76-io (linuxKernel.packages.linux_6_12_hardened.system76-io)
- linuxKernel.packages.linux_hardened.systemtap (linuxKernel.packages.linux_6_12_hardened.systemtap)
- linuxKernel.packages.linux_hardened.trelay (linuxKernel.packages.linux_6_12_hardened.trelay)
- linuxKernel.packages.linux_hardened.tt-kmd (linuxKernel.packages.linux_6_12_hardened.tt-kmd)
- linuxKernel.packages.linux_hardened.universal-pidff (linuxKernel.packages.linux_6_12_hardened.universal-pidff)
- linuxKernel.packages.linux_hardened.usbip (linuxKernel.packages.linux_6_12_hardened.usbip)
- linuxKernel.packages.linux_hardened.v4l2loopback (linuxKernel.packages.linux_6_12_hardened.v4l2loopback)
- linuxKernel.packages.linux_hardened.v4l2loopback.bin (linuxKernel.packages.linux_6_12_hardened.v4l2loopback.bin)
- linuxKernel.packages.linux_hardened.veikk-linux-driver (linuxKernel.packages.linux_6_12_hardened.veikk-linux-driver)
- linuxKernel.packages.linux_hardened.vhba (linuxKernel.packages.linux_6_12_hardened.vhba)
- linuxKernel.packages.linux_hardened.virtio_vmmci (linuxKernel.packages.linux_6_12_hardened.virtio_vmmci)
- linuxKernel.packages.linux_hardened.virtualboxGuestAdditions (linuxKernel.packages.linux_6_12_hardened.virtualboxGuestAdditions)
- linuxKernel.packages.linux_hardened.xone (linuxKernel.packages.linux_6_12_hardened.xone)
- linuxKernel.packages.linux_hardened.xpad-noone (linuxKernel.packages.linux_6_12_hardened.xpad-noone)
- linuxKernel.packages.linux_hardened.xpadneo (linuxKernel.packages.linux_6_12_hardened.xpadneo)
- linuxKernel.packages.linux_hardened.yt6801 (linuxKernel.packages.linux_6_12_hardened.yt6801)
- linuxKernel.packages.linux_hardened.zfs_2_3 (linuxKernel.packages.linux_6_12_hardened.zfs_2_3)
- linuxKernel.packages.linux_hardened.zfs_2_4 (linuxKernel.packages.linux_6_12_hardened.zfs_2_4, linuxKernel.packages.linux_hardened.zfs_unstable)

---

Error logs: `aarch64-linux`

linuxKernel.packages.linux_hardened.acer-wmi-battery
<pre>Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j4 SHELL=/nix/store/mxq13s0brxw1qdmh2qghdgd2gbk3hpwj-bash-5.3p9/bin/bash CC=/nix/store/zhwzwprgz21jky80mzkdinzmqq4mq6k2-gcc-15.2.0/bin/gcc LD=/nix/store/nki6kv8c7ljlcgvihm7xnwrqi8i49cvn-binutils-2.44/bin/ld AR=/nix/store/2l6z5aiys7mpsacdm1ikiafijr30g2fg-gcc-wrapper-15.2.0/bin/ar NM=/nix/store/2l6z5aiys7mpsacdm1ikiafijr30g2fg-gcc-wrapper-15.2.0/bin/nm STRIP=/nix/store/nki6kv8c7ljlcgvihm7xnwrqi8i49cvn-binutils-2.44/bin/strip OBJCOPY=/nix/store/2l6z5aiys7mpsacdm1ikiafijr30g2fg-gcc-wrapper-15.2.0/bin/objcopy OBJDUMP=/nix/store/2l6z5aiys7mpsacdm1ikiafijr30g2fg-gcc-wrapper-15.2.0/bin/objdump READELF=/nix/store/2l6z5aiys7mpsacdm1ikiafijr30g2fg-gcc-wrapper-15.2.0/bin/readelf HOSTCC=/nix/store/2l6z5aiys7mpsacdm1ikiafijr30g2fg-gcc-wrapper-15.2.0/bin/cc HOSTCXX=/nix/store/2l6z5aiys7mpsacdm1ikiafijr30g2fg-gcc-wrapper-15.2.0/bin/c++ HOSTAR=/nix/store/mnqi9bzf4f0d7say6zw9viasvpfy6ar6-binutils-wrapper-2.44/bin/ar HOSTLD=/nix/store/mnqi9bzf4f0d7say6zw9viasvpfy6ar6-binutils-wrapper-2.44/bin/ld ARCH=arm64 CROSS_COMPILE= KBUILD_OUTPUT=/nix/store/7kb3773m1xjcnh20snfxsskrm1f486r1-linux-hardened-6.12.69-dev/lib/modules/6.12.69-hardened1/build
make -C /nix/store/7kb3773m1xjcnh20snfxsskrm1f486r1-linux-hardened-6.12.69-dev/lib/modules/6.12.69-hardened1/build M=/build/source modules
make[1]: Entering directory &#x27;/nix/store/7kb3773m1xjcnh20snfxsskrm1f486r1-linux-hardened-6.12.69-dev/lib/modules/6.12.69-hardened1/build&#x27;
  CC [M]  /build/source/acer-wmi-battery.o
/build/source/acer-wmi-battery.c: In function &#x27;get_battery_information&#x27;:
/build/source/acer-wmi-battery.c:93:18: error: implicit declaration of function &#x27;wmi_evaluate_method&#x27;; did you mean &#x27;wmidev_evaluate_method&#x27;? [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
   93 |         status = wmi_evaluate_method(WMI_GUID, 0, 19, &amp;input, &amp;output);
      |                  ^~~~~~~~~~~~~~~~~~~
      |                  wmidev_evaluate_method
/build/source/acer-wmi-battery.c: In function &#x27;acer_battery_init&#x27;:
/build/source/acer-wmi-battery.c:370:14: error: implicit declaration of function &#x27;wmi_has_guid&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
  370 |         if (!wmi_has_guid(WMI_GUID)) {
      |              ^~~~~~~~~~~~
make[3]: *** [/nix/store/7kb3773m1xjcnh20snfxsskrm1f486r1-linux-hardened-6.12.69-dev/lib/modules/6.12.69-hardened1/source/scripts/Makefile.build:229: /build/source/acer-wmi-battery.o] Error 1
make[2]: *** [/nix/store/7kb3773m1xjcnh20snfxsskrm1f486r1-linux-hardened-6.12.69-dev/lib/modules/6.12.69-hardened1/source/Makefile:1945: /build/source] Error 2
make[1]: *** [/nix/store/7kb3773m1xjcnh20snfxsskrm1f486r1-linux-hardened-6.12.69-dev/lib/modules/6.12.69-hardened1/source/Makefile:224: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/7kb3773m1xjcnh20snfxsskrm1f486r1-linux-hardened-6.12.69-dev/lib/modules/6.12.69-hardened1/build&#x27;
make: *** [Makefile:5: all] Error 2</pre>

linuxKernel.packages.linux_hardened.decklink
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/2rxy8275cpz2pjm4r7j5aaac1c09wczm-blackmagic-desktop-video-15.3-src.tar.gz
source root is Blackmagic_Desktop_Video_Linux_15.3.1
setting SOURCE_DATE_EPOCH to timestamp 1765508411 of file &quot;/build/desktopvideo-15.3.1a4-aarch64/usr/src/blackmagic-io-15.3.1a4/bmio_subdriver.h&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
make: Entering directory &#x27;/build/desktopvideo-15.3.1a4-aarch64/usr/src&#x27;
make: *** /build/desktopvideo-15.3.1a4-aarch64/usr/src/blackmagic-15.3.1a4: No such file or directory.  Stop.
make: Leaving directory &#x27;/build/desktopvideo-15.3.1a4-aarch64/usr/src&#x27;</pre>

linuxKernel.packages.linux_hardened.mba6x_bl
<pre>make[1]: Entering directory &#x27;/nix/store/7kb3773m1xjcnh20snfxsskrm1f486r1-linux-hardened-6.12.69-dev/lib/modules/6.12.69-hardened1/build&#x27;
  CC [M]  /build/source/mba6x_bl.o
/build/source/mba6x_bl.c: In function &#x27;platform_probe&#x27;:
/build/source/mba6x_bl.c:325:9: error: implicit declaration of function &#x27;acpi_video_set_dmi_backlight_type&#x27;; did you mean &#x27;acpi_video_get_backlight_type&#x27;? [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
  325 |         acpi_video_set_dmi_backlight_type(acpi_backlight_vendor);
      |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |         acpi_video_get_backlight_type
/build/source/mba6x_bl.c: At top level:
/build/source/mba6x_bl.c:361:27: error: initialization of &#x27;void (*)(struct platform_device *)&#x27; from incompatible pointer type &#x27;int (*)(struct platform_device *)&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
  361 |         .remove         = platform_remove,
      |                           ^~~~~~~~~~~~~~~
/build/source/mba6x_bl.c:361:27: note: (near initialization for &#x27;drv.&lt;anonymous&gt;.remove&#x27;)
/build/source/mba6x_bl.c:334:12: note: &#x27;platform_remove&#x27; declared here
  334 | static int platform_remove(struct platform_device *dev)
      |            ^~~~~~~~~~~~~~~
make[3]: *** [/nix/store/7kb3773m1xjcnh20snfxsskrm1f486r1-linux-hardened-6.12.69-dev/lib/modules/6.12.69-hardened1/source/scripts/Makefile.build:229: /build/source/mba6x_bl.o] Error 1
make[2]: *** [/nix/store/7kb3773m1xjcnh20snfxsskrm1f486r1-linux-hardened-6.12.69-dev/lib/modules/6.12.69-hardened1/source/Makefile:1945: /build/source] Error 2
make[1]: *** [/nix/store/7kb3773m1xjcnh20snfxsskrm1f486r1-linux-hardened-6.12.69-dev/lib/modules/6.12.69-hardened1/source/Makefile:224: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/7kb3773m1xjcnh20snfxsskrm1f486r1-linux-hardened-6.12.69-dev/lib/modules/6.12.69-hardened1/build&#x27;
make: *** [Makefile:8: all] Error 2</pre>

linuxKernel.packages.linux_hardened.mbp2018-bridge-drv
<pre>      |                      struct module *
/build/source/pci.c:393:30: note: in expansion of macro &#x27;THIS_MODULE&#x27;
  393 |     bce_class = class_create(THIS_MODULE, &quot;bce&quot;);
      |                              ^~~~~~~~~~~
In file included from /nix/store/7kb3773m1xjcnh20snfxsskrm1f486r1-linux-hardened-6.12.69-dev/lib/modules/6.12.69-hardened1/source/include/linux/device.h:30,
                 from /nix/store/7kb3773m1xjcnh20snfxsskrm1f486r1-linux-hardened-6.12.69-dev/lib/modules/6.12.69-hardened1/source/include/linux/pci.h:37:
/nix/store/7kb3773m1xjcnh20snfxsskrm1f486r1-linux-hardened-6.12.69-dev/lib/modules/6.12.69-hardened1/source/include/linux/device/class.h:228:54: note: expected &#x27;const char *&#x27; but argument is of type &#x27;struct module *&#x27;
  228 | struct class * __must_check class_create(const char *name);
      |                                          ~~~~~~~~~~~~^~~~
/build/source/pci.c:393:17: error: too many arguments to function &#x27;class_create&#x27;; expected 1, have 2
  393 |     bce_class = class_create(THIS_MODULE, &quot;bce&quot;);
      |                 ^~~~~~~~~~~~              ~~~~~
/nix/store/7kb3773m1xjcnh20snfxsskrm1f486r1-linux-hardened-6.12.69-dev/lib/modules/6.12.69-hardened1/source/include/linux/device/class.h:228:29: note: declared here
  228 | struct class * __must_check class_create(const char *name);
      |                             ^~~~~~~~~~~~
make[2]: *** [/nix/store/7kb3773m1xjcnh20snfxsskrm1f486r1-linux-hardened-6.12.69-dev/lib/modules/6.12.69-hardened1/source/scripts/Makefile.build:229: /build/source/pci.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [/nix/store/7kb3773m1xjcnh20snfxsskrm1f486r1-linux-hardened-6.12.69-dev/lib/modules/6.12.69-hardened1/source/Makefile:1945: /build/source] Error 2
make: *** [/nix/store/7kb3773m1xjcnh20snfxsskrm1f486r1-linux-hardened-6.12.69-dev/lib/modules/6.12.69-hardened1/source/Makefile:224: __sub-make] Error 2
make: Leaving directory &#x27;/nix/store/7kb3773m1xjcnh20snfxsskrm1f486r1-linux-hardened-6.12.69-dev/lib/modules/6.12.69-hardened1/build&#x27;</pre>

linuxKernel.packages.linux_hardened.mwprocapture
<pre>  CC [M]  /build/ProCaptureForLinux_1.3.4418/src/sources/ospi/ospi-linux.o
  CC [M]  /build/ProCaptureForLinux_1.3.4418/src/sources/ospi/linux-file.o
  CC [M]  /build/ProCaptureForLinux_1.3.4418/src/sources/avstream/v4l2.o
  CC [M]  /build/ProCaptureForLinux_1.3.4418/src/sources/avstream/v4l2-sg-buf.o
  CC [M]  /build/ProCaptureForLinux_1.3.4418/src/sources/avstream/mw-event-dev.o
  CC [M]  /build/ProCaptureForLinux_1.3.4418/src/sources/avstream/mw-event-ioctl.o
  CC [M]  /build/ProCaptureForLinux_1.3.4418/src/sources/avstream/alsa.o
  CC [M]  /build/ProCaptureForLinux_1.3.4418/src/sources/avstream/capture.o
  LD [M]  /build/ProCaptureForLinux_1.3.4418/src/ProCapture.o
/nix/store/nki6kv8c7ljlcgvihm7xnwrqi8i49cvn-binutils-2.44/bin/ld: warning: -z relro ignored
/nix/store/nki6kv8c7ljlcgvihm7xnwrqi8i49cvn-binutils-2.44/bin/ld: /build/ProCaptureForLinux_1.3.4418/src/ProCaptureLib.o: Relocations in generic ELF (EM: 62)
/nix/store/nki6kv8c7ljlcgvihm7xnwrqi8i49cvn-binutils-2.44/bin/ld: /build/ProCaptureForLinux_1.3.4418/src/ProCaptureLib.o: Relocations in generic ELF (EM: 62)
/nix/store/nki6kv8c7ljlcgvihm7xnwrqi8i49cvn-binutils-2.44/bin/ld: /build/ProCaptureForLinux_1.3.4418/src/ProCaptureLib.o: Relocations in generic ELF (EM: 62)
/nix/store/nki6kv8c7ljlcgvihm7xnwrqi8i49cvn-binutils-2.44/bin/ld: /build/ProCaptureForLinux_1.3.4418/src/ProCaptureLib.o: Relocations in generic ELF (EM: 62)
/nix/store/nki6kv8c7ljlcgvihm7xnwrqi8i49cvn-binutils-2.44/bin/ld: /build/ProCaptureForLinux_1.3.4418/src/ProCaptureLib.o: error adding symbols: file in wrong format
make[3]: *** [/nix/store/7kb3773m1xjcnh20snfxsskrm1f486r1-linux-hardened-6.12.69-dev/lib/modules/6.12.69-hardened1/source/scripts/Makefile.build:425: /build/ProCaptureForLinux_1.3.4418/src/ProCapture.o] Error 1
make[2]: *** [/nix/store/7kb3773m1xjcnh20snfxsskrm1f486r1-linux-hardened-6.12.69-dev/lib/modules/6.12.69-hardened1/source/Makefile:1945: /build/ProCaptureForLinux_1.3.4418/src] Error 2
make[1]: *** [/nix/store/7kb3773m1xjcnh20snfxsskrm1f486r1-linux-hardened-6.12.69-dev/lib/modules/6.12.69-hardened1/source/Makefile:224: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/7kb3773m1xjcnh20snfxsskrm1f486r1-linux-hardened-6.12.69-dev/lib/modules/6.12.69-hardened1/build&#x27;
make: *** [Makefile:33: all] Error 2</pre>

linuxKernel.packages.linux_hardened.nvidia_x11_legacy535
<pre>/build/NVIDIA-Linux-aarch64-535.274.02/kernel/nvidia/os-interface.c: In function &#x27;os_queue_work_item&#x27;:
/build/NVIDIA-Linux-aarch64-535.274.02/kernel/common/inc/nv-linux.h:615:37: warning: suggest braces around empty body in an &#x27;if&#x27; statement [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wempty-body-Wempty-body8;;]
  615 |             NV_MEMDBG_ADD(ptr, size); \
      |                                     ^
/build/NVIDIA-Linux-aarch64-535.274.02/kernel/nvidia/os-interface.c:1113:5: note: in expansion of macro &#x27;NV_KMALLOC_ATOMIC&#x27;
 1113 |     NV_KMALLOC_ATOMIC(oqd, sizeof(os_queue_data_t));
      |     ^~~~~~~~~~~~~~~~~
/build/NVIDIA-Linux-aarch64-535.274.02/kernel/nvidia/os-interface.c: In function &#x27;os_alloc_wait_queue&#x27;:
/build/NVIDIA-Linux-aarch64-535.274.02/kernel/common/inc/nv-linux.h:601:37: warning: suggest braces around empty body in an &#x27;if&#x27; statement [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wempty-body-Wempty-body8;;]
  601 |             NV_MEMDBG_ADD(ptr, size); \
      |                                     ^
/build/NVIDIA-Linux-aarch64-535.274.02/kernel/nvidia/os-interface.c:1945:5: note: in expansion of macro &#x27;NV_KMALLOC&#x27;
 1945 |     NV_KMALLOC(*wq, sizeof(os_wait_queue));
      |     ^~~~~~~~~~
make[3]: *** [/nix/store/7kb3773m1xjcnh20snfxsskrm1f486r1-linux-hardened-6.12.69-dev/lib/modules/6.12.69-hardened1/source/Makefile:1945: /build/NVIDIA-Linux-aarch64-535.274.02/kernel] Error 2
make[2]: *** [/nix/store/7kb3773m1xjcnh20snfxsskrm1f486r1-linux-hardened-6.12.69-dev/lib/modules/6.12.69-hardened1/source/Makefile:224: __sub-make] Error 2
make[2]: Leaving directory &#x27;/nix/store/7kb3773m1xjcnh20snfxsskrm1f486r1-linux-hardened-6.12.69-dev/lib/modules/6.12.69-hardened1/build&#x27;
make[1]: *** [Makefile:224: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/7kb3773m1xjcnh20snfxsskrm1f486r1-linux-hardened-6.12.69-dev/lib/modules/6.12.69-hardened1/source&#x27;
make: *** [Makefile:112: modules] Error 2</pre>

linuxKernel.packages.linux_hardened.tbs
<pre>  CC [M]  /build/media_build/v4l/allegro-core.o
  CC [M]  /build/media_build/v4l/allegro-mail.o
  CC [M]  /build/media_build/v4l/nal-rbsp.o
  CC [M]  /build/media_build/v4l/nal-h264.o
  CC [M]  /build/media_build/v4l/nal-hevc.o
  LD [M]  /build/media_build/v4l/allegro.o
/nix/store/nki6kv8c7ljlcgvihm7xnwrqi8i49cvn-binutils-2.44/bin/ld: warning: -z relro ignored
  CC [M]  /build/media_build/v4l/ge2d.o
  CC [M]  /build/media_build/v4l/vpu_drv.o
/build/media_build/v4l/vpu_drv.c: In function &#x27;vpu_probe&#x27;:
/build/media_build/v4l/vpu_drv.c:142:9: error: implicit declaration of function &#x27;of_platform_populate&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
  142 |         of_platform_populate(dev-&gt;of_node, NULL, NULL, dev);
      |         ^~~~~~~~~~~~~~~~~~~~
make[4]: *** [/nix/store/7kb3773m1xjcnh20snfxsskrm1f486r1-linux-hardened-6.12.69-dev/lib/modules/6.12.69-hardened1/source/scripts/Makefile.build:229: /build/media_build/v4l/vpu_drv.o] Error 1
make[3]: *** [/nix/store/7kb3773m1xjcnh20snfxsskrm1f486r1-linux-hardened-6.12.69-dev/lib/modules/6.12.69-hardened1/source/Makefile:1945: /build/media_build/v4l] Error 2
make[2]: *** [/nix/store/7kb3773m1xjcnh20snfxsskrm1f486r1-linux-hardened-6.12.69-dev/lib/modules/6.12.69-hardened1/source/Makefile:224: __sub-make] Error 2
make[2]: Leaving directory &#x27;/nix/store/7kb3773m1xjcnh20snfxsskrm1f486r1-linux-hardened-6.12.69-dev/lib/modules/6.12.69-hardened1/build&#x27;
make[1]: *** [Makefile:53: default] Error 2
make[1]: Leaving directory &#x27;/build/media_build/v4l&#x27;
make: *** [Makefile:26: all] Error 2</pre>

linuxKernel.packages.linux_hardened.tsme-test
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/mxq13s0brxw1qdmh2qghdgd2gbk3hpwj-bash-5.3p9/bin/bash CC=/nix/store/zhwzwprgz21jky80mzkdinzmqq4mq6k2-gcc-15.2.0/bin/gcc LD=/nix/store/nki6kv8c7ljlcgvihm7xnwrqi8i49cvn-binutils-2.44/bin/ld AR=/nix/store/2l6z5aiys7mpsacdm1ikiafijr30g2fg-gcc-wrapper-15.2.0/bin/ar NM=/nix/store/2l6z5aiys7mpsacdm1ikiafijr30g2fg-gcc-wrapper-15.2.0/bin/nm STRIP=/nix/store/nki6kv8c7ljlcgvihm7xnwrqi8i49cvn-binutils-2.44/bin/strip OBJCOPY=/nix/store/2l6z5aiys7mpsacdm1ikiafijr30g2fg-gcc-wrapper-15.2.0/bin/objcopy OBJDUMP=/nix/store/2l6z5aiys7mpsacdm1ikiafijr30g2fg-gcc-wrapper-15.2.0/bin/objdump READELF=/nix/store/2l6z5aiys7mpsacdm1ikiafijr30g2fg-gcc-wrapper-15.2.0/bin/readelf HOSTCC=/nix/store/2l6z5aiys7mpsacdm1ikiafijr30g2fg-gcc-wrapper-15.2.0/bin/cc HOSTCXX=/nix/store/2l6z5aiys7mpsacdm1ikiafijr30g2fg-gcc-wrapper-15.2.0/bin/c++ HOSTAR=/nix/store/mnqi9bzf4f0d7say6zw9viasvpfy6ar6-binutils-wrapper-2.44/bin/ar HOSTLD=/nix/store/mnqi9bzf4f0d7say6zw9viasvpfy6ar6-binutils-wrapper-2.44/bin/ld ARCH=arm64 CROSS_COMPILE= KBUILD_OUTPUT=/nix/store/7kb3773m1xjcnh20snfxsskrm1f486r1-linux-hardened-6.12.69-dev/lib/modules/6.12.69-hardened1/build KDIR=/nix/store/7kb3773m1xjcnh20snfxsskrm1f486r1-linux-hardened-6.12.69-dev/lib/modules/6.12.69-hardened1/build
make -C /nix/store/7kb3773m1xjcnh20snfxsskrm1f486r1-linux-hardened-6.12.69-dev/lib/modules/6.12.69-hardened1/build M=$PWD
make[1]: Entering directory &#x27;/nix/store/7kb3773m1xjcnh20snfxsskrm1f486r1-linux-hardened-6.12.69-dev/lib/modules/6.12.69-hardened1/build&#x27;
  CC [M]  /build/source/tsme-test.o
/build/source/tsme-test.c:19:10: fatal error: asm/msr-index.h: No such file or directory
   19 | #include &lt;asm/msr-index.h&gt;
      |          ^~~~~~~~~~~~~~~~~
compilation terminated.
make[3]: *** [/nix/store/7kb3773m1xjcnh20snfxsskrm1f486r1-linux-hardened-6.12.69-dev/lib/modules/6.12.69-hardened1/source/scripts/Makefile.build:229: /build/source/tsme-test.o] Error 1
make[2]: *** [/nix/store/7kb3773m1xjcnh20snfxsskrm1f486r1-linux-hardened-6.12.69-dev/lib/modules/6.12.69-hardened1/source/Makefile:1945: /build/source] Error 2
make[1]: *** [/nix/store/7kb3773m1xjcnh20snfxsskrm1f486r1-linux-hardened-6.12.69-dev/lib/modules/6.12.69-hardened1/source/Makefile:224: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/7kb3773m1xjcnh20snfxsskrm1f486r1-linux-hardened-6.12.69-dev/lib/modules/6.12.69-hardened1/build&#x27;
make: *** [Makefile:8: all] Error 2</pre>

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
