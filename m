From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] linuxKernel.kernels.linux_zen: 6.17.9 -> 6.18
Date: Sun, 07 Dec 2025 17:19:47 +0000
Message-ID: <468696.c3622596629@nixpkgs.nixlore.dev>
In-Reply-To: <468696@nixpkgs.nixlore.dev>
References: <468696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468696#issuecomment-3622596629
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 468696 --additional-package linuxKernel.kernels.linux_zen --additional-package linuxKernel.kernels.linux_zen.passthru.tests`
Commit: `888a9fcc12fa509b9ec10d6fab46516306db2f68`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- linuxKernel.packages.linux_zen.broadcom_sta
- linuxPackages_zen.broadcom_sta

  :x: 63 packages failed to build:

- linuxPackages_zen.ajantv2 (linuxKernel.packages.linux_zen.ajantv2)
- linuxPackages_zen.apfs (linuxKernel.packages.linux_zen.apfs)
- linuxPackages_zen.ax99100 (linuxKernel.packages.linux_zen.ax99100)
- linuxPackages_zen.bcachefs (linuxKernel.packages.linux_zen.bcachefs)
- linuxPackages_zen.ch9344 (linuxKernel.packages.linux_zen.ch9344)
- linuxPackages_zen.chipsec (linuxKernel.packages.linux_zen.chipsec)
- linuxPackages_zen.chipsec.dist (linuxKernel.packages.linux_zen.chipsec.dist)
- linuxPackages_zen.corefreq (linuxKernel.packages.linux_zen.corefreq)
- linuxPackages_zen.cryptodev (linuxKernel.packages.linux_zen.cryptodev)
- linuxPackages_zen.deepin-anything-module (linuxKernel.packages.linux_zen.deepin-anything-module)
- linuxPackages_zen.digimend (linuxKernel.packages.linux_zen.digimend)
- linuxPackages_zen.drbd (linuxKernel.packages.linux_zen.drbd)
- linuxPackages_zen.ena (linuxKernel.packages.linux_zen.ena)
- linuxPackages_zen.evdi (linuxKernel.packages.linux_zen.evdi)
- linuxPackages_zen.fwts-efi-runtime (linuxKernel.packages.linux_zen.fwts-efi-runtime)
- linuxPackages_zen.gasket (linuxKernel.packages.linux_zen.gasket)
- linuxPackages_zen.hid-ite8291r3 (linuxKernel.packages.linux_zen.hid-ite8291r3)
- linuxPackages_zen.hpuefi-mod (linuxKernel.packages.linux_zen.hpuefi-mod)
- linuxPackages_zen.jool (linuxKernel.packages.linux_zen.jool)
- linuxPackages_zen.linux-gpib (linuxKernel.packages.linux_zen.linux-gpib)
- linuxPackages_zen.liquidtux (linuxKernel.packages.linux_zen.liquidtux)
- linuxPackages_zen.lkrg (linuxKernel.packages.linux_zen.lkrg)
- linuxPackages_zen.lttng-modules (linuxKernel.packages.linux_zen.lttng-modules)
- linuxPackages_zen.mba6x_bl (linuxKernel.packages.linux_zen.mba6x_bl)
- linuxPackages_zen.mbp2018-bridge-drv (linuxKernel.packages.linux_zen.mbp2018-bridge-drv)
- linuxPackages_zen.netatop (linuxKernel.packages.linux_zen.netatop)
- linuxPackages_zen.new-lg4ff (linuxKernel.packages.linux_zen.new-lg4ff)
- linuxPackages_zen.nullfs (linuxKernel.packages.linux_zen.nullfs)
- linuxPackages_zen.nvidia_x11_beta (linuxKernel.packages.linux_zen.nvidia_x11_beta)
- linuxPackages_zen.nvidia_x11_beta.bin (linuxKernel.packages.linux_zen.nvidia_x11_beta.bin)
- linuxPackages_zen.nvidia_x11_beta.firmware (linuxKernel.packages.linux_zen.nvidia_x11_beta.firmware)
- linuxPackages_zen.nvidia_x11_beta.lib32 (linuxKernel.packages.linux_zen.nvidia_x11_beta.lib32)
- linuxPackages_zen.nvidia_x11_beta_open (linuxKernel.packages.linux_zen.nvidia_x11_beta_open)
- linuxPackages_zen.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_zen.nvidia_x11_vulkan_beta)
- linuxPackages_zen.nvidia_x11_vulkan_beta.bin (linuxKernel.packages.linux_zen.nvidia_x11_vulkan_beta.bin)
- linuxPackages_zen.nvidia_x11_vulkan_beta.firmware (linuxKernel.packages.linux_zen.nvidia_x11_vulkan_beta.firmware)
- linuxPackages_zen.nvidia_x11_vulkan_beta.lib32 (linuxKernel.packages.linux_zen.nvidia_x11_vulkan_beta.lib32)
- linuxPackages_zen.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_zen.nvidia_x11_vulkan_beta_open)
- linuxPackages_zen.openafs (linuxKernel.packages.linux_zen.openafs, linuxPackages_zen.openafs_1_8)
- linuxPackages_zen.rtl8188eus-aircrack (linuxKernel.packages.linux_zen.rtl8188eus-aircrack)
- linuxPackages_zen.rtl8189es (linuxKernel.packages.linux_zen.rtl8189es)
- linuxPackages_zen.rtl8189fs (linuxKernel.packages.linux_zen.rtl8189fs)
- linuxPackages_zen.rtl8192eu (linuxKernel.packages.linux_zen.rtl8192eu)
- linuxPackages_zen.rtl8723ds (linuxKernel.packages.linux_zen.rtl8723ds)
- linuxPackages_zen.rtl8812au (linuxKernel.packages.linux_zen.rtl8812au)
- linuxPackages_zen.rtl8814au (linuxKernel.packages.linux_zen.rtl8814au)
- linuxPackages_zen.rtl8821au (linuxKernel.packages.linux_zen.rtl8821au)
- linuxPackages_zen.rtl8821ce (linuxKernel.packages.linux_zen.rtl8821ce)
- linuxPackages_zen.rtl8821cu (linuxKernel.packages.linux_zen.rtl8821cu)
- linuxPackages_zen.rtl8852au (linuxKernel.packages.linux_zen.rtl8852au)
- linuxPackages_zen.rtl8852bu (linuxKernel.packages.linux_zen.rtl8852bu)
- linuxPackages_zen.rtl88x2bu (linuxKernel.packages.linux_zen.rtl88x2bu)
- linuxPackages_zen.rtl88xxau-aircrack (linuxKernel.packages.linux_zen.rtl88xxau-aircrack)
- linuxPackages_zen.rust-out-of-tree-module (linuxKernel.packages.linux_zen.rust-out-of-tree-module)
- linuxPackages_zen.v4l2loopback (linuxKernel.packages.linux_zen.v4l2loopback)
- linuxPackages_zen.v4l2loopback.bin (linuxKernel.packages.linux_zen.v4l2loopback.bin)
- linuxPackages_zen.virtualboxGuestAdditions (linuxKernel.packages.linux_zen.virtualboxGuestAdditions)
- linuxPackages_zen.vmm_clock (linuxKernel.packages.linux_zen.vmm_clock)
- linuxPackages_zen.vmware (linuxKernel.packages.linux_zen.vmware)
- linuxPackages_zen.xone (linuxKernel.packages.linux_zen.xone)
- linuxPackages_zen.xpad-noone (linuxKernel.packages.linux_zen.xpad-noone)
- linuxPackages_zen.xpadneo (linuxKernel.packages.linux_zen.xpadneo)
- linuxPackages_zen.yt6801 (linuxKernel.packages.linux_zen.yt6801)

  :white_check_mark: 78 packages built:

- linux_zen (linuxPackages_zen.kernel)
- linux_zen.dev (linuxPackages_zen.kernel.dev)
- linuxKernel.kernels.linux_zen.passthru.tests.testsForKernel
- linuxKernel.kernels.linux_zen.passthru.tests.versionDoesNotDependOnPatchesEtc
- linuxPackages_zen.acer-wmi-battery (linuxKernel.packages.linux_zen.acer-wmi-battery)
- linuxPackages_zen.acpi_call (linuxKernel.packages.linux_zen.acpi_call)
- linuxPackages_zen.akvcam (linuxKernel.packages.linux_zen.akvcam)
- linuxPackages_zen.amdgpu-i2c (linuxKernel.packages.linux_zen.amdgpu-i2c)
- linuxPackages_zen.amneziawg (linuxKernel.packages.linux_zen.amneziawg)
- linuxPackages_zen.asus-ec-sensors (linuxKernel.packages.linux_zen.asus-ec-sensors)
- linuxPackages_zen.asus-wmi-sensors (linuxKernel.packages.linux_zen.asus-wmi-sensors)
- linuxPackages_zen.batman_adv (linuxKernel.packages.linux_zen.batman_adv)
- linuxPackages_zen.bbswitch (linuxKernel.packages.linux_zen.bbswitch)
- linuxPackages_zen.cpupower (linuxKernel.packages.linux_zen.cpupower)
- linuxPackages_zen.ddcci-driver (linuxKernel.packages.linux_zen.ddcci-driver)
- linuxPackages_zen.decklink (linuxKernel.packages.linux_zen.decklink)
- linuxPackages_zen.dpdk-kmods (linuxKernel.packages.linux_zen.dpdk-kmods)
- linuxPackages_zen.facetimehd (linuxKernel.packages.linux_zen.facetimehd)
- linuxPackages_zen.fanout (linuxKernel.packages.linux_zen.fanout)
- linuxPackages_zen.framework-laptop-kmod (linuxKernel.packages.linux_zen.framework-laptop-kmod)
- linuxPackages_zen.gcadapter-oc-kmod (linuxKernel.packages.linux_zen.gcadapter-oc-kmod)
- linuxPackages_zen.hid-t150 (linuxKernel.packages.linux_zen.hid-t150)
- linuxPackages_zen.hid-tmff2 (linuxKernel.packages.linux_zen.hid-tmff2)
- linuxPackages_zen.hyperv-daemons (linuxKernel.packages.linux_zen.hyperv-daemons)
- linuxPackages_zen.hyperv-daemons.bin (linuxKernel.packages.linux_zen.hyperv-daemons.bin)
- linuxPackages_zen.hyperv-daemons.lib (linuxKernel.packages.linux_zen.hyperv-daemons.lib)
- linuxPackages_zen.iio-utils (linuxKernel.packages.linux_zen.iio-utils)
- linuxPackages_zen.ipu6-drivers (linuxKernel.packages.linux_zen.ipu6-drivers)
- linuxPackages_zen.it87 (linuxKernel.packages.linux_zen.it87)
- linuxPackages_zen.kvmfr (linuxKernel.packages.linux_zen.kvmfr)
- linuxPackages_zen.lenovo-legion-module (linuxKernel.packages.linux_zen.lenovo-legion-module)
- linuxPackages_zen.msi-ec (linuxKernel.packages.linux_zen.msi-ec)
- linuxPackages_zen.mstflint_access (linuxKernel.packages.linux_zen.mstflint_access)
- linuxPackages_zen.nct6687d (linuxKernel.packages.linux_zen.nct6687d)
- linuxPackages_zen.nvidia_x11 (linuxKernel.packages.linux_zen.nvidia_x11, linuxPackages_zen.nvidia_x11_latest, linuxPackages_zen.nvidia_x11_production)
- linuxPackages_zen.nvidia_x11.bin (linuxKernel.packages.linux_zen.nvidia_x11.bin, linuxPackages_zen.nvidia_x11_latest.bin, linuxPackages_zen.nvidia_x11_production.bin)
- linuxPackages_zen.nvidia_x11.firmware (linuxKernel.packages.linux_zen.nvidia_x11.firmware, linuxPackages_zen.nvidia_x11_latest.firmware, linuxPackages_zen.nvidia_x11_production.firmware)
- linuxPackages_zen.nvidia_x11.lib32 (linuxKernel.packages.linux_zen.nvidia_x11.lib32, linuxPackages_zen.nvidia_x11_latest.lib32, linuxPackages_zen.nvidia_x11_production.lib32)
- linuxPackages_zen.nvidia_x11_latest_open (linuxKernel.packages.linux_zen.nvidia_x11_latest_open, linuxPackages_zen.nvidia_x11_production_open, linuxPackages_zen.nvidia_x11_stable_open)
- linuxPackages_zen.nvidia_x11_legacy535 (linuxKernel.packages.linux_zen.nvidia_x11_legacy535)
- linuxPackages_zen.nvidia_x11_legacy535.bin (linuxKernel.packages.linux_zen.nvidia_x11_legacy535.bin)
- linuxPackages_zen.nvidia_x11_legacy535.firmware (linuxKernel.packages.linux_zen.nvidia_x11_legacy535.firmware)
- linuxPackages_zen.nvidia_x11_legacy535.lib32 (linuxKernel.packages.linux_zen.nvidia_x11_legacy535.lib32)
- linuxPackages_zen.nxp-pn5xx (linuxKernel.packages.linux_zen.nxp-pn5xx)
- linuxPackages_zen.openrazer (linuxKernel.packages.linux_zen.openrazer)
- linuxPackages_zen.opensnitch-ebpf (linuxKernel.packages.linux_zen.opensnitch-ebpf)
- linuxPackages_zen.perf (linuxKernel.packages.linux_zen.perf)
- linuxPackages_zen.perf.debug (linuxKernel.packages.linux_zen.perf.debug)
- linuxPackages_zen.ply (linuxKernel.packages.linux_zen.ply)
- linuxPackages_zen.prl-tools (linuxKernel.packages.linux_zen.prl-tools)
- linuxPackages_zen.qc71_laptop (linuxKernel.packages.linux_zen.qc71_laptop)
- linuxPackages_zen.r8125 (linuxKernel.packages.linux_zen.r8125)
- linuxPackages_zen.rr-zen_workaround (linuxKernel.packages.linux_zen.rr-zen_workaround)
- linuxPackages_zen.rtw88 (linuxKernel.packages.linux_zen.rtw88)
- linuxPackages_zen.ryzen-smu (linuxKernel.packages.linux_zen.ryzen-smu)
- linuxPackages_zen.shufflecake (linuxKernel.packages.linux_zen.shufflecake)
- linuxPackages_zen.shufflecake.bin (linuxKernel.packages.linux_zen.shufflecake.bin)
- linuxPackages_zen.system76 (linuxKernel.packages.linux_zen.system76)
- linuxPackages_zen.system76-acpi (linuxKernel.packages.linux_zen.system76-acpi)
- linuxPackages_zen.system76-io (linuxKernel.packages.linux_zen.system76-io)
- linuxPackages_zen.systemtap (linuxKernel.packages.linux_zen.systemtap)
- linuxPackages_zen.tmon (linuxKernel.packages.linux_zen.tmon)
- linuxPackages_zen.tp_smapi (linuxKernel.packages.linux_zen.tp_smapi)
- linuxPackages_zen.trelay (linuxKernel.packages.linux_zen.trelay)
- linuxPackages_zen.tsme-test (linuxKernel.packages.linux_zen.tsme-test)
- linuxPackages_zen.turbostat (linuxKernel.packages.linux_zen.turbostat)
- linuxPackages_zen.tuxedo-drivers (linuxKernel.packages.linux_zen.tuxedo-drivers)
- linuxPackages_zen.universal-pidff (linuxKernel.packages.linux_zen.universal-pidff)
- linuxPackages_zen.usbip (linuxKernel.packages.linux_zen.usbip)
- linuxPackages_zen.v86d (linuxKernel.packages.linux_zen.v86d)
- linuxPackages_zen.veikk-linux-driver (linuxKernel.packages.linux_zen.veikk-linux-driver)
- linuxPackages_zen.vendor-reset (linuxKernel.packages.linux_zen.vendor-reset)
- linuxPackages_zen.vhba (linuxKernel.packages.linux_zen.vhba)
- linuxPackages_zen.virtio_vmmci (linuxKernel.packages.linux_zen.virtio_vmmci)
- linuxPackages_zen.virtualbox (linuxKernel.packages.linux_zen.virtualbox)
- linuxPackages_zen.x86_energy_perf_policy (linuxKernel.packages.linux_zen.x86_energy_perf_policy)
- linuxPackages_zen.zenergy (linuxKernel.packages.linux_zen.zenergy)
- linuxPackages_zen.zenpower (linuxKernel.packages.linux_zen.zenpower)

---
WARNING: Some logs were not included in this report: there were too many.
