From: "returntoreality" <returntoreality@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linuxKernel.kernels.linux_zen: 7.0.9-zen1 -> 7.0.9-zen2
Date: Fri, 22 May 2026 20:21:12 +0000
Message-ID: <523140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523140
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update to latest release, includes Fragnesia patch

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`
Commit: `12f94ebc9f13187ed82569bfe011673146bdbdae`

---
### `x86_64-linux`

  :fast_forward: 25 packages marked as broken and skipped:

- linuxKernel.packages.linux_zen.ax99100
- linuxKernel.packages.linux_zen.can-isotp
- linuxKernel.packages.linux_zen.dddvb
- linuxKernel.packages.linux_zen.intel-speed-select
- linuxKernel.packages.linux_zen.isgx
- linuxKernel.packages.linux_zen.ithc
- linuxKernel.packages.linux_zen.ivsc-driver
- linuxKernel.packages.linux_zen.ixgbevf
- linuxKernel.packages.linux_zen.mba6x_bl
- linuxKernel.packages.linux_zen.morse-driver
- linuxKernel.packages.linux_zen.mwprocapture
- linuxKernel.packages.linux_zen.mxu11x0
- linuxKernel.packages.linux_zen.ndiswrapper
- linuxKernel.packages.linux_zen.nvidiabl
- linuxKernel.packages.linux_zen.rtl8188eus-aircrack
- linuxKernel.packages.linux_zen.rtl8192eu
- linuxKernel.packages.linux_zen.rtl8723ds
- linuxKernel.packages.linux_zen.rtl8812au
- linuxKernel.packages.linux_zen.rtl8814au
- linuxKernel.packages.linux_zen.rtl8821au
- linuxKernel.packages.linux_zen.rtl8852au
- linuxKernel.packages.linux_zen.rtl8852bu
- linuxKernel.packages.linux_zen.rtl88xxau-aircrack
- linuxKernel.packages.linux_zen.sysdig
- linuxKernel.packages.linux_zen.tbs

  :x: 9 packages failed to build:

- linuxKernel.packages.linux_zen.drbd
- linuxKernel.packages.linux_zen.facetimehd
- linuxKernel.packages.linux_zen.lkrg
- linuxKernel.packages.linux_zen.lttng-modules
- linuxKernel.packages.linux_zen.mbp2018-bridge-drv
- linuxKernel.packages.linux_zen.openrazer
- linuxKernel.packages.linux_zen.tsme-test
- linuxKernel.packages.linux_zen.vhba
- linuxKernel.packages.linux_zen.vmm_clock

  :white_check_mark: 100 packages built:

- linuxKernel.kernels.linux_zen
- linuxKernel.packages.linux_zen.acer-wmi-battery
- linuxKernel.packages.linux_zen.acpi_call
- linuxKernel.packages.linux_zen.ajantv2
- linuxKernel.packages.linux_zen.akvcam
- linuxKernel.packages.linux_zen.amdgpu-i2c
- linuxKernel.packages.linux_zen.amneziawg
- linuxKernel.packages.linux_zen.apfs
- linuxKernel.packages.linux_zen.asus-ec-sensors
- linuxKernel.packages.linux_zen.batman_adv
- linuxKernel.packages.linux_zen.bbswitch
- linuxKernel.packages.linux_zen.bcachefs
- linuxKernel.packages.linux_zen.ch9344
- linuxKernel.packages.linux_zen.chipsec
- linuxKernel.packages.linux_zen.corefreq
- linuxKernel.packages.linux_zen.cpupower
- linuxKernel.packages.linux_zen.cryptodev
- linuxKernel.packages.linux_zen.ddcci-driver
- linuxKernel.packages.linux_zen.decklink
- linuxKernel.packages.linux_zen.digimend
- linuxKernel.packages.linux_zen.dpdk-kmods
- linuxKernel.packages.linux_zen.ecapture
- linuxKernel.packages.linux_zen.ena
- linuxKernel.packages.linux_zen.evdi
- linuxKernel.packages.linux_zen.fanout
- linuxKernel.packages.linux_zen.framework-laptop-kmod
- linuxKernel.packages.linux_zen.fwts-efi-runtime
- linuxKernel.packages.linux_zen.gasket
- linuxKernel.packages.linux_zen.gcadapter-oc-kmod
- linuxKernel.packages.linux_zen.hid-fanatecff
- linuxKernel.packages.linux_zen.hid-ite8291r3
- linuxKernel.packages.linux_zen.hid-t150
- linuxKernel.packages.linux_zen.hid-tmff2
- linuxKernel.packages.linux_zen.hpuefi-mod
- linuxKernel.packages.linux_zen.hyperv-daemons
- linuxKernel.packages.linux_zen.iio-utils
- linuxKernel.packages.linux_zen.ipu6-drivers
- linuxKernel.packages.linux_zen.it87
- linuxKernel.packages.linux_zen.jool
- linuxKernel.packages.linux_zen.kvmfr
- linuxKernel.packages.linux_zen.lenovo-legion-module
- linuxKernel.packages.linux_zen.linux-gpib
- linuxKernel.packages.linux_zen.liquidtux
- linuxKernel.packages.linux_zen.mdio-netlink
- linuxKernel.packages.linux_zen.msi-ec
- linuxKernel.packages.linux_zen.mstflint_access
- linuxKernel.packages.linux_zen.nct6687d
- linuxKernel.packages.linux_zen.netatop
- linuxKernel.packages.linux_zen.new-lg4ff
- linuxKernel.packages.linux_zen.nullfsvfs
- linuxKernel.packages.linux_zen.nvidia_x11_beta_open
- linuxKernel.packages.linux_zen.nvidia_x11_latest_open
- linuxKernel.packages.linux_zen.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_zen.nxp-pn5xx
- linuxKernel.packages.linux_zen.openafs
- linuxKernel.packages.linux_zen.opensnitch-ebpf
- linuxKernel.packages.linux_zen.ply
- linuxKernel.packages.linux_zen.qc71_laptop
- linuxKernel.packages.linux_zen.r8125
- linuxKernel.packages.linux_zen.r8168
- linuxKernel.packages.linux_zen.rr-zen_workaround
- linuxKernel.packages.linux_zen.rtl8189es
- linuxKernel.packages.linux_zen.rtl8189fs
- linuxKernel.packages.linux_zen.rtl8821ce
- linuxKernel.packages.linux_zen.rtl8821cu
- linuxKernel.packages.linux_zen.rtl88x2bu
- linuxKernel.packages.linux_zen.rtw88
- linuxKernel.packages.linux_zen.rust-out-of-tree-module
- linuxKernel.packages.linux_zen.ryzen-smu
- linuxKernel.packages.linux_zen.sheep-net
- linuxKernel.packages.linux_zen.shufflecake
- linuxKernel.packages.linux_zen.system76
- linuxKernel.packages.linux_zen.system76-acpi
- linuxKernel.packages.linux_zen.system76-io
- linuxKernel.packages.linux_zen.systemtap
- linuxKernel.packages.linux_zen.tmon
- linuxKernel.packages.linux_zen.tp_smapi
- linuxKernel.packages.linux_zen.trelay
- linuxKernel.packages.linux_zen.tt-kmd
- linuxKernel.packages.linux_zen.turbostat
- linuxKernel.packages.linux_zen.tuxedo-drivers
- linuxKernel.packages.linux_zen.universal-pidff
- linuxKernel.packages.linux_zen.usbip
- linuxKernel.packages.linux_zen.v4l2loopback
- linuxKernel.packages.linux_zen.v86d
- linuxKernel.packages.linux_zen.veikk-linux-driver
- linuxKernel.packages.linux_zen.vendor-reset
- linuxKernel.packages.linux_zen.virtio_vmmci
- linuxKernel.packages.linux_zen.virtualbox
- linuxKernel.packages.linux_zen.virtualboxGuestAdditions
- linuxKernel.packages.linux_zen.vmware
- linuxKernel.packages.linux_zen.x86_energy_perf_policy
- linuxKernel.packages.linux_zen.xone
- linuxKernel.packages.linux_zen.xpad-noone
- linuxKernel.packages.linux_zen.xpadneo
- linuxKernel.packages.linux_zen.yt6801
- linuxKernel.packages.linux_zen.zenergy
- linuxKernel.packages.linux_zen.zenpower
- linuxKernel.packages.linux_zen.zfs_2_3
- linuxKernel.packages.linux_zen.zfs_2_4 (linuxKernel.packages.linux_zen.zfs_unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/523140
base-commit: aad67a085fdf3eb6c6018d0771f9dc49b15d10db
