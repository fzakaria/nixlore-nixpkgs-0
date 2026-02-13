From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] linux/hardened/patches/6.12: v6.12.66-hardened1 -> v6.12.69-hardened1
Date: Fri, 13 Feb 2026 14:07:05 +0000
Message-ID: <490108.c3897426498@nixpkgs.nixlore.dev>
In-Reply-To: <490108@nixpkgs.nixlore.dev>
References: <490108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490108#issuecomment-3897426498
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 490108`
Commit: `51a32a97eafa241878ceb798d766f46c06a50d22`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- linuxKernel.packages.linux_6_12_hardened.broadcom_sta
- linuxKernel.packages.linux_hardened.broadcom_sta

  :x: 3 packages failed to build:

- linuxKernel.packages.linux_hardened.hyperv-daemons (linuxKernel.packages.linux_6_12_hardened.hyperv-daemons)
- linuxKernel.packages.linux_hardened.mba6x_bl (linuxKernel.packages.linux_6_12_hardened.mba6x_bl)
- linuxKernel.packages.linux_hardened.mbp2018-bridge-drv (linuxKernel.packages.linux_6_12_hardened.mbp2018-bridge-drv)

  :white_check_mark: 133 packages built:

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
- linuxKernel.packages.linux_hardened.hid-ite8291r3 (linuxKernel.packages.linux_6_12_hardened.hid-ite8291r3)
- linuxKernel.packages.linux_hardened.hid-t150 (linuxKernel.packages.linux_6_12_hardened.hid-t150)
- linuxKernel.packages.linux_hardened.hid-tmff2 (linuxKernel.packages.linux_6_12_hardened.hid-tmff2)
- linuxKernel.packages.linux_hardened.hpuefi-mod (linuxKernel.packages.linux_6_12_hardened.hpuefi-mod)
- linuxKernel.packages.linux_hardened.hyperv-daemons.bin (linuxKernel.packages.linux_6_12_hardened.hyperv-daemons.bin)
- linuxKernel.packages.linux_hardened.hyperv-daemons.lib (linuxKernel.packages.linux_6_12_hardened.hyperv-daemons.lib)
- linuxKernel.packages.linux_hardened.iio-utils (linuxKernel.packages.linux_6_12_hardened.iio-utils)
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
- linuxKernel.packages.linux_hardened.nvidia_x11 (linuxKernel.packages.linux_6_12_hardened.nvidia_x11, linuxKernel.packages.linux_hardened.nvidia_x11_beta, linuxKernel.packages.linux_hardened.nvidia_x11_latest, linuxKernel.packages.linux_hardened.nvidia_x11_production)
- linuxKernel.packages.linux_hardened.nvidia_x11.bin (linuxKernel.packages.linux_6_12_hardened.nvidia_x11.bin, linuxKernel.packages.linux_hardened.nvidia_x11_beta.bin, linuxKernel.packages.linux_hardened.nvidia_x11_latest.bin, linuxKernel.packages.linux_hardened.nvidia_x11_production.bin)
- linuxKernel.packages.linux_hardened.nvidia_x11.firmware (linuxKernel.packages.linux_6_12_hardened.nvidia_x11.firmware, linuxKernel.packages.linux_hardened.nvidia_x11_beta.firmware, linuxKernel.packages.linux_hardened.nvidia_x11_latest.firmware, linuxKernel.packages.linux_hardened.nvidia_x11_production.firmware)
- linuxKernel.packages.linux_hardened.nvidia_x11.lib32 (linuxKernel.packages.linux_6_12_hardened.nvidia_x11.lib32, linuxKernel.packages.linux_hardened.nvidia_x11_beta.lib32, linuxKernel.packages.linux_hardened.nvidia_x11_latest.lib32, linuxKernel.packages.linux_hardened.nvidia_x11_production.lib32)
- linuxKernel.packages.linux_hardened.nvidia_x11_beta_open (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_beta_open, linuxKernel.packages.linux_hardened.nvidia_x11_latest_open, linuxKernel.packages.linux_hardened.nvidia_x11_production_open, linuxKernel.packages.linux_hardened.nvidia_x11_stable_open)
- linuxKernel.packages.linux_hardened.nvidia_x11_legacy535 (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_legacy535)
- linuxKernel.packages.linux_hardened.nvidia_x11_legacy535.bin (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_legacy535.bin)
- linuxKernel.packages.linux_hardened.nvidia_x11_legacy535.firmware (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_legacy535.firmware)
- linuxKernel.packages.linux_hardened.nvidia_x11_legacy535.lib32 (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_legacy535.lib32)
- linuxKernel.packages.linux_hardened.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_vulkan_beta)
- linuxKernel.packages.linux_hardened.nvidia_x11_vulkan_beta.bin (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_vulkan_beta.bin)
- linuxKernel.packages.linux_hardened.nvidia_x11_vulkan_beta.firmware (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_vulkan_beta.firmware)
- linuxKernel.packages.linux_hardened.nvidia_x11_vulkan_beta.lib32 (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_vulkan_beta.lib32)
- linuxKernel.packages.linux_hardened.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_vulkan_beta_open)
- linuxKernel.packages.linux_hardened.nxp-pn5xx (linuxKernel.packages.linux_6_12_hardened.nxp-pn5xx)
- linuxKernel.packages.linux_hardened.openrazer (linuxKernel.packages.linux_6_12_hardened.openrazer)
- linuxKernel.packages.linux_hardened.opensnitch-ebpf (linuxKernel.packages.linux_6_12_hardened.opensnitch-ebpf)
- linuxKernel.packages.linux_hardened.ply (linuxKernel.packages.linux_6_12_hardened.ply)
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
- linuxKernel.packages.linux_hardened.tmon (linuxKernel.packages.linux_6_12_hardened.tmon)
- linuxKernel.packages.linux_hardened.tp_smapi (linuxKernel.packages.linux_6_12_hardened.tp_smapi)
- linuxKernel.packages.linux_hardened.trelay (linuxKernel.packages.linux_6_12_hardened.trelay)
- linuxKernel.packages.linux_hardened.tsme-test (linuxKernel.packages.linux_6_12_hardened.tsme-test)
- linuxKernel.packages.linux_hardened.tt-kmd (linuxKernel.packages.linux_6_12_hardened.tt-kmd)
- linuxKernel.packages.linux_hardened.turbostat (linuxKernel.packages.linux_6_12_hardened.turbostat)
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
- linuxKernel.packages.linux_hardened.x86_energy_perf_policy (linuxKernel.packages.linux_6_12_hardened.x86_energy_perf_policy)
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

linuxKernel.packages.linux_hardened.hyperv-daemons
<pre>substituteStream() in derivation hyperv-daemons-6.12.69: WARNING: &#x27;--replace&#x27; is deprecated, use --replace-{fail,warn,quiet}. (file &#x27;/nix/store/hgs7wll8vzb4lblxr1cqwqcm5d3ivaki-hyperv-daemons-6.12.69-lib/lib/systemd/system/hv-fcopy.service&#x27;)</pre>

linuxKernel.packages.linux_hardened.mba6x_bl
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j16 SHELL=/nix/store/fwr62xmh06l8y8zfgc5m18pfap9b8az0-bash-5.3p3/bin/bash CC=/nix/store/yps9cjmi8g58mh0f7pw902br7gxwg2dz-gcc-14.3.0/bin/gcc LD=/nix/store/z1nv854kk451zqzhj7x8x5siypjwq5ws-binutils-2.44/bin/ld AR=/nix/store/x45d95acx6rybkb5cidrxxffval9k2pg-gcc-wrapper-14.3.0/bin/ar NM=/nix/store/x45d95acx6rybkb5cidrxxffval9k2pg-gcc-wrapper-14.3.0/bin/nm STRIP=/nix/store/z1nv854kk451zqzhj7x8x5siypjwq5ws-binutils-2.44/bin/strip OBJCOPY=/nix/store/x45d95acx6rybkb5cidrxxffval9k2pg-gcc-wrapper-14.3.0/bin/objcopy OBJDUMP=/nix/store/x45d95acx6rybkb5cidrxxffval9k2pg-gcc-wrapper-14.3.0/bin/objdump READELF=/nix/store/x45d95acx6rybkb5cidrxxffval9k2pg-gcc-wrapper-14.3.0/bin/readelf HOSTCC=/nix/store/x45d95acx6rybkb5cidrxxffval9k2pg-gcc-wrapper-14.3.0/bin/cc HOSTCXX=/nix/store/x45d95acx6rybkb5cidrxxffval9k2pg-gcc-wrapper-14.3.0/bin/c++ HOSTAR=/nix/store/q464imnlzzwwrnv98iclp9f7zfi4a1z2-binutils-wrapper-2.44/bin/ar HOSTLD=/nix/store/q464imnlzzwwrnv98iclp9f7zfi4a1z2-binutils-wrapper-2.44/bin/ld ARCH=x86_64 CROSS_COMPILE= KBUILD_OUTPUT=/nix/store/xa7fib5a2bs35irhw89gb327cysg8f6w-linux-hardened-6.12.69-dev/lib/modules/6.12.69-hardened1/build KDIR=/nix/store/xa7fib5a2bs35irhw89gb327cysg8f6w-linux-hardened-6.12.69-dev/lib/modules/6.12.69-hardened1/build INSTALL_MOD_PATH=\$\(out\)
make -C /nix/store/xa7fib5a2bs35irhw89gb327cysg8f6w-linux-hardened-6.12.69-dev/lib/modules/6.12.69-hardened1/build M=/build/source modules
make[1]: Entering directory &#x27;/nix/store/xa7fib5a2bs35irhw89gb327cysg8f6w-linux-hardened-6.12.69-dev/lib/modules/6.12.69-hardened1/build&#x27;
  CC [M]  /build/source/mba6x_bl.o
/build/source/mba6x_bl.c: In function &#x27;platform_probe&#x27;:
/build/source/mba6x_bl.c:325:9: error: implicit declaration of function &#x27;acpi_video_set_dmi_backlight_type&#x27;; did you mean &#x27;acpi_video_get_backlight_type&#x27;? [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
  325 |         acpi_video_set_dmi_backlight_type(acpi_backlight_vendor);
      |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |         acpi_video_get_backlight_type
/build/source/mba6x_bl.c: At top level:
/build/source/mba6x_bl.c:361:27: error: initialization of &#x27;void (*)(struct platform_device *)&#x27; from incompatible pointer type &#x27;int (*)(struct platform_device *)&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
  361 |         .remove         = platform_remove,
      |                           ^~~~~~~~~~~~~~~
/build/source/mba6x_bl.c:361:27: note: (near initialization for &#x27;drv.&lt;anonymous&gt;.remove&#x27;)
make[3]: *** [/nix/store/xa7fib5a2bs35irhw89gb327cysg8f6w-linux-hardened-6.12.69-dev/lib/modules/6.12.69-hardened1/source/scripts/Makefile.build:229: /build/source/mba6x_bl.o] Error 1
make[2]: *** [/nix/store/xa7fib5a2bs35irhw89gb327cysg8f6w-linux-hardened-6.12.69-dev/lib/modules/6.12.69-hardened1/source/Makefile:1945: /build/source] Error 2
make[1]: *** [/nix/store/xa7fib5a2bs35irhw89gb327cysg8f6w-linux-hardened-6.12.69-dev/lib/modules/6.12.69-hardened1/source/Makefile:224: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/xa7fib5a2bs35irhw89gb327cysg8f6w-linux-hardened-6.12.69-dev/lib/modules/6.12.69-hardened1/build&#x27;
make: *** [Makefile:8: all] Error 2</pre>

linuxKernel.packages.linux_hardened.mbp2018-bridge-drv
<pre>/build/source/vhci/vhci.c:725:35: note: in expansion of macro &#x27;THIS_MODULE&#x27;
  725 |     bce_vhci_class = class_create(THIS_MODULE, &quot;bce-vhci&quot;);
      |                                   ^~~~~~~~~~~
In file included from /nix/store/xa7fib5a2bs35irhw89gb327cysg8f6w-linux-hardened-6.12.69-dev/lib/modules/6.12.69-hardened1/source/include/linux/device.h:30,
                 from /nix/store/xa7fib5a2bs35irhw89gb327cysg8f6w-linux-hardened-6.12.69-dev/lib/modules/6.12.69-hardened1/source/include/linux/pci.h:37,
                 from /build/source/vhci/../queue.h:5,
                 from /build/source/vhci/queue.h:5:
/nix/store/xa7fib5a2bs35irhw89gb327cysg8f6w-linux-hardened-6.12.69-dev/lib/modules/6.12.69-hardened1/source/include/linux/device/class.h:228:54: note: expected &#x27;const char *&#x27; but argument is of type &#x27;struct module *&#x27;
  228 | struct class * __must_check class_create(const char *name);
      |                                          ~~~~~~~~~~~~^~~~
/build/source/vhci/vhci.c:725:22: error: too many arguments to function &#x27;class_create&#x27;
  725 |     bce_vhci_class = class_create(THIS_MODULE, &quot;bce-vhci&quot;);
      |                      ^~~~~~~~~~~~
/nix/store/xa7fib5a2bs35irhw89gb327cysg8f6w-linux-hardened-6.12.69-dev/lib/modules/6.12.69-hardened1/source/include/linux/device/class.h:228:29: note: declared here
  228 | struct class * __must_check class_create(const char *name);
      |                             ^~~~~~~~~~~~
make[2]: *** [/nix/store/xa7fib5a2bs35irhw89gb327cysg8f6w-linux-hardened-6.12.69-dev/lib/modules/6.12.69-hardened1/source/scripts/Makefile.build:229: /build/source/vhci/vhci.o] Error 1
make[1]: *** [/nix/store/xa7fib5a2bs35irhw89gb327cysg8f6w-linux-hardened-6.12.69-dev/lib/modules/6.12.69-hardened1/source/Makefile:1945: /build/source] Error 2
make: *** [/nix/store/xa7fib5a2bs35irhw89gb327cysg8f6w-linux-hardened-6.12.69-dev/lib/modules/6.12.69-hardened1/source/Makefile:224: __sub-make] Error 2
make: Leaving directory &#x27;/nix/store/xa7fib5a2bs35irhw89gb327cysg8f6w-linux-hardened-6.12.69-dev/lib/modules/6.12.69-hardened1/build&#x27;</pre>
