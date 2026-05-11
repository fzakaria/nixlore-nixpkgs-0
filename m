From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_xanmod, linux_xanmod_latest: 2026-05-11
Date: Mon, 11 May 2026 23:48:35 +0000
Message-ID: <519150.c4426081826@nixpkgs.nixlore.dev>
In-Reply-To: <519150@nixpkgs.nixlore.dev>
References: <519150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519150#issuecomment-4426081826
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 519150`
Commit: `5db98c70f1979d05c8c3a9e059a9270574fb5d62`

---
### `x86_64-linux`

  :fast_forward: 6 packages marked as broken and skipped:

- linuxKernel.packages.linux_xanmod.broadcom_sta
- linuxKernel.packages.linux_xanmod_latest.broadcom_sta
- linuxKernel.packages.linux_xanmod_stable.broadcom_sta
- linuxPackages_xanmod.broadcom_sta
- linuxPackages_xanmod_latest.broadcom_sta
- linuxPackages_xanmod_stable.broadcom_sta

  :x: 15 packages failed to build:

- linuxPackages_xanmod.lttng-modules (linuxKernel.packages.linux_xanmod.lttng-modules)
- linuxPackages_xanmod.mbp2018-bridge-drv (linuxKernel.packages.linux_xanmod.mbp2018-bridge-drv)
- linuxPackages_xanmod.vmm_clock (linuxKernel.packages.linux_xanmod.vmm_clock)
- linuxPackages_xanmod_latest.apfs (linuxKernel.packages.linux_xanmod_latest.apfs, linuxPackages_xanmod_stable.apfs)
- linuxPackages_xanmod_latest.drbd (linuxKernel.packages.linux_xanmod_latest.drbd, linuxPackages_xanmod_stable.drbd)
- linuxPackages_xanmod_latest.facetimehd (linuxKernel.packages.linux_xanmod_latest.facetimehd, linuxPackages_xanmod_stable.facetimehd)
- linuxPackages_xanmod_latest.lkrg (linuxKernel.packages.linux_xanmod_latest.lkrg, linuxPackages_xanmod_stable.lkrg)
- linuxPackages_xanmod_latest.lttng-modules (linuxKernel.packages.linux_xanmod_latest.lttng-modules, linuxPackages_xanmod_stable.lttng-modules)
- linuxPackages_xanmod_latest.mbp2018-bridge-drv (linuxKernel.packages.linux_xanmod_latest.mbp2018-bridge-drv, linuxPackages_xanmod_stable.mbp2018-bridge-drv)
- linuxPackages_xanmod_latest.nullfs (linuxKernel.packages.linux_xanmod_latest.nullfs, linuxPackages_xanmod_stable.nullfs)
- linuxPackages_xanmod_latest.shufflecake (linuxKernel.packages.linux_xanmod_latest.shufflecake, linuxPackages_xanmod_stable.shufflecake)
- linuxPackages_xanmod_latest.shufflecake.bin (linuxKernel.packages.linux_xanmod_latest.shufflecake.bin, linuxPackages_xanmod_stable.shufflecake.bin)
- linuxPackages_xanmod_latest.tsme-test (linuxKernel.packages.linux_xanmod_latest.tsme-test, linuxPackages_xanmod_stable.tsme-test)
- linuxPackages_xanmod_latest.vhba (linuxKernel.packages.linux_xanmod_latest.vhba, linuxPackages_xanmod_stable.vhba)
- linuxPackages_xanmod_latest.vmm_clock (linuxKernel.packages.linux_xanmod_latest.vmm_clock, linuxPackages_xanmod_stable.vmm_clock)

  :white_check_mark: 217 packages built:

- linux_xanmod (linuxPackages_xanmod.kernel)
- linux_xanmod.dev (linuxPackages_xanmod.kernel.dev)
- linux_xanmod.modules (linuxPackages_xanmod.kernel.modules)
- linux_xanmod_latest (linuxPackages_xanmod_latest.kernel, linux_xanmod_stable)
- linux_xanmod_latest.dev (linuxPackages_xanmod_latest.kernel.dev, linux_xanmod_stable.dev)
- linux_xanmod_latest.modules (linuxPackages_xanmod_latest.kernel.modules, linux_xanmod_stable.modules)
- linuxPackages_xanmod.acer-wmi-battery (linuxKernel.packages.linux_xanmod.acer-wmi-battery)
- linuxPackages_xanmod.acpi_call (linuxKernel.packages.linux_xanmod.acpi_call)
- linuxPackages_xanmod.ajantv2 (linuxKernel.packages.linux_xanmod.ajantv2)
- linuxPackages_xanmod.akvcam (linuxKernel.packages.linux_xanmod.akvcam)
- linuxPackages_xanmod.amdgpu-i2c (linuxKernel.packages.linux_xanmod.amdgpu-i2c)
- linuxPackages_xanmod.amneziawg (linuxKernel.packages.linux_xanmod.amneziawg)
- linuxPackages_xanmod.apfs (linuxKernel.packages.linux_xanmod.apfs)
- linuxPackages_xanmod.asus-ec-sensors (linuxKernel.packages.linux_xanmod.asus-ec-sensors)
- linuxPackages_xanmod.batman_adv (linuxKernel.packages.linux_xanmod.batman_adv)
- linuxPackages_xanmod.bbswitch (linuxKernel.packages.linux_xanmod.bbswitch)
- linuxPackages_xanmod.bcachefs (linuxKernel.packages.linux_xanmod.bcachefs)
- linuxPackages_xanmod.ch9344 (linuxKernel.packages.linux_xanmod.ch9344)
- linuxPackages_xanmod.chipsec (linuxKernel.packages.linux_xanmod.chipsec)
- linuxPackages_xanmod.chipsec.dist (linuxKernel.packages.linux_xanmod.chipsec.dist)
- linuxPackages_xanmod.corefreq (linuxKernel.packages.linux_xanmod.corefreq)
- linuxPackages_xanmod.cpupower (linuxKernel.packages.linux_xanmod.cpupower)
- linuxPackages_xanmod.cryptodev (linuxKernel.packages.linux_xanmod.cryptodev)
- linuxPackages_xanmod.ddcci-driver (linuxKernel.packages.linux_xanmod.ddcci-driver)
- linuxPackages_xanmod.decklink (linuxKernel.packages.linux_xanmod.decklink)
- linuxPackages_xanmod.digimend (linuxKernel.packages.linux_xanmod.digimend)
- linuxPackages_xanmod.dpdk-kmods (linuxKernel.packages.linux_xanmod.dpdk-kmods)
- linuxPackages_xanmod.drbd (linuxKernel.packages.linux_xanmod.drbd)
- linuxPackages_xanmod.ecapture (linuxKernel.packages.linux_xanmod.ecapture)
- linuxPackages_xanmod.ena (linuxKernel.packages.linux_xanmod.ena)
- linuxPackages_xanmod.evdi (linuxKernel.packages.linux_xanmod.evdi)
- linuxPackages_xanmod.facetimehd (linuxKernel.packages.linux_xanmod.facetimehd)
- linuxPackages_xanmod.fanout (linuxKernel.packages.linux_xanmod.fanout)
- linuxPackages_xanmod.framework-laptop-kmod (linuxKernel.packages.linux_xanmod.framework-laptop-kmod)
- linuxPackages_xanmod.fwts-efi-runtime (linuxKernel.packages.linux_xanmod.fwts-efi-runtime)
- linuxPackages_xanmod.gasket (linuxKernel.packages.linux_xanmod.gasket)
- linuxPackages_xanmod.gcadapter-oc-kmod (linuxKernel.packages.linux_xanmod.gcadapter-oc-kmod)
- linuxPackages_xanmod.hid-fanatecff (linuxKernel.packages.linux_xanmod.hid-fanatecff)
- linuxPackages_xanmod.hid-ite8291r3 (linuxKernel.packages.linux_xanmod.hid-ite8291r3)
- linuxPackages_xanmod.hid-t150 (linuxKernel.packages.linux_xanmod.hid-t150)
- linuxPackages_xanmod.hid-tmff2 (linuxKernel.packages.linux_xanmod.hid-tmff2)
- linuxPackages_xanmod.hpuefi-mod (linuxKernel.packages.linux_xanmod.hpuefi-mod)
- linuxPackages_xanmod.hyperv-daemons (linuxKernel.packages.linux_xanmod.hyperv-daemons)
- linuxPackages_xanmod.hyperv-daemons.bin (linuxKernel.packages.linux_xanmod.hyperv-daemons.bin)
- linuxPackages_xanmod.hyperv-daemons.lib (linuxKernel.packages.linux_xanmod.hyperv-daemons.lib)
- linuxPackages_xanmod.iio-utils (linuxKernel.packages.linux_xanmod.iio-utils)
- linuxPackages_xanmod.ipu6-drivers (linuxKernel.packages.linux_xanmod.ipu6-drivers)
- linuxPackages_xanmod.it87 (linuxKernel.packages.linux_xanmod.it87)
- linuxPackages_xanmod.jool (linuxKernel.packages.linux_xanmod.jool)
- linuxPackages_xanmod.kvmfr (linuxKernel.packages.linux_xanmod.kvmfr)
- linuxPackages_xanmod.lenovo-legion-module (linuxKernel.packages.linux_xanmod.lenovo-legion-module)
- linuxPackages_xanmod.linux-gpib (linuxKernel.packages.linux_xanmod.linux-gpib)
- linuxPackages_xanmod.liquidtux (linuxKernel.packages.linux_xanmod.liquidtux)
- linuxPackages_xanmod.lkrg (linuxKernel.packages.linux_xanmod.lkrg)
- linuxPackages_xanmod.mdio-netlink (linuxKernel.packages.linux_xanmod.mdio-netlink)
- linuxPackages_xanmod.msi-ec (linuxKernel.packages.linux_xanmod.msi-ec)
- linuxPackages_xanmod.mstflint_access (linuxKernel.packages.linux_xanmod.mstflint_access)
- linuxPackages_xanmod.nct6687d (linuxKernel.packages.linux_xanmod.nct6687d)
- linuxPackages_xanmod.netatop (linuxKernel.packages.linux_xanmod.netatop)
- linuxPackages_xanmod.new-lg4ff (linuxKernel.packages.linux_xanmod.new-lg4ff)
- linuxPackages_xanmod.nullfs (linuxKernel.packages.linux_xanmod.nullfs)
- linuxPackages_xanmod.nvidia_x11_beta_open (linuxKernel.packages.linux_xanmod.nvidia_x11_beta_open)
- linuxPackages_xanmod.nvidia_x11_latest_open (linuxKernel.packages.linux_xanmod.nvidia_x11_latest_open, linuxPackages_xanmod.nvidia_x11_production_open, linuxPackages_xanmod.nvidia_x11_stable_open)
- linuxPackages_xanmod.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_xanmod.nvidia_x11_vulkan_beta_open)
- linuxPackages_xanmod.nxp-pn5xx (linuxKernel.packages.linux_xanmod.nxp-pn5xx)
- linuxPackages_xanmod.openafs (linuxKernel.packages.linux_xanmod.openafs, linuxPackages_xanmod.openafs_1_8)
- linuxPackages_xanmod.openrazer (linuxKernel.packages.linux_xanmod.openrazer)
- linuxPackages_xanmod.opensnitch-ebpf (linuxKernel.packages.linux_xanmod.opensnitch-ebpf)
- linuxPackages_xanmod.ply (linuxKernel.packages.linux_xanmod.ply)
- linuxPackages_xanmod.qc71_laptop (linuxKernel.packages.linux_xanmod.qc71_laptop)
- linuxPackages_xanmod.r8125 (linuxKernel.packages.linux_xanmod.r8125)
- linuxPackages_xanmod.r8168 (linuxKernel.packages.linux_xanmod.r8168)
- linuxPackages_xanmod.rr-zen_workaround (linuxKernel.packages.linux_xanmod.rr-zen_workaround)
- linuxPackages_xanmod.rtl8189es (linuxKernel.packages.linux_xanmod.rtl8189es)
- linuxPackages_xanmod.rtl8189fs (linuxKernel.packages.linux_xanmod.rtl8189fs)
- linuxPackages_xanmod.rtl8821ce (linuxKernel.packages.linux_xanmod.rtl8821ce)
- linuxPackages_xanmod.rtl8821cu (linuxKernel.packages.linux_xanmod.rtl8821cu)
- linuxPackages_xanmod.rtl88x2bu (linuxKernel.packages.linux_xanmod.rtl88x2bu)
- linuxPackages_xanmod.rtw88 (linuxKernel.packages.linux_xanmod.rtw88)
- linuxPackages_xanmod.rust-out-of-tree-module (linuxKernel.packages.linux_xanmod.rust-out-of-tree-module)
- linuxPackages_xanmod.ryzen-smu (linuxKernel.packages.linux_xanmod.ryzen-smu)
- linuxPackages_xanmod.sheep-net (linuxKernel.packages.linux_xanmod.sheep-net)
- linuxPackages_xanmod.shufflecake (linuxKernel.packages.linux_xanmod.shufflecake)
- linuxPackages_xanmod.shufflecake.bin (linuxKernel.packages.linux_xanmod.shufflecake.bin)
- linuxPackages_xanmod.sysdig (linuxKernel.packages.linux_xanmod.sysdig)
- linuxPackages_xanmod.system76 (linuxKernel.packages.linux_xanmod.system76)
- linuxPackages_xanmod.system76-acpi (linuxKernel.packages.linux_xanmod.system76-acpi)
- linuxPackages_xanmod.system76-io (linuxKernel.packages.linux_xanmod.system76-io)
- linuxPackages_xanmod.systemtap (linuxKernel.packages.linux_xanmod.systemtap)
- linuxPackages_xanmod.tmon (linuxKernel.packages.linux_xanmod.tmon)
- linuxPackages_xanmod.tp_smapi (linuxKernel.packages.linux_xanmod.tp_smapi)
- linuxPackages_xanmod.trelay (linuxKernel.packages.linux_xanmod.trelay)
- linuxPackages_xanmod.tsme-test (linuxKernel.packages.linux_xanmod.tsme-test)
- linuxPackages_xanmod.tt-kmd (linuxKernel.packages.linux_xanmod.tt-kmd)
- linuxPackages_xanmod.turbostat (linuxKernel.packages.linux_xanmod.turbostat)
- linuxPackages_xanmod.tuxedo-drivers (linuxKernel.packages.linux_xanmod.tuxedo-drivers)
- linuxPackages_xanmod.universal-pidff (linuxKernel.packages.linux_xanmod.universal-pidff)
- linuxPackages_xanmod.usbip (linuxKernel.packages.linux_xanmod.usbip)
- linuxPackages_xanmod.v4l2loopback (linuxKernel.packages.linux_xanmod.v4l2loopback)
- linuxPackages_xanmod.v4l2loopback.bin (linuxKernel.packages.linux_xanmod.v4l2loopback.bin)
- linuxPackages_xanmod.v86d (linuxKernel.packages.linux_xanmod.v86d)
- linuxPackages_xanmod.veikk-linux-driver (linuxKernel.packages.linux_xanmod.veikk-linux-driver)
- linuxPackages_xanmod.vendor-reset (linuxKernel.packages.linux_xanmod.vendor-reset)
- linuxPackages_xanmod.vhba (linuxKernel.packages.linux_xanmod.vhba)
- linuxPackages_xanmod.virtio_vmmci (linuxKernel.packages.linux_xanmod.virtio_vmmci)
- linuxPackages_xanmod.virtualbox (linuxKernel.packages.linux_xanmod.virtualbox)
- linuxPackages_xanmod.virtualboxGuestAdditions (linuxKernel.packages.linux_xanmod.virtualboxGuestAdditions)
- linuxPackages_xanmod.vmware (linuxKernel.packages.linux_xanmod.vmware)
- linuxPackages_xanmod.x86_energy_perf_policy (linuxKernel.packages.linux_xanmod.x86_energy_perf_policy)
- linuxPackages_xanmod.xone (linuxKernel.packages.linux_xanmod.xone)
- linuxPackages_xanmod.xpad-noone (linuxKernel.packages.linux_xanmod.xpad-noone)
- linuxPackages_xanmod.xpadneo (linuxKernel.packages.linux_xanmod.xpadneo)
- linuxPackages_xanmod.yt6801 (linuxKernel.packages.linux_xanmod.yt6801)
- linuxPackages_xanmod.zenergy (linuxKernel.packages.linux_xanmod.zenergy)
- linuxPackages_xanmod.zenpower (linuxKernel.packages.linux_xanmod.zenpower)
- linuxPackages_xanmod.zfs_2_3 (linuxKernel.packages.linux_xanmod.zfs_2_3)
- linuxPackages_xanmod.zfs_2_4 (linuxKernel.packages.linux_xanmod.zfs_2_4, linuxPackages_xanmod.zfs_unstable)
- linuxPackages_xanmod_latest.acer-wmi-battery (linuxKernel.packages.linux_xanmod_latest.acer-wmi-battery, linuxPackages_xanmod_stable.acer-wmi-battery)
- linuxPackages_xanmod_latest.acpi_call (linuxKernel.packages.linux_xanmod_latest.acpi_call, linuxPackages_xanmod_stable.acpi_call)
- linuxPackages_xanmod_latest.ajantv2 (linuxKernel.packages.linux_xanmod_latest.ajantv2, linuxPackages_xanmod_stable.ajantv2)
- linuxPackages_xanmod_latest.akvcam (linuxKernel.packages.linux_xanmod_latest.akvcam, linuxPackages_xanmod_stable.akvcam)
- linuxPackages_xanmod_latest.amdgpu-i2c (linuxKernel.packages.linux_xanmod_latest.amdgpu-i2c, linuxPackages_xanmod_stable.amdgpu-i2c)
- linuxPackages_xanmod_latest.amneziawg (linuxKernel.packages.linux_xanmod_latest.amneziawg, linuxPackages_xanmod_stable.amneziawg)
- linuxPackages_xanmod_latest.asus-ec-sensors (linuxKernel.packages.linux_xanmod_latest.asus-ec-sensors, linuxPackages_xanmod_stable.asus-ec-sensors)
- linuxPackages_xanmod_latest.batman_adv (linuxKernel.packages.linux_xanmod_latest.batman_adv, linuxPackages_xanmod_stable.batman_adv)
- linuxPackages_xanmod_latest.bbswitch (linuxKernel.packages.linux_xanmod_latest.bbswitch, linuxPackages_xanmod_stable.bbswitch)
- linuxPackages_xanmod_latest.bcachefs (linuxKernel.packages.linux_xanmod_latest.bcachefs, linuxPackages_xanmod_stable.bcachefs)
- linuxPackages_xanmod_latest.ch9344 (linuxKernel.packages.linux_xanmod_latest.ch9344, linuxPackages_xanmod_stable.ch9344)
- linuxPackages_xanmod_latest.chipsec (linuxKernel.packages.linux_xanmod_latest.chipsec, linuxPackages_xanmod_stable.chipsec)
- linuxPackages_xanmod_latest.chipsec.dist (linuxKernel.packages.linux_xanmod_latest.chipsec.dist, linuxPackages_xanmod_stable.chipsec.dist)
- linuxPackages_xanmod_latest.corefreq (linuxKernel.packages.linux_xanmod_latest.corefreq, linuxPackages_xanmod_stable.corefreq)
- linuxPackages_xanmod_latest.cpupower (linuxKernel.packages.linux_xanmod_latest.cpupower, linuxPackages_xanmod_stable.cpupower)
- linuxPackages_xanmod_latest.cryptodev (linuxKernel.packages.linux_xanmod_latest.cryptodev, linuxPackages_xanmod_stable.cryptodev)
- linuxPackages_xanmod_latest.ddcci-driver (linuxKernel.packages.linux_xanmod_latest.ddcci-driver, linuxPackages_xanmod_stable.ddcci-driver)
- linuxPackages_xanmod_latest.decklink (linuxKernel.packages.linux_xanmod_latest.decklink, linuxPackages_xanmod_stable.decklink)
- linuxPackages_xanmod_latest.digimend (linuxKernel.packages.linux_xanmod_latest.digimend, linuxPackages_xanmod_stable.digimend)
- linuxPackages_xanmod_latest.dpdk-kmods (linuxKernel.packages.linux_xanmod_latest.dpdk-kmods, linuxPackages_xanmod_stable.dpdk-kmods)
- linuxPackages_xanmod_latest.ecapture (linuxKernel.packages.linux_xanmod_latest.ecapture, linuxPackages_xanmod_stable.ecapture)
- linuxPackages_xanmod_latest.ena (linuxKernel.packages.linux_xanmod_latest.ena, linuxPackages_xanmod_stable.ena)
- linuxPackages_xanmod_latest.evdi (linuxKernel.packages.linux_xanmod_latest.evdi, linuxPackages_xanmod_stable.evdi)
- linuxPackages_xanmod_latest.fanout (linuxKernel.packages.linux_xanmod_latest.fanout, linuxPackages_xanmod_stable.fanout)
- linuxPackages_xanmod_latest.framework-laptop-kmod (linuxKernel.packages.linux_xanmod_latest.framework-laptop-kmod, linuxPackages_xanmod_stable.framework-laptop-kmod)
- linuxPackages_xanmod_latest.fwts-efi-runtime (linuxKernel.packages.linux_xanmod_latest.fwts-efi-runtime, linuxPackages_xanmod_stable.fwts-efi-runtime)
- linuxPackages_xanmod_latest.gasket (linuxKernel.packages.linux_xanmod_latest.gasket, linuxPackages_xanmod_stable.gasket)
- linuxPackages_xanmod_latest.gcadapter-oc-kmod (linuxKernel.packages.linux_xanmod_latest.gcadapter-oc-kmod, linuxPackages_xanmod_stable.gcadapter-oc-kmod)
- linuxPackages_xanmod_latest.hid-fanatecff (linuxKernel.packages.linux_xanmod_latest.hid-fanatecff, linuxPackages_xanmod_stable.hid-fanatecff)
- linuxPackages_xanmod_latest.hid-ite8291r3 (linuxKernel.packages.linux_xanmod_latest.hid-ite8291r3, linuxPackages_xanmod_stable.hid-ite8291r3)
- linuxPackages_xanmod_latest.hid-t150 (linuxKernel.packages.linux_xanmod_latest.hid-t150, linuxPackages_xanmod_stable.hid-t150)
- linuxPackages_xanmod_latest.hid-tmff2 (linuxKernel.packages.linux_xanmod_latest.hid-tmff2, linuxPackages_xanmod_stable.hid-tmff2)
- linuxPackages_xanmod_latest.hpuefi-mod (linuxKernel.packages.linux_xanmod_latest.hpuefi-mod, linuxPackages_xanmod_stable.hpuefi-mod)
- linuxPackages_xanmod_latest.hyperv-daemons (linuxKernel.packages.linux_xanmod_latest.hyperv-daemons, linuxPackages_xanmod_stable.hyperv-daemons)
- linuxPackages_xanmod_latest.hyperv-daemons.bin (linuxKernel.packages.linux_xanmod_latest.hyperv-daemons.bin, linuxPackages_xanmod_stable.hyperv-daemons.bin)
- linuxPackages_xanmod_latest.hyperv-daemons.lib (linuxKernel.packages.linux_xanmod_latest.hyperv-daemons.lib, linuxPackages_xanmod_stable.hyperv-daemons.lib)
- linuxPackages_xanmod_latest.iio-utils (linuxKernel.packages.linux_xanmod_latest.iio-utils, linuxPackages_xanmod_stable.iio-utils)
- linuxPackages_xanmod_latest.ipu6-drivers (linuxKernel.packages.linux_xanmod_latest.ipu6-drivers, linuxPackages_xanmod_stable.ipu6-drivers)
- linuxPackages_xanmod_latest.it87 (linuxKernel.packages.linux_xanmod_latest.it87, linuxPackages_xanmod_stable.it87)
- linuxPackages_xanmod_latest.jool (linuxKernel.packages.linux_xanmod_latest.jool, linuxPackages_xanmod_stable.jool)
- linuxPackages_xanmod_latest.kvmfr (linuxKernel.packages.linux_xanmod_latest.kvmfr, linuxPackages_xanmod_stable.kvmfr)
- linuxPackages_xanmod_latest.lenovo-legion-module (linuxKernel.packages.linux_xanmod_latest.lenovo-legion-module, linuxPackages_xanmod_stable.lenovo-legion-module)
- linuxPackages_xanmod_latest.linux-gpib (linuxKernel.packages.linux_xanmod_latest.linux-gpib, linuxPackages_xanmod_stable.linux-gpib)
- linuxPackages_xanmod_latest.liquidtux (linuxKernel.packages.linux_xanmod_latest.liquidtux, linuxPackages_xanmod_stable.liquidtux)
- linuxPackages_xanmod_latest.mdio-netlink (linuxKernel.packages.linux_xanmod_latest.mdio-netlink, linuxPackages_xanmod_stable.mdio-netlink)
- linuxPackages_xanmod_latest.msi-ec (linuxKernel.packages.linux_xanmod_latest.msi-ec, linuxPackages_xanmod_stable.msi-ec)
- linuxPackages_xanmod_latest.mstflint_access (linuxKernel.packages.linux_xanmod_latest.mstflint_access, linuxPackages_xanmod_stable.mstflint_access)
- linuxPackages_xanmod_latest.nct6687d (linuxKernel.packages.linux_xanmod_latest.nct6687d, linuxPackages_xanmod_stable.nct6687d)
- linuxPackages_xanmod_latest.netatop (linuxKernel.packages.linux_xanmod_latest.netatop, linuxPackages_xanmod_stable.netatop)
- linuxPackages_xanmod_latest.new-lg4ff (linuxKernel.packages.linux_xanmod_latest.new-lg4ff, linuxPackages_xanmod_stable.new-lg4ff)
- linuxPackages_xanmod_latest.nvidia_x11_beta_open (linuxKernel.packages.linux_xanmod_latest.nvidia_x11_beta_open, linuxPackages_xanmod_stable.nvidia_x11_beta_open)
- linuxPackages_xanmod_latest.nvidia_x11_latest_open (linuxKernel.packages.linux_xanmod_latest.nvidia_x11_latest_open, linuxPackages_xanmod_latest.nvidia_x11_production_open, linuxPackages_xanmod_latest.nvidia_x11_stable_open, linuxPackages_xanmod_stable.nvidia_x11_latest_open, linuxPackages_xanmod_stable.nvidia_x11_production_open, linuxPackages_xanmod_stable.nvidia_x11_stable_open)
- linuxPackages_xanmod_latest.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_xanmod_latest.nvidia_x11_vulkan_beta_open, linuxPackages_xanmod_stable.nvidia_x11_vulkan_beta_open)
- linuxPackages_xanmod_latest.nxp-pn5xx (linuxKernel.packages.linux_xanmod_latest.nxp-pn5xx, linuxPackages_xanmod_stable.nxp-pn5xx)
- linuxPackages_xanmod_latest.openafs (linuxKernel.packages.linux_xanmod_latest.openafs, linuxPackages_xanmod_latest.openafs_1_8, linuxPackages_xanmod_stable.openafs, linuxPackages_xanmod_stable.openafs_1_8)
- linuxPackages_xanmod_latest.openrazer (linuxKernel.packages.linux_xanmod_latest.openrazer, linuxPackages_xanmod_stable.openrazer)
- linuxPackages_xanmod_latest.opensnitch-ebpf (linuxKernel.packages.linux_xanmod_latest.opensnitch-ebpf, linuxPackages_xanmod_stable.opensnitch-ebpf)
- linuxPackages_xanmod_latest.ply (linuxKernel.packages.linux_xanmod_latest.ply, linuxPackages_xanmod_stable.ply)
- linuxPackages_xanmod_latest.qc71_laptop (linuxKernel.packages.linux_xanmod_latest.qc71_laptop, linuxPackages_xanmod_stable.qc71_laptop)
- linuxPackages_xanmod_latest.r8125 (linuxKernel.packages.linux_xanmod_latest.r8125, linuxPackages_xanmod_stable.r8125)
- linuxPackages_xanmod_latest.r8168 (linuxKernel.packages.linux_xanmod_latest.r8168, linuxPackages_xanmod_stable.r8168)
- linuxPackages_xanmod_latest.rr-zen_workaround (linuxKernel.packages.linux_xanmod_latest.rr-zen_workaround, linuxPackages_xanmod_stable.rr-zen_workaround)
- linuxPackages_xanmod_latest.rtl8189es (linuxKernel.packages.linux_xanmod_latest.rtl8189es, linuxPackages_xanmod_stable.rtl8189es)
- linuxPackages_xanmod_latest.rtl8189fs (linuxKernel.packages.linux_xanmod_latest.rtl8189fs, linuxPackages_xanmod_stable.rtl8189fs)
- linuxPackages_xanmod_latest.rtl8821ce (linuxKernel.packages.linux_xanmod_latest.rtl8821ce, linuxPackages_xanmod_stable.rtl8821ce)
- linuxPackages_xanmod_latest.rtl8821cu (linuxKernel.packages.linux_xanmod_latest.rtl8821cu, linuxPackages_xanmod_stable.rtl8821cu)
- linuxPackages_xanmod_latest.rtl88x2bu (linuxKernel.packages.linux_xanmod_latest.rtl88x2bu, linuxPackages_xanmod_stable.rtl88x2bu)
- linuxPackages_xanmod_latest.rtw88 (linuxKernel.packages.linux_xanmod_latest.rtw88, linuxPackages_xanmod_stable.rtw88)
- linuxPackages_xanmod_latest.rust-out-of-tree-module (linuxKernel.packages.linux_xanmod_latest.rust-out-of-tree-module, linuxPackages_xanmod_stable.rust-out-of-tree-module)
- linuxPackages_xanmod_latest.ryzen-smu (linuxKernel.packages.linux_xanmod_latest.ryzen-smu, linuxPackages_xanmod_stable.ryzen-smu)
- linuxPackages_xanmod_latest.sheep-net (linuxKernel.packages.linux_xanmod_latest.sheep-net, linuxPackages_xanmod_stable.sheep-net)
- linuxPackages_xanmod_latest.sysdig (linuxKernel.packages.linux_xanmod_latest.sysdig, linuxPackages_xanmod_stable.sysdig)
- linuxPackages_xanmod_latest.system76 (linuxKernel.packages.linux_xanmod_latest.system76, linuxPackages_xanmod_stable.system76)
- linuxPackages_xanmod_latest.system76-acpi (linuxKernel.packages.linux_xanmod_latest.system76-acpi, linuxPackages_xanmod_stable.system76-acpi)
- linuxPackages_xanmod_latest.system76-io (linuxKernel.packages.linux_xanmod_latest.system76-io, linuxPackages_xanmod_stable.system76-io)
- linuxPackages_xanmod_latest.systemtap (linuxKernel.packages.linux_xanmod_latest.systemtap, linuxPackages_xanmod_stable.systemtap)
- linuxPackages_xanmod_latest.tmon (linuxKernel.packages.linux_xanmod_latest.tmon, linuxPackages_xanmod_stable.tmon)
- linuxPackages_xanmod_latest.tp_smapi (linuxKernel.packages.linux_xanmod_latest.tp_smapi, linuxPackages_xanmod_stable.tp_smapi)
- linuxPackages_xanmod_latest.trelay (linuxKernel.packages.linux_xanmod_latest.trelay, linuxPackages_xanmod_stable.trelay)
- linuxPackages_xanmod_latest.tt-kmd (linuxKernel.packages.linux_xanmod_latest.tt-kmd, linuxPackages_xanmod_stable.tt-kmd)
- linuxPackages_xanmod_latest.turbostat (linuxKernel.packages.linux_xanmod_latest.turbostat, linuxPackages_xanmod_stable.turbostat)
- linuxPackages_xanmod_latest.tuxedo-drivers (linuxKernel.packages.linux_xanmod_latest.tuxedo-drivers, linuxPackages_xanmod_stable.tuxedo-drivers)
- linuxPackages_xanmod_latest.universal-pidff (linuxKernel.packages.linux_xanmod_latest.universal-pidff, linuxPackages_xanmod_stable.universal-pidff)
- linuxPackages_xanmod_latest.usbip (linuxKernel.packages.linux_xanmod_latest.usbip, linuxPackages_xanmod_stable.usbip)
- linuxPackages_xanmod_latest.v4l2loopback (linuxKernel.packages.linux_xanmod_latest.v4l2loopback, linuxPackages_xanmod_stable.v4l2loopback)
- linuxPackages_xanmod_latest.v4l2loopback.bin (linuxKernel.packages.linux_xanmod_latest.v4l2loopback.bin, linuxPackages_xanmod_stable.v4l2loopback.bin)
- linuxPackages_xanmod_latest.v86d (linuxKernel.packages.linux_xanmod_latest.v86d, linuxPackages_xanmod_stable.v86d)
- linuxPackages_xanmod_latest.veikk-linux-driver (linuxKernel.packages.linux_xanmod_latest.veikk-linux-driver, linuxPackages_xanmod_stable.veikk-linux-driver)
- linuxPackages_xanmod_latest.vendor-reset (linuxKernel.packages.linux_xanmod_latest.vendor-reset, linuxPackages_xanmod_stable.vendor-reset)
- linuxPackages_xanmod_latest.virtio_vmmci (linuxKernel.packages.linux_xanmod_latest.virtio_vmmci, linuxPackages_xanmod_stable.virtio_vmmci)
- linuxPackages_xanmod_latest.virtualbox (linuxKernel.packages.linux_xanmod_latest.virtualbox, linuxPackages_xanmod_stable.virtualbox)
- linuxPackages_xanmod_latest.virtualboxGuestAdditions (linuxKernel.packages.linux_xanmod_latest.virtualboxGuestAdditions, linuxPackages_xanmod_stable.virtualboxGuestAdditions)
- linuxPackages_xanmod_latest.vmware (linuxKernel.packages.linux_xanmod_latest.vmware, linuxPackages_xanmod_stable.vmware)
- linuxPackages_xanmod_latest.x86_energy_perf_policy (linuxKernel.packages.linux_xanmod_latest.x86_energy_perf_policy, linuxPackages_xanmod_stable.x86_energy_perf_policy)
- linuxPackages_xanmod_latest.xone (linuxKernel.packages.linux_xanmod_latest.xone, linuxPackages_xanmod_stable.xone)
- linuxPackages_xanmod_latest.xpad-noone (linuxKernel.packages.linux_xanmod_latest.xpad-noone, linuxPackages_xanmod_stable.xpad-noone)
- linuxPackages_xanmod_latest.xpadneo (linuxKernel.packages.linux_xanmod_latest.xpadneo, linuxPackages_xanmod_stable.xpadneo)
- linuxPackages_xanmod_latest.yt6801 (linuxKernel.packages.linux_xanmod_latest.yt6801, linuxPackages_xanmod_stable.yt6801)
- linuxPackages_xanmod_latest.zenergy (linuxKernel.packages.linux_xanmod_latest.zenergy, linuxPackages_xanmod_stable.zenergy)
- linuxPackages_xanmod_latest.zenpower (linuxKernel.packages.linux_xanmod_latest.zenpower, linuxPackages_xanmod_stable.zenpower)

---

Error logs: `x86_64-linux`

linuxPackages_xanmod.lttng-modules
<pre>      |         ^~~~~~~~~~~~~~~~~~~~~~~
probes/../../include/lttng/events-write.h:10:9: note: in expansion of macro &#x27;_ctf_integer_ext&#x27;
   10 |         _ctf_integer_ext(_type, _item, _src, __BYTE_ORDER, 10, 0, 0)
      |         ^~~~~~~~~~~~~~~~
probes/../../include/instrumentation/events/btrfs.h:434:17: note: in expansion of macro &#x27;ctf_integer&#x27;
  434 |                 ctf_integer(int, refs, refcount_read(&amp;ordered-&gt;refs))
      |                 ^~~~~~~~~~~
  LD [M]  lib/lttng-counter.o
  CC [M]  probes/lttng-probe-writeback.o
  CC [M]  probes/lttng-kprobes.o
make[5]: *** [/nix/store/k963p326ckax6b9vsyf5r0ajibzgyvhy-linux-xanmod-6.18.29-dev/lib/modules/6.18.29-xanmod1/source/scripts/Makefile.build:287: probes/lttng-probe-btrfs.o] Error 1
make[5]: *** Waiting for unfinished jobs....
make[4]: *** [/nix/store/k963p326ckax6b9vsyf5r0ajibzgyvhy-linux-xanmod-6.18.29-dev/lib/modules/6.18.29-xanmod1/source/scripts/Makefile.build:544: probes] Error 2
make[4]: *** Waiting for unfinished jobs....
make[3]: *** [/nix/store/k963p326ckax6b9vsyf5r0ajibzgyvhy-linux-xanmod-6.18.29-dev/lib/modules/6.18.29-xanmod1/source/Makefile:2027: .] Error 2
make[2]: *** [/nix/store/k963p326ckax6b9vsyf5r0ajibzgyvhy-linux-xanmod-6.18.29-dev/lib/modules/6.18.29-xanmod1/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/build/source/src&#x27;
make[1]: *** [/nix/store/k963p326ckax6b9vsyf5r0ajibzgyvhy-linux-xanmod-6.18.29-dev/lib/modules/6.18.29-xanmod1/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/k963p326ckax6b9vsyf5r0ajibzgyvhy-linux-xanmod-6.18.29-dev/lib/modules/6.18.29-xanmod1/build&#x27;
make: *** [Makefile:31: modules] Error 2</pre>

linuxPackages_xanmod.mbp2018-bridge-drv
<pre>queue.c: In function &#x27;bce_create_cq&#x27;:
queue.c:322:15: error: implicit declaration of function &#x27;ida_simple_get&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
  322 |     int qid = ida_simple_get(&amp;dev-&gt;queue_ida, BCE_QUEUE_USER_MIN, BCE_QUEUE_USER_MAX, GFP_KERNEL);
      |               ^~~~~~~~~~~~~~
make[3]: *** [/nix/store/k963p326ckax6b9vsyf5r0ajibzgyvhy-linux-xanmod-6.18.29-dev/lib/modules/6.18.29-xanmod1/source/scripts/Makefile.build:287: vhci/vhci.o] Error 1
mailbox.c: In function &#x27;bce_timestamp_stop&#x27;:
mailbox.c:124:5: error: implicit declaration of function &#x27;del_timer_sync&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
  124 |     del_timer_sync(&amp;ts-&gt;timer);
      |     ^~~~~~~~~~~~~~
make[3]: *** [/nix/store/k963p326ckax6b9vsyf5r0ajibzgyvhy-linux-xanmod-6.18.29-dev/lib/modules/6.18.29-xanmod1/source/scripts/Makefile.build:287: mailbox.o] Error 1
make[3]: *** [/nix/store/k963p326ckax6b9vsyf5r0ajibzgyvhy-linux-xanmod-6.18.29-dev/lib/modules/6.18.29-xanmod1/source/scripts/Makefile.build:287: audio/audio.o] Error 1
queue.c:332:9: error: implicit declaration of function &#x27;ida_simple_remove&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
  332 |         ida_simple_remove(&amp;dev-&gt;queue_ida, (uint) qid);
      |         ^~~~~~~~~~~~~~~~~
make[3]: *** [/nix/store/k963p326ckax6b9vsyf5r0ajibzgyvhy-linux-xanmod-6.18.29-dev/lib/modules/6.18.29-xanmod1/source/scripts/Makefile.build:287: queue.o] Error 1
make[2]: *** [/nix/store/k963p326ckax6b9vsyf5r0ajibzgyvhy-linux-xanmod-6.18.29-dev/lib/modules/6.18.29-xanmod1/source/Makefile:2027: .] Error 2
make[1]: *** [/nix/store/k963p326ckax6b9vsyf5r0ajibzgyvhy-linux-xanmod-6.18.29-dev/lib/modules/6.18.29-xanmod1/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory &#x27;/build/source&#x27;
make: *** [/nix/store/k963p326ckax6b9vsyf5r0ajibzgyvhy-linux-xanmod-6.18.29-dev/lib/modules/6.18.29-xanmod1/source/Makefile:248: __sub-make] Error 2
make: Leaving directory &#x27;/nix/store/k963p326ckax6b9vsyf5r0ajibzgyvhy-linux-xanmod-6.18.29-dev/lib/modules/6.18.29-xanmod1/build&#x27;</pre>

linuxPackages_xanmod.vmm_clock
<pre>make[2]: Entering directory &#x27;/build/source&#x27;
  CC [M]  vmm_clock_main.o
  CC [M]  pvclock.o
pvclock.c: In function &#x27;pvclock_clocksource_read&#x27;:
pvclock.c:64:17: error: implicit declaration of function &#x27;rdtsc&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
   64 |         delta = rdtsc() - tsc_timestamp;
      |                 ^~~~~
make[4]: *** [/nix/store/k963p326ckax6b9vsyf5r0ajibzgyvhy-linux-xanmod-6.18.29-dev/lib/modules/6.18.29-xanmod1/source/scripts/Makefile.build:287: pvclock.o] Error 1
make[4]: *** Waiting for unfinished jobs....
vmm_clock_main.c: In function &#x27;vmm_detect&#x27;:
vmm_clock_main.c:134:24: error: implicit declaration of function &#x27;hypervisor_cpuid_base&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
  134 |                 return hypervisor_cpuid_base(&quot;OpenBSDVMM58&quot;, 0);
      |                        ^~~~~~~~~~~~~~~~~~~~~
make[4]: *** [/nix/store/k963p326ckax6b9vsyf5r0ajibzgyvhy-linux-xanmod-6.18.29-dev/lib/modules/6.18.29-xanmod1/source/scripts/Makefile.build:287: vmm_clock_main.o] Error 1
make[3]: *** [/nix/store/k963p326ckax6b9vsyf5r0ajibzgyvhy-linux-xanmod-6.18.29-dev/lib/modules/6.18.29-xanmod1/source/Makefile:2027: .] Error 2
make[2]: *** [/nix/store/k963p326ckax6b9vsyf5r0ajibzgyvhy-linux-xanmod-6.18.29-dev/lib/modules/6.18.29-xanmod1/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/build/source&#x27;
make[1]: *** [/nix/store/k963p326ckax6b9vsyf5r0ajibzgyvhy-linux-xanmod-6.18.29-dev/lib/modules/6.18.29-xanmod1/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/k963p326ckax6b9vsyf5r0ajibzgyvhy-linux-xanmod-6.18.29-dev/lib/modules/6.18.29-xanmod1/build&#x27;
make: *** [Makefile:14: module] Error 2</pre>

linuxPackages_xanmod_latest.apfs
<pre>  CC [M]  btree.o
  CC [M]  compress.o
  CC [M]  dir.o
  CC [M]  extents.o
  CC [M]  file.o
file.c:216:27: error: initialization of &#x27;int (*)(struct inode *, enum fs_update_time,  unsigned int)&#x27; from incompatible pointer type &#x27;int (*)(struct inode *, int)&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
  216 |         .update_time    = apfs_update_time,
      |                           ^~~~~~~~~~~~~~~~
file.c:216:27: note: (near initialization for &#x27;apfs_file_inode_operations.update_time&#x27;)
In file included from file.c:6:
apfs.h:1046:12: note: &#x27;apfs_update_time&#x27; declared here
 1046 | extern int apfs_update_time(struct inode *inode, int flags);
      |            ^~~~~~~~~~~~~~~~
make[4]: *** [/nix/store/8bzw3xy2ldfnnd0iql6drmsjq7aqqwn7-linux-xanmod-7.0.6-dev/lib/modules/7.0.6-xanmod1/source/scripts/Makefile.build:289: file.o] Error 1
make[3]: *** [/nix/store/8bzw3xy2ldfnnd0iql6drmsjq7aqqwn7-linux-xanmod-7.0.6-dev/lib/modules/7.0.6-xanmod1/source/Makefile:2111: .] Error 2
make[2]: *** [/nix/store/8bzw3xy2ldfnnd0iql6drmsjq7aqqwn7-linux-xanmod-7.0.6-dev/lib/modules/7.0.6-xanmod1/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/build/source&#x27;
make[1]: *** [/nix/store/8bzw3xy2ldfnnd0iql6drmsjq7aqqwn7-linux-xanmod-7.0.6-dev/lib/modules/7.0.6-xanmod1/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/8bzw3xy2ldfnnd0iql6drmsjq7aqqwn7-linux-xanmod-7.0.6-dev/lib/modules/7.0.6-xanmod1/build&#x27;
make: *** [Makefile:23: default] Error 2</pre>

linuxPackages_xanmod_latest.drbd
<pre>drbd_transport_lb-tcp.c:626:37: note: expected &#x27;struct sockaddr_unsized *&#x27; but argument is of type &#x27;struct sockaddr *&#x27;
drbd_transport_lb-tcp.c:632:40: error: passing argument 2 of &#x27;sock-&gt;ops-&gt;connect&#x27; from incompatible pointer type [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
  632 |         what = &quot;connect&quot;;
      |                                        ^
      |                                        |
      |                                        struct sockaddr *
drbd_transport_lb-tcp.c:632:40: note: expected &#x27;struct sockaddr_unsized *&#x27; but argument is of type &#x27;struct sockaddr *&#x27;
drbd_transport_lb-tcp.c: In function &#x27;dtl_init_listener&#x27;:
drbd_transport_lb-tcp.c:1081:38: error: passing argument 2 of &#x27;s_listen-&gt;ops-&gt;bind&#x27; from incompatible pointer type [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
 1081 |
      |                                      ^
      |                                      |
      |                                      struct sockaddr *
drbd_transport_lb-tcp.c:1081:38: note: expected &#x27;struct sockaddr_unsized *&#x27; but argument is of type &#x27;struct sockaddr *&#x27;
make[4]: *** [/nix/store/8bzw3xy2ldfnnd0iql6drmsjq7aqqwn7-linux-xanmod-7.0.6-dev/lib/modules/7.0.6-xanmod1/source/scripts/Makefile.build:289: drbd_transport_lb-tcp.o] Error 1
make[3]: *** [/nix/store/8bzw3xy2ldfnnd0iql6drmsjq7aqqwn7-linux-xanmod-7.0.6-dev/lib/modules/7.0.6-xanmod1/source/Makefile:2111: .] Error 2
make[2]: *** [/nix/store/8bzw3xy2ldfnnd0iql6drmsjq7aqqwn7-linux-xanmod-7.0.6-dev/lib/modules/7.0.6-xanmod1/source/Makefile:248: __sub-make] Error 2
make[1]: *** [Makefile:248: kbuild] Error 2
make[1]: Leaving directory &#x27;/build/drbd-9.2.16/drbd&#x27;
make: *** [Makefile:131: module] Error 2</pre>

linuxPackages_xanmod_latest.facetimehd
<pre>      |          ^~~~~~~~~~~~
      |          buf_prepare
fthd_v4l2.c:306:35: error: &#x27;vb2_ops_wait_prepare&#x27; undeclared here (not in a function)
  306 |         .wait_prepare           = vb2_ops_wait_prepare,
      |                                   ^~~~~~~~~~~~~~~~~~~~
fthd_v4l2.c:307:10: error: &#x27;struct vb2_ops&#x27; has no member named &#x27;wait_finish&#x27;
  307 |         .wait_finish            = vb2_ops_wait_finish,
      |          ^~~~~~~~~~~
fthd_v4l2.c:307:35: error: &#x27;vb2_ops_wait_finish&#x27; undeclared here (not in a function)
  307 |         .wait_finish            = vb2_ops_wait_finish,
      |                                   ^~~~~~~~~~~~~~~~~~~
fthd_v4l2.c:307:35: warning: excess elements in struct initializer
fthd_v4l2.c:307:35: note: (near initialization for &#x27;vb2_queue_ops&#x27;)
make[4]: *** [/nix/store/8bzw3xy2ldfnnd0iql6drmsjq7aqqwn7-linux-xanmod-7.0.6-dev/lib/modules/7.0.6-xanmod1/source/scripts/Makefile.build:289: fthd_v4l2.o] Error 1
make[3]: *** [/nix/store/8bzw3xy2ldfnnd0iql6drmsjq7aqqwn7-linux-xanmod-7.0.6-dev/lib/modules/7.0.6-xanmod1/source/Makefile:2111: .] Error 2
make[2]: *** [/nix/store/8bzw3xy2ldfnnd0iql6drmsjq7aqqwn7-linux-xanmod-7.0.6-dev/lib/modules/7.0.6-xanmod1/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/build/source&#x27;
make[1]: *** [/nix/store/8bzw3xy2ldfnnd0iql6drmsjq7aqqwn7-linux-xanmod-7.0.6-dev/lib/modules/7.0.6-xanmod1/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/8bzw3xy2ldfnnd0iql6drmsjq7aqqwn7-linux-xanmod-7.0.6-dev/lib/modules/7.0.6-xanmod1/build&#x27;
make: *** [Makefile:12: all] Error 2</pre>

linuxPackages_xanmod_latest.lkrg
<pre>  CC [M]  src/modules/database/arch/x86/p_switch_idt/p_switch_idt.o
  CC [M]  src/modules/database/arch/arm64/p_arm64_metadata.o
  CC [M]  src/modules/database/arch/arm/p_arm_metadata.o
src/modules/net/net.c: In function &#x27;maybe_reconnect&#x27;:
src/modules/net/net.c:143:45: error: passing argument 2 of &#x27;sk-&gt;ops-&gt;connect&#x27; from incompatible pointer type [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
  143 |         switch ((err = sk-&gt;ops-&gt;connect(sk, (struct sockaddr *)&amp;saddr, sizeof(saddr), O_WRONLY))) {
      |                                             ^~~~~~~~~~~~~~~~~~~~~~~~~
      |                                             |
      |                                             struct sockaddr *
src/modules/net/net.c:143:45: note: expected &#x27;struct sockaddr_unsized *&#x27; but argument is of type &#x27;struct sockaddr *&#x27;
  CC [M]  src/modules/database/arch/p_arch_metadata.o
  CC [M]  src/modules/database/JUMP_LABEL/p_arch_jump_label_transform/p_arch_jump_label_transform.o
make[4]: *** [/nix/store/8bzw3xy2ldfnnd0iql6drmsjq7aqqwn7-linux-xanmod-7.0.6-dev/lib/modules/7.0.6-xanmod1/source/scripts/Makefile.build:289: src/modules/net/net.o] Error 1
make[4]: *** Waiting for unfinished jobs....
make[3]: *** [/nix/store/8bzw3xy2ldfnnd0iql6drmsjq7aqqwn7-linux-xanmod-7.0.6-dev/lib/modules/7.0.6-xanmod1/source/Makefile:2111: .] Error 2
make[2]: *** [/nix/store/8bzw3xy2ldfnnd0iql6drmsjq7aqqwn7-linux-xanmod-7.0.6-dev/lib/modules/7.0.6-xanmod1/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/build/source&#x27;
make[1]: *** [/nix/store/8bzw3xy2ldfnnd0iql6drmsjq7aqqwn7-linux-xanmod-7.0.6-dev/lib/modules/7.0.6-xanmod1/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/8bzw3xy2ldfnnd0iql6drmsjq7aqqwn7-linux-xanmod-7.0.6-dev/lib/modules/7.0.6-xanmod1/build&#x27;
make: *** [Makefile:88: all] Error 2</pre>

linuxPackages_xanmod_latest.lttng-modules
<pre>   93 |         _ctf_string(_item, _src, 0, 0)
      |         ^~~~~~~~~~~
probes/../../include/instrumentation/events/asoc.h:134:17: note: in expansion of macro &#x27;ctf_string&#x27;
  134 |                 ctf_string(component, dapm-&gt;component ? dapm-&gt;component-&gt;name : DAPM_COMPONENT_NONE)
      |                 ^~~~~~~~~~
  CC [M]  probes/lttng-probe-regulator.o
  CC [M]  probes/lttng-probe-scsi.o
  LD [M]  lib/lttng-lib-ring-buffer.o
  CC [M]  probes/lttng-probe-vmscan.o
make[5]: *** [/nix/store/8bzw3xy2ldfnnd0iql6drmsjq7aqqwn7-linux-xanmod-7.0.6-dev/lib/modules/7.0.6-xanmod1/source/scripts/Makefile.build:289: probes/lttng-probe-asoc.o] Error 1
make[5]: *** Waiting for unfinished jobs....
  LD [M]  lib/lttng-counter.o
make[4]: *** [/nix/store/8bzw3xy2ldfnnd0iql6drmsjq7aqqwn7-linux-xanmod-7.0.6-dev/lib/modules/7.0.6-xanmod1/source/scripts/Makefile.build:548: probes] Error 2
make[4]: *** Waiting for unfinished jobs....
make[3]: *** [/nix/store/8bzw3xy2ldfnnd0iql6drmsjq7aqqwn7-linux-xanmod-7.0.6-dev/lib/modules/7.0.6-xanmod1/source/Makefile:2111: .] Error 2
make[2]: *** [/nix/store/8bzw3xy2ldfnnd0iql6drmsjq7aqqwn7-linux-xanmod-7.0.6-dev/lib/modules/7.0.6-xanmod1/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/build/source/src&#x27;
make[1]: *** [/nix/store/8bzw3xy2ldfnnd0iql6drmsjq7aqqwn7-linux-xanmod-7.0.6-dev/lib/modules/7.0.6-xanmod1/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/8bzw3xy2ldfnnd0iql6drmsjq7aqqwn7-linux-xanmod-7.0.6-dev/lib/modules/7.0.6-xanmod1/build&#x27;
make: *** [Makefile:31: modules] Error 2</pre>

linuxPackages_xanmod_latest.mbp2018-bridge-drv
<pre>audio/audio.c:652:20: error: too many arguments to function &#x27;class_create&#x27;; expected 1, have 2
  652 |     aaudio_class = class_create(THIS_MODULE, &quot;aaudio&quot;);
      |                    ^~~~~~~~~~~~              ~~~~~~~~
/nix/store/8bzw3xy2ldfnnd0iql6drmsjq7aqqwn7-linux-xanmod-7.0.6-dev/lib/modules/7.0.6-xanmod1/source/include/linux/device/class.h:226:29: note: declared here
  226 | struct class * __must_check class_create(const char *name);
      |                             ^~~~~~~~~~~~
queue.c:332:9: error: implicit declaration of function &#x27;ida_simple_remove&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
  332 |         ida_simple_remove(&amp;dev-&gt;queue_ida, (uint) qid);
      |         ^~~~~~~~~~~~~~~~~
make[3]: *** [/nix/store/8bzw3xy2ldfnnd0iql6drmsjq7aqqwn7-linux-xanmod-7.0.6-dev/lib/modules/7.0.6-xanmod1/source/scripts/Makefile.build:289: pci.o] Error 1
make[3]: *** Waiting for unfinished jobs....
make[3]: *** [/nix/store/8bzw3xy2ldfnnd0iql6drmsjq7aqqwn7-linux-xanmod-7.0.6-dev/lib/modules/7.0.6-xanmod1/source/scripts/Makefile.build:289: mailbox.o] Error 1
make[3]: *** [/nix/store/8bzw3xy2ldfnnd0iql6drmsjq7aqqwn7-linux-xanmod-7.0.6-dev/lib/modules/7.0.6-xanmod1/source/scripts/Makefile.build:289: vhci/vhci.o] Error 1
make[3]: *** [/nix/store/8bzw3xy2ldfnnd0iql6drmsjq7aqqwn7-linux-xanmod-7.0.6-dev/lib/modules/7.0.6-xanmod1/source/scripts/Makefile.build:289: queue.o] Error 1
make[3]: *** [/nix/store/8bzw3xy2ldfnnd0iql6drmsjq7aqqwn7-linux-xanmod-7.0.6-dev/lib/modules/7.0.6-xanmod1/source/scripts/Makefile.build:289: audio/audio.o] Error 1
make[2]: *** [/nix/store/8bzw3xy2ldfnnd0iql6drmsjq7aqqwn7-linux-xanmod-7.0.6-dev/lib/modules/7.0.6-xanmod1/source/Makefile:2111: .] Error 2
make[1]: *** [/nix/store/8bzw3xy2ldfnnd0iql6drmsjq7aqqwn7-linux-xanmod-7.0.6-dev/lib/modules/7.0.6-xanmod1/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory &#x27;/build/source&#x27;
make: *** [/nix/store/8bzw3xy2ldfnnd0iql6drmsjq7aqqwn7-linux-xanmod-7.0.6-dev/lib/modules/7.0.6-xanmod1/source/Makefile:248: __sub-make] Error 2
make: Leaving directory &#x27;/nix/store/8bzw3xy2ldfnnd0iql6drmsjq7aqqwn7-linux-xanmod-7.0.6-dev/lib/modules/7.0.6-xanmod1/build&#x27;</pre>

linuxPackages_xanmod_latest.nullfs
<pre>make -C /nix/store/8bzw3xy2ldfnnd0iql6drmsjq7aqqwn7-linux-xanmod-7.0.6-dev/lib/modules/7.0.6-xanmod1/build M=/build/source modules
make[1]: Entering directory &#x27;/nix/store/8bzw3xy2ldfnnd0iql6drmsjq7aqqwn7-linux-xanmod-7.0.6-dev/lib/modules/7.0.6-xanmod1/build&#x27;
make[2]: Entering directory &#x27;/build/source&#x27;
  CC [M]  nullfs.o
nullfs.c:713:6: error: &#x27;struct file_system_type&#x27; has no member named &#x27;mount&#x27;
  713 |     .mount      = nullfs_get_super,
      |      ^~~~~
nullfs.c:713:19: error: initialization of &#x27;int&#x27; from &#x27;struct dentry * (*)(struct file_system_type *, int,  const char *, void *)&#x27; makes integer from pointer without a cast [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wint-conversion-Wint-conversion8;;]
  713 |     .mount      = nullfs_get_super,
      |                   ^~~~~~~~~~~~~~~~
nullfs.c:713:19: note: (near initialization for &#x27;nullfs_type.fs_flags&#x27;)
nullfs.c:713:19: error: initializer element is not computable at load time
nullfs.c:713:19: note: (near initialization for &#x27;nullfs_type.fs_flags&#x27;)
make[4]: *** [/nix/store/8bzw3xy2ldfnnd0iql6drmsjq7aqqwn7-linux-xanmod-7.0.6-dev/lib/modules/7.0.6-xanmod1/source/scripts/Makefile.build:289: nullfs.o] Error 1
make[3]: *** [/nix/store/8bzw3xy2ldfnnd0iql6drmsjq7aqqwn7-linux-xanmod-7.0.6-dev/lib/modules/7.0.6-xanmod1/source/Makefile:2111: .] Error 2
make[2]: *** [/nix/store/8bzw3xy2ldfnnd0iql6drmsjq7aqqwn7-linux-xanmod-7.0.6-dev/lib/modules/7.0.6-xanmod1/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/build/source&#x27;
make[1]: *** [/nix/store/8bzw3xy2ldfnnd0iql6drmsjq7aqqwn7-linux-xanmod-7.0.6-dev/lib/modules/7.0.6-xanmod1/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/8bzw3xy2ldfnnd0iql6drmsjq7aqqwn7-linux-xanmod-7.0.6-dev/lib/modules/7.0.6-xanmod1/build&#x27;
make: *** [Makefile:5: ko] Error 2</pre>

linuxPackages_xanmod_latest.shufflecake
<pre>make[2]: Entering directory &#x27;/nix/store/8bzw3xy2ldfnnd0iql6drmsjq7aqqwn7-linux-xanmod-7.0.6-dev/lib/modules/7.0.6-xanmod1/build&#x27;
make[3]: Entering directory &#x27;/build/source/dm-sflc/bin&#x27;
  CC [M]  sflc.o
  CC [M]  dev_vol.o
  CC [M]  sysfs.o
  CC [M]  legacy/sflc_legacy.o
  CC [M]  legacy/target.o
legacy/target.c: In function &#x27;sflegc_parse_ctor_args&#x27;:
legacy/target.c:119:15: error: implicit declaration of function &#x27;hex2bin&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
  119 |         err = hex2bin(args-&gt;enckey, argv[i++], SFLEGC_SK_KEY_LEN);
      |               ^~~~~~~
make[5]: *** [/nix/store/8bzw3xy2ldfnnd0iql6drmsjq7aqqwn7-linux-xanmod-7.0.6-dev/lib/modules/7.0.6-xanmod1/source/scripts/Makefile.build:289: legacy/target.o] Error 1
make[4]: *** [/nix/store/8bzw3xy2ldfnnd0iql6drmsjq7aqqwn7-linux-xanmod-7.0.6-dev/lib/modules/7.0.6-xanmod1/source/Makefile:2111: .] Error 2
make[3]: *** [/nix/store/8bzw3xy2ldfnnd0iql6drmsjq7aqqwn7-linux-xanmod-7.0.6-dev/lib/modules/7.0.6-xanmod1/source/Makefile:248: __sub-make] Error 2
make[3]: Leaving directory &#x27;/build/source/dm-sflc/bin&#x27;
make[2]: *** [/nix/store/8bzw3xy2ldfnnd0iql6drmsjq7aqqwn7-linux-xanmod-7.0.6-dev/lib/modules/7.0.6-xanmod1/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/nix/store/8bzw3xy2ldfnnd0iql6drmsjq7aqqwn7-linux-xanmod-7.0.6-dev/lib/modules/7.0.6-xanmod1/build&#x27;
make[1]: *** [Makefile:28: default] Error 2
make[1]: Leaving directory &#x27;/build/source/dm-sflc&#x27;
make: *** [Makefile:26: default] Error 2</pre>

linuxPackages_xanmod_latest.tsme-test
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/i27rhb3nr65rkrwz36bchkwmav6ggsmn-bash-5.3p9/bin/bash CC=/nix/store/sanx9fg8mry8mq92zhlm5qvb83qlxrlx-gcc-15.2.0/bin/gcc LD=/nix/store/p2vkw5s89ff1fs2d2rxqxiqil9s0jpcm-binutils-2.46/bin/ld AR=/nix/store/qd70v8g0561vm8m33kmnp79z00cgyi5n-gcc-wrapper-15.2.0/bin/ar NM=/nix/store/qd70v8g0561vm8m33kmnp79z00cgyi5n-gcc-wrapper-15.2.0/bin/nm STRIP=/nix/store/p2vkw5s89ff1fs2d2rxqxiqil9s0jpcm-binutils-2.46/bin/strip OBJCOPY=/nix/store/qd70v8g0561vm8m33kmnp79z00cgyi5n-gcc-wrapper-15.2.0/bin/objcopy OBJDUMP=/nix/store/qd70v8g0561vm8m33kmnp79z00cgyi5n-gcc-wrapper-15.2.0/bin/objdump READELF=/nix/store/qd70v8g0561vm8m33kmnp79z00cgyi5n-gcc-wrapper-15.2.0/bin/readelf HOSTCC=/nix/store/qd70v8g0561vm8m33kmnp79z00cgyi5n-gcc-wrapper-15.2.0/bin/cc HOSTCXX=/nix/store/qd70v8g0561vm8m33kmnp79z00cgyi5n-gcc-wrapper-15.2.0/bin/c++ HOSTAR=/nix/store/kfwagnh6i1mysf7vxq679rzh30z9zj3g-binutils-wrapper-2.46/bin/ar HOSTLD=/nix/store/kfwagnh6i1mysf7vxq679rzh30z9zj3g-binutils-wrapper-2.46/bin/ld ARCH=x86_64 CROSS_COMPILE= KBUILD_OUTPUT=/nix/store/8bzw3xy2ldfnnd0iql6drmsjq7aqqwn7-linux-xanmod-7.0.6-dev/lib/modules/7.0.6-xanmod1/build KDIR=/nix/store/8bzw3xy2ldfnnd0iql6drmsjq7aqqwn7-linux-xanmod-7.0.6-dev/lib/modules/7.0.6-xanmod1/build
make -C /nix/store/8bzw3xy2ldfnnd0iql6drmsjq7aqqwn7-linux-xanmod-7.0.6-dev/lib/modules/7.0.6-xanmod1/build M=$PWD
make[1]: Entering directory &#x27;/nix/store/8bzw3xy2ldfnnd0iql6drmsjq7aqqwn7-linux-xanmod-7.0.6-dev/lib/modules/7.0.6-xanmod1/build&#x27;
make[2]: Entering directory &#x27;/build/source&#x27;
  CC [M]  tsme-test.o
  MODPOST Module.symvers
ERROR: modpost: module tsme-test uses symbol __flush_tlb_all from namespace module:kvm,kvm-amd,kvm-intel, but does not import it.
make[4]: *** [/nix/store/8bzw3xy2ldfnnd0iql6drmsjq7aqqwn7-linux-xanmod-7.0.6-dev/lib/modules/7.0.6-xanmod1/source/scripts/Makefile.modpost:147: Module.symvers] Error 1
make[3]: *** [/nix/store/8bzw3xy2ldfnnd0iql6drmsjq7aqqwn7-linux-xanmod-7.0.6-dev/lib/modules/7.0.6-xanmod1/source/Makefile:2061: modpost] Error 2
make[2]: *** [/nix/store/8bzw3xy2ldfnnd0iql6drmsjq7aqqwn7-linux-xanmod-7.0.6-dev/lib/modules/7.0.6-xanmod1/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/build/source&#x27;
make[1]: *** [/nix/store/8bzw3xy2ldfnnd0iql6drmsjq7aqqwn7-linux-xanmod-7.0.6-dev/lib/modules/7.0.6-xanmod1/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/8bzw3xy2ldfnnd0iql6drmsjq7aqqwn7-linux-xanmod-7.0.6-dev/lib/modules/7.0.6-xanmod1/build&#x27;
make: *** [Makefile:8: all] Error 2</pre>

linuxPackages_xanmod_latest.vhba
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/i27rhb3nr65rkrwz36bchkwmav6ggsmn-bash-5.3p9/bin/bash CC=/nix/store/sanx9fg8mry8mq92zhlm5qvb83qlxrlx-gcc-15.2.0/bin/gcc LD=/nix/store/p2vkw5s89ff1fs2d2rxqxiqil9s0jpcm-binutils-2.46/bin/ld AR=/nix/store/qd70v8g0561vm8m33kmnp79z00cgyi5n-gcc-wrapper-15.2.0/bin/ar NM=/nix/store/qd70v8g0561vm8m33kmnp79z00cgyi5n-gcc-wrapper-15.2.0/bin/nm STRIP=/nix/store/p2vkw5s89ff1fs2d2rxqxiqil9s0jpcm-binutils-2.46/bin/strip OBJCOPY=/nix/store/qd70v8g0561vm8m33kmnp79z00cgyi5n-gcc-wrapper-15.2.0/bin/objcopy OBJDUMP=/nix/store/qd70v8g0561vm8m33kmnp79z00cgyi5n-gcc-wrapper-15.2.0/bin/objdump READELF=/nix/store/qd70v8g0561vm8m33kmnp79z00cgyi5n-gcc-wrapper-15.2.0/bin/readelf HOSTCC=/nix/store/qd70v8g0561vm8m33kmnp79z00cgyi5n-gcc-wrapper-15.2.0/bin/cc HOSTCXX=/nix/store/qd70v8g0561vm8m33kmnp79z00cgyi5n-gcc-wrapper-15.2.0/bin/c++ HOSTAR=/nix/store/kfwagnh6i1mysf7vxq679rzh30z9zj3g-binutils-wrapper-2.46/bin/ar HOSTLD=/nix/store/kfwagnh6i1mysf7vxq679rzh30z9zj3g-binutils-wrapper-2.46/bin/ld ARCH=x86_64 CROSS_COMPILE= KBUILD_OUTPUT=/nix/store/8bzw3xy2ldfnnd0iql6drmsjq7aqqwn7-linux-xanmod-7.0.6-dev/lib/modules/7.0.6-xanmod1/build KDIR=/nix/store/8bzw3xy2ldfnnd0iql6drmsjq7aqqwn7-linux-xanmod-7.0.6-dev/lib/modules/7.0.6-xanmod1/build INSTALL_MOD_PATH=\$\(out\)
make -C /nix/store/8bzw3xy2ldfnnd0iql6drmsjq7aqqwn7-linux-xanmod-7.0.6-dev/lib/modules/7.0.6-xanmod1/build M=/build/vhba-module-20250329 modules
make[1]: Entering directory &#x27;/nix/store/8bzw3xy2ldfnnd0iql6drmsjq7aqqwn7-linux-xanmod-7.0.6-dev/lib/modules/7.0.6-xanmod1/build&#x27;
make[2]: Entering directory &#x27;/build/vhba-module-20250329&#x27;
  CC [M]  vhba.o
vhba.c:532:21: error: initialization of &#x27;enum scsi_qc_status (*)(struct Scsi_Host *, struct scsi_cmnd *)&#x27; from incompatible pointer type &#x27;int (*)(struct Scsi_Host *, struct scsi_cmnd *)&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
  532 |     .queuecommand = vhba_queuecommand,
      |                     ^~~~~~~~~~~~~~~~~
vhba.c:532:21: note: (near initialization for &#x27;vhba_template.queuecommand&#x27;)
vhba.c:474:12: note: &#x27;vhba_queuecommand&#x27; declared here
  474 | static int vhba_queuecommand (struct Scsi_Host *shost, struct scsi_cmnd *cmd)
      |            ^~~~~~~~~~~~~~~~~
make[4]: *** [/nix/store/8bzw3xy2ldfnnd0iql6drmsjq7aqqwn7-linux-xanmod-7.0.6-dev/lib/modules/7.0.6-xanmod1/source/scripts/Makefile.build:289: vhba.o] Error 1
make[3]: *** [/nix/store/8bzw3xy2ldfnnd0iql6drmsjq7aqqwn7-linux-xanmod-7.0.6-dev/lib/modules/7.0.6-xanmod1/source/Makefile:2111: .] Error 2
make[2]: *** [/nix/store/8bzw3xy2ldfnnd0iql6drmsjq7aqqwn7-linux-xanmod-7.0.6-dev/lib/modules/7.0.6-xanmod1/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/build/vhba-module-20250329&#x27;
make[1]: *** [/nix/store/8bzw3xy2ldfnnd0iql6drmsjq7aqqwn7-linux-xanmod-7.0.6-dev/lib/modules/7.0.6-xanmod1/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/8bzw3xy2ldfnnd0iql6drmsjq7aqqwn7-linux-xanmod-7.0.6-dev/lib/modules/7.0.6-xanmod1/build&#x27;
make: *** [Makefile:14: modules] Error 2</pre>

linuxPackages_xanmod_latest.vmm_clock
<pre>make[2]: Entering directory &#x27;/build/source&#x27;
  CC [M]  vmm_clock_main.o
  CC [M]  pvclock.o
pvclock.c: In function &#x27;pvclock_clocksource_read&#x27;:
pvclock.c:64:17: error: implicit declaration of function &#x27;rdtsc&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
   64 |         delta = rdtsc() - tsc_timestamp;
      |                 ^~~~~
make[4]: *** [/nix/store/8bzw3xy2ldfnnd0iql6drmsjq7aqqwn7-linux-xanmod-7.0.6-dev/lib/modules/7.0.6-xanmod1/source/scripts/Makefile.build:289: pvclock.o] Error 1
make[4]: *** Waiting for unfinished jobs....
vmm_clock_main.c: In function &#x27;vmm_detect&#x27;:
vmm_clock_main.c:134:24: error: implicit declaration of function &#x27;hypervisor_cpuid_base&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
  134 |                 return hypervisor_cpuid_base(&quot;OpenBSDVMM58&quot;, 0);
      |                        ^~~~~~~~~~~~~~~~~~~~~
make[4]: *** [/nix/store/8bzw3xy2ldfnnd0iql6drmsjq7aqqwn7-linux-xanmod-7.0.6-dev/lib/modules/7.0.6-xanmod1/source/scripts/Makefile.build:289: vmm_clock_main.o] Error 1
make[3]: *** [/nix/store/8bzw3xy2ldfnnd0iql6drmsjq7aqqwn7-linux-xanmod-7.0.6-dev/lib/modules/7.0.6-xanmod1/source/Makefile:2111: .] Error 2
make[2]: *** [/nix/store/8bzw3xy2ldfnnd0iql6drmsjq7aqqwn7-linux-xanmod-7.0.6-dev/lib/modules/7.0.6-xanmod1/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/build/source&#x27;
make[1]: *** [/nix/store/8bzw3xy2ldfnnd0iql6drmsjq7aqqwn7-linux-xanmod-7.0.6-dev/lib/modules/7.0.6-xanmod1/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/8bzw3xy2ldfnnd0iql6drmsjq7aqqwn7-linux-xanmod-7.0.6-dev/lib/modules/7.0.6-xanmod1/build&#x27;
make: *** [Makefile:14: module] Error 2</pre>
