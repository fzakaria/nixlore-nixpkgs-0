From: "returntoreality" <returntoreality@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxKernel.kernels.linux_zen: fix update script, 6.18.13-zen1 -> 6.19.9-zen1
Date: Thu, 26 Mar 2026 01:41:21 +0000
Message-ID: <503367.c4130950966@nixpkgs.nixlore.dev>
In-Reply-To: <503367@nixpkgs.nixlore.dev>
References: <503367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503367#issuecomment-4130950966
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 503367`
Commit: [`4ceb3f35581a8ed908a21284105617d32ac59505`](https://github.com/NixOS/nixpkgs/commit/4ceb3f35581a8ed908a21284105617d32ac59505) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4ceb3f35581a8ed908a21284105617d32ac59505..pull/503367/head))
Merge: [`2af9a69b4a110c4c1b387b57c2bd24102361cf89`](https://github.com/NixOS/nixpkgs/commit/2af9a69b4a110c4c1b387b57c2bd24102361cf89)

Logs: https://github.com/returntoreality/nixpkgs-review-gha/actions/runs/23567355143

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- linuxKernel.packages.linux_zen.broadcom_sta
- linuxPackages_zen.broadcom_sta

  :x: 15 packages failed to build:

- linuxPackages_zen.amneziawg (linuxKernel.packages.linux_zen.amneziawg)
- linuxPackages_zen.apfs (linuxKernel.packages.linux_zen.apfs)
- linuxPackages_zen.drbd (linuxKernel.packages.linux_zen.drbd)
- linuxPackages_zen.lkrg (linuxKernel.packages.linux_zen.lkrg)
- linuxPackages_zen.lttng-modules (linuxKernel.packages.linux_zen.lttng-modules)
- linuxPackages_zen.mbp2018-bridge-drv (linuxKernel.packages.linux_zen.mbp2018-bridge-drv)
- linuxPackages_zen.nvidia_x11_legacy535 (linuxKernel.packages.linux_zen.nvidia_x11_legacy535)
- linuxPackages_zen.nvidia_x11_legacy535.bin (linuxKernel.packages.linux_zen.nvidia_x11_legacy535.bin)
- linuxPackages_zen.nvidia_x11_legacy535.firmware (linuxKernel.packages.linux_zen.nvidia_x11_legacy535.firmware)
- linuxPackages_zen.nvidia_x11_legacy535.lib32 (linuxKernel.packages.linux_zen.nvidia_x11_legacy535.lib32)
- linuxPackages_zen.opensnitch-ebpf (linuxKernel.packages.linux_zen.opensnitch-ebpf)
- linuxPackages_zen.tsme-test (linuxKernel.packages.linux_zen.tsme-test)
- linuxPackages_zen.virtualbox (linuxKernel.packages.linux_zen.virtualbox)
- linuxPackages_zen.virtualboxGuestAdditions (linuxKernel.packages.linux_zen.virtualboxGuestAdditions)
- linuxPackages_zen.vmm_clock (linuxKernel.packages.linux_zen.vmm_clock)

  :white_check_mark: 112 packages built:

- linux_zen (linuxPackages_zen.kernel)
- linux_zen.dev (linuxPackages_zen.kernel.dev)
- linux_zen.modules (linuxPackages_zen.kernel.modules)
- linuxPackages_zen.acer-wmi-battery (linuxKernel.packages.linux_zen.acer-wmi-battery)
- linuxPackages_zen.acpi_call (linuxKernel.packages.linux_zen.acpi_call)
- linuxPackages_zen.ajantv2 (linuxKernel.packages.linux_zen.ajantv2)
- linuxPackages_zen.akvcam (linuxKernel.packages.linux_zen.akvcam)
- linuxPackages_zen.amdgpu-i2c (linuxKernel.packages.linux_zen.amdgpu-i2c)
- linuxPackages_zen.asus-ec-sensors (linuxKernel.packages.linux_zen.asus-ec-sensors)
- linuxPackages_zen.batman_adv (linuxKernel.packages.linux_zen.batman_adv)
- linuxPackages_zen.bbswitch (linuxKernel.packages.linux_zen.bbswitch)
- linuxPackages_zen.bcachefs (linuxKernel.packages.linux_zen.bcachefs)
- linuxPackages_zen.ch9344 (linuxKernel.packages.linux_zen.ch9344)
- linuxPackages_zen.chipsec (linuxKernel.packages.linux_zen.chipsec)
- linuxPackages_zen.chipsec.dist (linuxKernel.packages.linux_zen.chipsec.dist)
- linuxPackages_zen.corefreq (linuxKernel.packages.linux_zen.corefreq)
- linuxPackages_zen.cpupower (linuxKernel.packages.linux_zen.cpupower)
- linuxPackages_zen.cryptodev (linuxKernel.packages.linux_zen.cryptodev)
- linuxPackages_zen.ddcci-driver (linuxKernel.packages.linux_zen.ddcci-driver)
- linuxPackages_zen.decklink (linuxKernel.packages.linux_zen.decklink)
- linuxPackages_zen.digimend (linuxKernel.packages.linux_zen.digimend)
- linuxPackages_zen.dpdk-kmods (linuxKernel.packages.linux_zen.dpdk-kmods)
- linuxPackages_zen.ecapture (linuxKernel.packages.linux_zen.ecapture)
- linuxPackages_zen.ena (linuxKernel.packages.linux_zen.ena)
- linuxPackages_zen.evdi (linuxKernel.packages.linux_zen.evdi)
- linuxPackages_zen.facetimehd (linuxKernel.packages.linux_zen.facetimehd)
- linuxPackages_zen.fanout (linuxKernel.packages.linux_zen.fanout)
- linuxPackages_zen.framework-laptop-kmod (linuxKernel.packages.linux_zen.framework-laptop-kmod)
- linuxPackages_zen.fwts-efi-runtime (linuxKernel.packages.linux_zen.fwts-efi-runtime)
- linuxPackages_zen.gasket (linuxKernel.packages.linux_zen.gasket)
- linuxPackages_zen.gcadapter-oc-kmod (linuxKernel.packages.linux_zen.gcadapter-oc-kmod)
- linuxPackages_zen.hid-fanatecff (linuxKernel.packages.linux_zen.hid-fanatecff)
- linuxPackages_zen.hid-ite8291r3 (linuxKernel.packages.linux_zen.hid-ite8291r3)
- linuxPackages_zen.hid-t150 (linuxKernel.packages.linux_zen.hid-t150)
- linuxPackages_zen.hid-tmff2 (linuxKernel.packages.linux_zen.hid-tmff2)
- linuxPackages_zen.hpuefi-mod (linuxKernel.packages.linux_zen.hpuefi-mod)
- linuxPackages_zen.hyperv-daemons (linuxKernel.packages.linux_zen.hyperv-daemons)
- linuxPackages_zen.hyperv-daemons.bin (linuxKernel.packages.linux_zen.hyperv-daemons.bin)
- linuxPackages_zen.hyperv-daemons.lib (linuxKernel.packages.linux_zen.hyperv-daemons.lib)
- linuxPackages_zen.iio-utils (linuxKernel.packages.linux_zen.iio-utils)
- linuxPackages_zen.ipu6-drivers (linuxKernel.packages.linux_zen.ipu6-drivers)
- linuxPackages_zen.it87 (linuxKernel.packages.linux_zen.it87)
- linuxPackages_zen.jool (linuxKernel.packages.linux_zen.jool)
- linuxPackages_zen.kvmfr (linuxKernel.packages.linux_zen.kvmfr)
- linuxPackages_zen.lenovo-legion-module (linuxKernel.packages.linux_zen.lenovo-legion-module)
- linuxPackages_zen.linux-gpib (linuxKernel.packages.linux_zen.linux-gpib)
- linuxPackages_zen.liquidtux (linuxKernel.packages.linux_zen.liquidtux)
- linuxPackages_zen.mdio-netlink (linuxKernel.packages.linux_zen.mdio-netlink)
- linuxPackages_zen.msi-ec (linuxKernel.packages.linux_zen.msi-ec)
- linuxPackages_zen.mstflint_access (linuxKernel.packages.linux_zen.mstflint_access)
- linuxPackages_zen.nct6687d (linuxKernel.packages.linux_zen.nct6687d)
- linuxPackages_zen.netatop (linuxKernel.packages.linux_zen.netatop)
- linuxPackages_zen.new-lg4ff (linuxKernel.packages.linux_zen.new-lg4ff)
- linuxPackages_zen.nullfs (linuxKernel.packages.linux_zen.nullfs)
- linuxPackages_zen.nvidia_x11 (linuxKernel.packages.linux_zen.nvidia_x11, linuxPackages_zen.nvidia_x11_beta, linuxPackages_zen.nvidia_x11_latest, linuxPackages_zen.nvidia_x11_production)
- linuxPackages_zen.nvidia_x11.bin (linuxKernel.packages.linux_zen.nvidia_x11.bin, linuxPackages_zen.nvidia_x11_beta.bin, linuxPackages_zen.nvidia_x11_latest.bin, linuxPackages_zen.nvidia_x11_production.bin)
- linuxPackages_zen.nvidia_x11.firmware (linuxKernel.packages.linux_zen.nvidia_x11.firmware, linuxPackages_zen.nvidia_x11_beta.firmware, linuxPackages_zen.nvidia_x11_latest.firmware, linuxPackages_zen.nvidia_x11_production.firmware)
- linuxPackages_zen.nvidia_x11.lib32 (linuxKernel.packages.linux_zen.nvidia_x11.lib32, linuxPackages_zen.nvidia_x11_beta.lib32, linuxPackages_zen.nvidia_x11_latest.lib32, linuxPackages_zen.nvidia_x11_production.lib32)
- linuxPackages_zen.nvidia_x11_beta_open (linuxKernel.packages.linux_zen.nvidia_x11_beta_open, linuxPackages_zen.nvidia_x11_latest_open, linuxPackages_zen.nvidia_x11_production_open, linuxPackages_zen.nvidia_x11_stable_open)
- linuxPackages_zen.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_zen.nvidia_x11_vulkan_beta)
- linuxPackages_zen.nvidia_x11_vulkan_beta.bin (linuxKernel.packages.linux_zen.nvidia_x11_vulkan_beta.bin)
- linuxPackages_zen.nvidia_x11_vulkan_beta.firmware (linuxKernel.packages.linux_zen.nvidia_x11_vulkan_beta.firmware)
- linuxPackages_zen.nvidia_x11_vulkan_beta.lib32 (linuxKernel.packages.linux_zen.nvidia_x11_vulkan_beta.lib32)
- linuxPackages_zen.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_zen.nvidia_x11_vulkan_beta_open)
- linuxPackages_zen.nxp-pn5xx (linuxKernel.packages.linux_zen.nxp-pn5xx)
- linuxPackages_zen.openafs (linuxKernel.packages.linux_zen.openafs, linuxPackages_zen.openafs_1_8)
- linuxPackages_zen.openrazer (linuxKernel.packages.linux_zen.openrazer)
- linuxPackages_zen.ply (linuxKernel.packages.linux_zen.ply)
- linuxPackages_zen.qc71_laptop (linuxKernel.packages.linux_zen.qc71_laptop)
- linuxPackages_zen.r8125 (linuxKernel.packages.linux_zen.r8125)
- linuxPackages_zen.r8168 (linuxKernel.packages.linux_zen.r8168)
- linuxPackages_zen.rr-zen_workaround (linuxKernel.packages.linux_zen.rr-zen_workaround)
- linuxPackages_zen.rtl8189es (linuxKernel.packages.linux_zen.rtl8189es)
- linuxPackages_zen.rtl8189fs (linuxKernel.packages.linux_zen.rtl8189fs)
- linuxPackages_zen.rtl8821ce (linuxKernel.packages.linux_zen.rtl8821ce)
- linuxPackages_zen.rtl8821cu (linuxKernel.packages.linux_zen.rtl8821cu)
- linuxPackages_zen.rtl88x2bu (linuxKernel.packages.linux_zen.rtl88x2bu)
- linuxPackages_zen.rtw88 (linuxKernel.packages.linux_zen.rtw88)
- linuxPackages_zen.rust-out-of-tree-module (linuxKernel.packages.linux_zen.rust-out-of-tree-module)
- linuxPackages_zen.ryzen-smu (linuxKernel.packages.linux_zen.ryzen-smu)
- linuxPackages_zen.sheep-net (linuxKernel.packages.linux_zen.sheep-net)
- linuxPackages_zen.shufflecake (linuxKernel.packages.linux_zen.shufflecake)
- linuxPackages_zen.shufflecake.bin (linuxKernel.packages.linux_zen.shufflecake.bin)
- linuxPackages_zen.system76 (linuxKernel.packages.linux_zen.system76)
- linuxPackages_zen.system76-acpi (linuxKernel.packages.linux_zen.system76-acpi)
- linuxPackages_zen.system76-io (linuxKernel.packages.linux_zen.system76-io)
- linuxPackages_zen.systemtap (linuxKernel.packages.linux_zen.systemtap)
- linuxPackages_zen.tmon (linuxKernel.packages.linux_zen.tmon)
- linuxPackages_zen.tp_smapi (linuxKernel.packages.linux_zen.tp_smapi)
- linuxPackages_zen.trelay (linuxKernel.packages.linux_zen.trelay)
- linuxPackages_zen.tt-kmd (linuxKernel.packages.linux_zen.tt-kmd)
- linuxPackages_zen.turbostat (linuxKernel.packages.linux_zen.turbostat)
- linuxPackages_zen.tuxedo-drivers (linuxKernel.packages.linux_zen.tuxedo-drivers)
- linuxPackages_zen.universal-pidff (linuxKernel.packages.linux_zen.universal-pidff)
- linuxPackages_zen.usbip (linuxKernel.packages.linux_zen.usbip)
- linuxPackages_zen.v4l2loopback (linuxKernel.packages.linux_zen.v4l2loopback)
- linuxPackages_zen.v4l2loopback.bin (linuxKernel.packages.linux_zen.v4l2loopback.bin)
- linuxPackages_zen.v86d (linuxKernel.packages.linux_zen.v86d)
- linuxPackages_zen.veikk-linux-driver (linuxKernel.packages.linux_zen.veikk-linux-driver)
- linuxPackages_zen.vendor-reset (linuxKernel.packages.linux_zen.vendor-reset)
- linuxPackages_zen.vhba (linuxKernel.packages.linux_zen.vhba)
- linuxPackages_zen.virtio_vmmci (linuxKernel.packages.linux_zen.virtio_vmmci)
- linuxPackages_zen.vmware (linuxKernel.packages.linux_zen.vmware)
- linuxPackages_zen.x86_energy_perf_policy (linuxKernel.packages.linux_zen.x86_energy_perf_policy)
- linuxPackages_zen.xone (linuxKernel.packages.linux_zen.xone)
- linuxPackages_zen.xpad-noone (linuxKernel.packages.linux_zen.xpad-noone)
- linuxPackages_zen.xpadneo (linuxKernel.packages.linux_zen.xpadneo)
- linuxPackages_zen.yt6801 (linuxKernel.packages.linux_zen.yt6801)
- linuxPackages_zen.zenergy (linuxKernel.packages.linux_zen.zenergy)
- linuxPackages_zen.zenpower (linuxKernel.packages.linux_zen.zenpower)
- linuxPackages_zen.zfs_2_3 (linuxKernel.packages.linux_zen.zfs_2_3)
- linuxPackages_zen.zfs_2_4 (linuxKernel.packages.linux_zen.zfs_2_4, linuxPackages_zen.zfs_unstable)

---

Error logs: `x86_64-linux`

linuxPackages_zen.amneziawg
<pre>  147 |                            u8 *out, size_t outlen)
      |                            ~~~~^~~
noise.c:39:30: warning: unused variable &#x27;blake&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-variable-Wunused-variable8;;]
   39 |         struct blake2s_state blake;
      |                              ^~~~~
noise.c: In function &#x27;hmac&#x27;:
noise.c:310:30: error: storage size of &#x27;state&#x27; isn&#x27;t known
  310 |         struct blake2s_state state;
      |                              ^~~~~
noise.c:310:30: warning: unused variable &#x27;state&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-variable-Wunused-variable8;;]
noise.c: In function &#x27;mix_hash&#x27;:
noise.c:437:30: error: storage size of &#x27;blake&#x27; isn&#x27;t known
  437 |         struct blake2s_state blake;
      |                              ^~~~~
noise.c:437:30: warning: unused variable &#x27;blake&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-variable-Wunused-variable8;;]
make[3]: *** [/nix/store/r860nsk0z2953gjb1nflgqsdxk7mz5mb-linux-zen-6.19.9-dev/lib/modules/6.19.9-zen1/source/scripts/Makefile.build:289: noise.o] Error 1
make[3]: *** Waiting for unfinished jobs....
make[2]: *** [/nix/store/r860nsk0z2953gjb1nflgqsdxk7mz5mb-linux-zen-6.19.9-dev/lib/modules/6.19.9-zen1/source/Makefile:2063: .] Error 2
make[1]: *** [/nix/store/r860nsk0z2953gjb1nflgqsdxk7mz5mb-linux-zen-6.19.9-dev/lib/modules/6.19.9-zen1/source/Makefile:248: __sub-make] Error 2
make: *** [Makefile:27: module] Error 2</pre>

linuxPackages_zen.apfs
<pre>  366 | static int apfs_create_dentry_rec(struct inode *inode, struct qstr *qname,
      |                                                        ~~~~~~~~~~~~~^~~~~
dir.c: In function &#x27;__apfs_undo_unlink&#x27;:
dir.c:1258:24: error: invalid operands to binary | (have &#x27;struct inode_state_flags&#x27; and &#x27;int&#x27;)
 1258 |         inode-&gt;i_state |= I_LINKABLE; /* Silence warning about nlink 0-&gt;1 */
      |         ~~~~~~~~~~~~~~ ^~
      |              |
      |              struct inode_state_flags
dir.c:1260:24: error: invalid operands to binary &amp; (have &#x27;struct inode_state_flags&#x27; and &#x27;int&#x27;)
 1260 |         inode-&gt;i_state &amp;= ~I_LINKABLE;
      |         ~~~~~~~~~~~~~~ ^~
      |              |
      |              struct inode_state_flags
make[4]: *** [/nix/store/r860nsk0z2953gjb1nflgqsdxk7mz5mb-linux-zen-6.19.9-dev/lib/modules/6.19.9-zen1/source/scripts/Makefile.build:289: dir.o] Error 1
make[3]: *** [/nix/store/r860nsk0z2953gjb1nflgqsdxk7mz5mb-linux-zen-6.19.9-dev/lib/modules/6.19.9-zen1/source/Makefile:2063: .] Error 2
make[2]: *** [/nix/store/r860nsk0z2953gjb1nflgqsdxk7mz5mb-linux-zen-6.19.9-dev/lib/modules/6.19.9-zen1/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/build/source&#x27;
make[1]: *** [/nix/store/r860nsk0z2953gjb1nflgqsdxk7mz5mb-linux-zen-6.19.9-dev/lib/modules/6.19.9-zen1/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/r860nsk0z2953gjb1nflgqsdxk7mz5mb-linux-zen-6.19.9-dev/lib/modules/6.19.9-zen1/build&#x27;
make: *** [Makefile:23: default] Error 2</pre>

linuxPackages_zen.drbd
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
make[4]: *** [/nix/store/r860nsk0z2953gjb1nflgqsdxk7mz5mb-linux-zen-6.19.9-dev/lib/modules/6.19.9-zen1/source/scripts/Makefile.build:289: drbd_transport_lb-tcp.o] Error 1
make[3]: *** [/nix/store/r860nsk0z2953gjb1nflgqsdxk7mz5mb-linux-zen-6.19.9-dev/lib/modules/6.19.9-zen1/source/Makefile:2063: .] Error 2
make[2]: *** [/nix/store/r860nsk0z2953gjb1nflgqsdxk7mz5mb-linux-zen-6.19.9-dev/lib/modules/6.19.9-zen1/source/Makefile:248: __sub-make] Error 2
make[1]: *** [Makefile:248: kbuild] Error 2
make[1]: Leaving directory &#x27;/build/drbd-9.2.16/drbd&#x27;
make: *** [Makefile:131: module] Error 2</pre>

linuxPackages_zen.lkrg
<pre>  CC [M]  src/modules/kmod/p_kmod.o
  CC [M]  src/modules/net/net.o
  CC [M]  src/modules/database/CPU.o
  CC [M]  src/modules/database/arch/x86/p_x86_metadata.o
  CC [M]  src/modules/database/arch/x86/p_switch_idt/p_switch_idt.o
src/modules/net/net.c: In function &#x27;maybe_reconnect&#x27;:
src/modules/net/net.c:143:45: error: passing argument 2 of &#x27;sk-&gt;ops-&gt;connect&#x27; from incompatible pointer type [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
  143 |         switch ((err = sk-&gt;ops-&gt;connect(sk, (struct sockaddr *)&amp;saddr, sizeof(saddr), O_WRONLY))) {
      |                                             ^~~~~~~~~~~~~~~~~~~~~~~~~
      |                                             |
      |                                             struct sockaddr *
src/modules/net/net.c:143:45: note: expected &#x27;struct sockaddr_unsized *&#x27; but argument is of type &#x27;struct sockaddr *&#x27;
make[4]: *** [/nix/store/r860nsk0z2953gjb1nflgqsdxk7mz5mb-linux-zen-6.19.9-dev/lib/modules/6.19.9-zen1/source/scripts/Makefile.build:289: src/modules/net/net.o] Error 1
make[4]: *** Waiting for unfinished jobs....
make[3]: *** [/nix/store/r860nsk0z2953gjb1nflgqsdxk7mz5mb-linux-zen-6.19.9-dev/lib/modules/6.19.9-zen1/source/Makefile:2063: .] Error 2
make[2]: *** [/nix/store/r860nsk0z2953gjb1nflgqsdxk7mz5mb-linux-zen-6.19.9-dev/lib/modules/6.19.9-zen1/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/build/source&#x27;
make[1]: *** [/nix/store/r860nsk0z2953gjb1nflgqsdxk7mz5mb-linux-zen-6.19.9-dev/lib/modules/6.19.9-zen1/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/r860nsk0z2953gjb1nflgqsdxk7mz5mb-linux-zen-6.19.9-dev/lib/modules/6.19.9-zen1/build&#x27;
make: *** [Makefile:88: all] Error 2</pre>

linuxPackages_zen.lttng-modules
<pre>      |         ^~~~~~~~~~~~~~~~~~~~~~~~
probes/../../include/lttng/tracepoint-event-impl.h:838:9: note: in expansion of macro &#x27;_ctf_integer_ext_isuser0&#x27;
  838 |         _ctf_integer_ext_isuser##_user(_type, _item, _user_src, _byte_order, _base, _nowrite)
      |         ^~~~~~~~~~~~~~~~~~~~~~~
probes/../../include/lttng/events-write.h:10:9: note: in expansion of macro &#x27;_ctf_integer_ext&#x27;
   10 |         _ctf_integer_ext(_type, _item, _src, __BYTE_ORDER, 10, 0, 0)
      |         ^~~~~~~~~~~~~~~~
probes/../../include/instrumentation/events/btrfs.h:434:17: note: in expansion of macro &#x27;ctf_integer&#x27;
  434 |                 ctf_integer(int, refs, refcount_read(&amp;ordered-&gt;refs))
      |                 ^~~~~~~~~~~
  CC [M]  probes/lttng-probe-printk.o
make[5]: *** [/nix/store/r860nsk0z2953gjb1nflgqsdxk7mz5mb-linux-zen-6.19.9-dev/lib/modules/6.19.9-zen1/source/scripts/Makefile.build:289: probes/lttng-probe-btrfs.o] Error 1
make[5]: *** Waiting for unfinished jobs....
make[4]: *** [/nix/store/r860nsk0z2953gjb1nflgqsdxk7mz5mb-linux-zen-6.19.9-dev/lib/modules/6.19.9-zen1/source/scripts/Makefile.build:546: probes] Error 2
make[3]: *** [/nix/store/r860nsk0z2953gjb1nflgqsdxk7mz5mb-linux-zen-6.19.9-dev/lib/modules/6.19.9-zen1/source/Makefile:2063: .] Error 2
make[2]: *** [/nix/store/r860nsk0z2953gjb1nflgqsdxk7mz5mb-linux-zen-6.19.9-dev/lib/modules/6.19.9-zen1/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/build/source/src&#x27;
make[1]: *** [/nix/store/r860nsk0z2953gjb1nflgqsdxk7mz5mb-linux-zen-6.19.9-dev/lib/modules/6.19.9-zen1/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/r860nsk0z2953gjb1nflgqsdxk7mz5mb-linux-zen-6.19.9-dev/lib/modules/6.19.9-zen1/build&#x27;
make: *** [Makefile:31: modules] Error 2</pre>

linuxPackages_zen.mbp2018-bridge-drv
<pre>      |                 ^~~~~~~~~~~~              ~~~~~
/nix/store/r860nsk0z2953gjb1nflgqsdxk7mz5mb-linux-zen-6.19.9-dev/lib/modules/6.19.9-zen1/source/include/linux/device/class.h:226:29: note: declared here
  226 | struct class * __must_check class_create(const char *name);
      |                             ^~~~~~~~~~~~
mailbox.c: In function &#x27;bce_timestamp_stop&#x27;:
mailbox.c:124:5: error: implicit declaration of function &#x27;del_timer_sync&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
  124 |     del_timer_sync(&amp;ts-&gt;timer);
      |     ^~~~~~~~~~~~~~
queue.c:332:9: error: implicit declaration of function &#x27;ida_simple_remove&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
  332 |         ida_simple_remove(&amp;dev-&gt;queue_ida, (uint) qid);
      |         ^~~~~~~~~~~~~~~~~
make[3]: *** [/nix/store/r860nsk0z2953gjb1nflgqsdxk7mz5mb-linux-zen-6.19.9-dev/lib/modules/6.19.9-zen1/source/scripts/Makefile.build:289: mailbox.o] Error 1
make[3]: *** Waiting for unfinished jobs....
make[3]: *** [/nix/store/r860nsk0z2953gjb1nflgqsdxk7mz5mb-linux-zen-6.19.9-dev/lib/modules/6.19.9-zen1/source/scripts/Makefile.build:289: pci.o] Error 1
make[3]: *** [/nix/store/r860nsk0z2953gjb1nflgqsdxk7mz5mb-linux-zen-6.19.9-dev/lib/modules/6.19.9-zen1/source/scripts/Makefile.build:289: queue.o] Error 1
make[2]: *** [/nix/store/r860nsk0z2953gjb1nflgqsdxk7mz5mb-linux-zen-6.19.9-dev/lib/modules/6.19.9-zen1/source/Makefile:2063: .] Error 2
make[1]: *** [/nix/store/r860nsk0z2953gjb1nflgqsdxk7mz5mb-linux-zen-6.19.9-dev/lib/modules/6.19.9-zen1/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory &#x27;/build/source&#x27;
make: *** [/nix/store/r860nsk0z2953gjb1nflgqsdxk7mz5mb-linux-zen-6.19.9-dev/lib/modules/6.19.9-zen1/source/Makefile:248: __sub-make] Error 2
make: Leaving directory &#x27;/nix/store/r860nsk0z2953gjb1nflgqsdxk7mz5mb-linux-zen-6.19.9-dev/lib/modules/6.19.9-zen1/build&#x27;</pre>

linuxPackages_zen.nvidia_x11_legacy535
<pre>      |                                     ^
nvidia/nv-nano-timer.c:86:5: note: in expansion of macro &#x27;NV_KMALLOC&#x27;
   86 |     NV_KMALLOC(nv_nstimer, sizeof(nv_nano_timer_t));
      |     ^~~~~~~~~~
nvidia/nv-pci.c: In function &#x27;nv_pci_probe&#x27;:
././common/inc/nv-linux.h:608:37: warning: suggest braces around empty body in an &#x27;if&#x27; statement [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wempty-body-Wempty-body8;;]
  608 |             NV_MEMDBG_ADD(ptr, size); \
      |                                     ^
nvidia/nv-pci.c:386:5: note: in expansion of macro &#x27;NV_KZALLOC&#x27;
  386 |     NV_KZALLOC(nvl, sizeof(nv_linux_state_t));
      |     ^~~~~~~~~~
make[4]: *** [/nix/store/r860nsk0z2953gjb1nflgqsdxk7mz5mb-linux-zen-6.19.9-dev/lib/modules/6.19.9-zen1/source/scripts/Makefile.build:289: nvidia/nv-nano-timer.o] Error 1
make[4]: *** [/nix/store/r860nsk0z2953gjb1nflgqsdxk7mz5mb-linux-zen-6.19.9-dev/lib/modules/6.19.9-zen1/source/scripts/Makefile.build:289: nvidia/nv.o] Error 1
make[4]: *** [/nix/store/r860nsk0z2953gjb1nflgqsdxk7mz5mb-linux-zen-6.19.9-dev/lib/modules/6.19.9-zen1/source/scripts/Makefile.build:289: nvidia/nv-pci.o] Error 1
make[3]: *** [/nix/store/r860nsk0z2953gjb1nflgqsdxk7mz5mb-linux-zen-6.19.9-dev/lib/modules/6.19.9-zen1/source/Makefile:2063: .] Error 2
make[2]: *** [/nix/store/r860nsk0z2953gjb1nflgqsdxk7mz5mb-linux-zen-6.19.9-dev/lib/modules/6.19.9-zen1/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/build/NVIDIA-Linux-x86_64-535.288.01/kernel&#x27;
make[1]: *** [Makefile:248: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/r860nsk0z2953gjb1nflgqsdxk7mz5mb-linux-zen-6.19.9-dev/lib/modules/6.19.9-zen1/source&#x27;
make: *** [Makefile:112: modules] Error 2</pre>

linuxPackages_zen.opensnitch-ebpf
<pre>In file included from /nix/store/r860nsk0z2953gjb1nflgqsdxk7mz5mb-linux-zen-6.19.9-dev/lib/modules/6.19.9-zen1/source/include/linux/ptrace.h:10:
In file included from /nix/store/r860nsk0z2953gjb1nflgqsdxk7mz5mb-linux-zen-6.19.9-dev/lib/modules/6.19.9-zen1/source/include/linux/pid_namespace.h:11:
In file included from /nix/store/r860nsk0z2953gjb1nflgqsdxk7mz5mb-linux-zen-6.19.9-dev/lib/modules/6.19.9-zen1/source/include/linux/ns_common.h:5:
/nix/store/r860nsk0z2953gjb1nflgqsdxk7mz5mb-linux-zen-6.19.9-dev/lib/modules/6.19.9-zen1/source/include/linux/ns/ns_common_types.h:117:3: warning: declaration does not declare anything [-Wmissing-declarations]
  117 |                 struct ns_tree;
      |                 ^~~~~~~~~~~~~~
In file included from opensnitch-dns.c:25:
In file included from /nix/store/r860nsk0z2953gjb1nflgqsdxk7mz5mb-linux-zen-6.19.9-dev/lib/modules/6.19.9-zen1/source/include/linux/ptrace.h:10:
In file included from /nix/store/r860nsk0z2953gjb1nflgqsdxk7mz5mb-linux-zen-6.19.9-dev/lib/modules/6.19.9-zen1/source/include/linux/pid_namespace.h:11:
/nix/store/r860nsk0z2953gjb1nflgqsdxk7mz5mb-linux-zen-6.19.9-dev/lib/modules/6.19.9-zen1/source/include/linux/ns_common.h:25:23: error: no member named &#x27;ns_id&#x27; in &#x27;struct ns_common&#x27;
   25 |         VFS_WARN_ON_ONCE(ns-&gt;ns_id == 0);
      |                          ~~  ^
/nix/store/r860nsk0z2953gjb1nflgqsdxk7mz5mb-linux-zen-6.19.9-dev/lib/modules/6.19.9-zen1/source/include/linux/ns_common.h:26:13: error: no member named &#x27;ns_id&#x27; in &#x27;struct ns_common&#x27;
   26 |         return ns-&gt;ns_id &lt;= NS_LAST_INIT_ID;
      |                ~~  ^
/nix/store/r860nsk0z2953gjb1nflgqsdxk7mz5mb-linux-zen-6.19.9-dev/lib/modules/6.19.9-zen1/source/include/linux/ns_common.h:62:26: error: no member named &#x27;__ns_ref_active&#x27; in &#x27;struct ns_common&#x27;
   62 |         return atomic_read(&amp;ns-&gt;__ns_ref_active);
      |                             ~~  ^
6 warnings and 3 errors generated.
make: *** [Makefile:67: opensnitch-dns.bc] Error 1</pre>

linuxPackages_zen.tsme-test
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/bash CC=/nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/bin/gcc LD=/nix/store/rfp8lhk4dl9syfn64rwb3h3c73426p08-binutils-2.44/bin/ld AR=/nix/store/hb2bs5fg5wkm04x565737qd5nh2hy5nk-gcc-wrapper-15.2.0/bin/ar NM=/nix/store/hb2bs5fg5wkm04x565737qd5nh2hy5nk-gcc-wrapper-15.2.0/bin/nm STRIP=/nix/store/rfp8lhk4dl9syfn64rwb3h3c73426p08-binutils-2.44/bin/strip OBJCOPY=/nix/store/hb2bs5fg5wkm04x565737qd5nh2hy5nk-gcc-wrapper-15.2.0/bin/objcopy OBJDUMP=/nix/store/hb2bs5fg5wkm04x565737qd5nh2hy5nk-gcc-wrapper-15.2.0/bin/objdump READELF=/nix/store/hb2bs5fg5wkm04x565737qd5nh2hy5nk-gcc-wrapper-15.2.0/bin/readelf HOSTCC=/nix/store/hb2bs5fg5wkm04x565737qd5nh2hy5nk-gcc-wrapper-15.2.0/bin/cc HOSTCXX=/nix/store/hb2bs5fg5wkm04x565737qd5nh2hy5nk-gcc-wrapper-15.2.0/bin/c++ HOSTAR=/nix/store/x7ikkplbrv5dlihy1bqq32gp6lilkval-binutils-wrapper-2.44/bin/ar HOSTLD=/nix/store/x7ikkplbrv5dlihy1bqq32gp6lilkval-binutils-wrapper-2.44/bin/ld ARCH=x86_64 CROSS_COMPILE= KBUILD_OUTPUT=/nix/store/r860nsk0z2953gjb1nflgqsdxk7mz5mb-linux-zen-6.19.9-dev/lib/modules/6.19.9-zen1/build KDIR=/nix/store/r860nsk0z2953gjb1nflgqsdxk7mz5mb-linux-zen-6.19.9-dev/lib/modules/6.19.9-zen1/build
make -C /nix/store/r860nsk0z2953gjb1nflgqsdxk7mz5mb-linux-zen-6.19.9-dev/lib/modules/6.19.9-zen1/build M=$PWD
make[1]: Entering directory &#x27;/nix/store/r860nsk0z2953gjb1nflgqsdxk7mz5mb-linux-zen-6.19.9-dev/lib/modules/6.19.9-zen1/build&#x27;
make[2]: Entering directory &#x27;/build/source&#x27;
  CC [M]  tsme-test.o
  MODPOST Module.symvers
ERROR: modpost: module tsme-test uses symbol __flush_tlb_all from namespace module:kvm,kvm-amd,kvm-intel, but does not import it.
make[4]: *** [/nix/store/r860nsk0z2953gjb1nflgqsdxk7mz5mb-linux-zen-6.19.9-dev/lib/modules/6.19.9-zen1/source/scripts/Makefile.modpost:147: Module.symvers] Error 1
make[3]: *** [/nix/store/r860nsk0z2953gjb1nflgqsdxk7mz5mb-linux-zen-6.19.9-dev/lib/modules/6.19.9-zen1/source/Makefile:2013: modpost] Error 2
make[2]: *** [/nix/store/r860nsk0z2953gjb1nflgqsdxk7mz5mb-linux-zen-6.19.9-dev/lib/modules/6.19.9-zen1/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/build/source&#x27;
make[1]: *** [/nix/store/r860nsk0z2953gjb1nflgqsdxk7mz5mb-linux-zen-6.19.9-dev/lib/modules/6.19.9-zen1/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/r860nsk0z2953gjb1nflgqsdxk7mz5mb-linux-zen-6.19.9-dev/lib/modules/6.19.9-zen1/build&#x27;
make: *** [Makefile:8: all] Error 2</pre>

linuxPackages_zen.virtualbox
<pre>  CC [M]  combined-agnostic2.o
  CC [M]  combined-os-specific.o
  LD [M]  vboxdrv.o
vboxdrv.o: warning: objtool: supdrvTracerCommonDeregisterImpl+0x3d: relocation to !ENDBR: supdrvTracerProbeFireStub+0x0
vboxdrv.o: warning: objtool: .export_symbol+0x4f8: data relocation to !ENDBR: SUPR0TracerFireProbe+0x0
vboxdrv.o: warning: objtool: g_aFunctions+0xe30: data relocation to !ENDBR: SUPR0TracerFireProbe+0x0
vboxdrv.o: warning: objtool: g_pfnSupdrvProbeFireKernel+0x0: data relocation to !ENDBR: supdrvTracerProbeFireStub+0x0
  MODPOST Module.symvers
ERROR: modpost: module vboxdrv uses symbol cr4_update_irqsoff from namespace module:kvm,kvm-amd,kvm-intel, but does not import it.
ERROR: modpost: module vboxdrv uses symbol cr4_read_shadow from namespace module:kvm,kvm-amd,kvm-intel, but does not import it.
ERROR: modpost: module vboxdrv uses symbol __flush_tlb_all from namespace module:kvm,kvm-amd,kvm-intel, but does not import it.
make[5]: *** [/nix/store/r860nsk0z2953gjb1nflgqsdxk7mz5mb-linux-zen-6.19.9-dev/lib/modules/6.19.9-zen1/source/scripts/Makefile.modpost:147: Module.symvers] Error 1
make[4]: *** [/nix/store/r860nsk0z2953gjb1nflgqsdxk7mz5mb-linux-zen-6.19.9-dev/lib/modules/6.19.9-zen1/source/Makefile:2013: modpost] Error 2
make[3]: *** [/nix/store/r860nsk0z2953gjb1nflgqsdxk7mz5mb-linux-zen-6.19.9-dev/lib/modules/6.19.9-zen1/source/Makefile:248: __sub-make] Error 2
make[3]: Leaving directory &#x27;/build/virtualbox-7.2.6-modsrc/vboxdrv&#x27;
make[2]: *** [/nix/store/r860nsk0z2953gjb1nflgqsdxk7mz5mb-linux-zen-6.19.9-dev/lib/modules/6.19.9-zen1/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/nix/store/r860nsk0z2953gjb1nflgqsdxk7mz5mb-linux-zen-6.19.9-dev/lib/modules/6.19.9-zen1/build&#x27;
make[1]: *** [/build/virtualbox-7.2.6-modsrc/vboxdrv/Makefile-footer.gmk:146: vboxdrv] Error 2
make[1]: Leaving directory &#x27;/build/virtualbox-7.2.6-modsrc/vboxdrv&#x27;
make: *** [Makefile:78: vboxdrv] Error 2</pre>

linuxPackages_zen.virtualboxGuestAdditions
<pre>make V= CONFIG_MODULE_SIG= CONFIG_MODULE_SIG_ALL= -C /nix/store/r860nsk0z2953gjb1nflgqsdxk7mz5mb-linux-zen-6.19.9-dev/lib/modules/6.19.9-zen1/build M=/build/src/vboxguest-7.2.6_NixOS/vboxguest SRCROOT=/build/src/vboxguest-7.2.6_NixOS/vboxguest -j4 modules
make[2]: Entering directory &#x27;/nix/store/r860nsk0z2953gjb1nflgqsdxk7mz5mb-linux-zen-6.19.9-dev/lib/modules/6.19.9-zen1/build&#x27;
make[3]: Entering directory &#x27;/build/src/vboxguest-7.2.6_NixOS/vboxguest&#x27;
  CC [M]  VBoxGuest-linux.o
  CC [M]  VBoxGuest-common.o
  CC [M]  common/string/strformatrt.o
  CC [M]  combined-agnostic.o
  CC [M]  combined-os-specific.o
  LD [M]  vboxguest.o
  MODPOST Module.symvers
ERROR: modpost: module vboxguest uses symbol __flush_tlb_all from namespace module:kvm,kvm-amd,kvm-intel, but does not import it.
make[5]: *** [/nix/store/r860nsk0z2953gjb1nflgqsdxk7mz5mb-linux-zen-6.19.9-dev/lib/modules/6.19.9-zen1/source/scripts/Makefile.modpost:147: Module.symvers] Error 1
make[4]: *** [/nix/store/r860nsk0z2953gjb1nflgqsdxk7mz5mb-linux-zen-6.19.9-dev/lib/modules/6.19.9-zen1/source/Makefile:2013: modpost] Error 2
make[3]: *** [/nix/store/r860nsk0z2953gjb1nflgqsdxk7mz5mb-linux-zen-6.19.9-dev/lib/modules/6.19.9-zen1/source/Makefile:248: __sub-make] Error 2
make[3]: Leaving directory &#x27;/build/src/vboxguest-7.2.6_NixOS/vboxguest&#x27;
make[2]: *** [/nix/store/r860nsk0z2953gjb1nflgqsdxk7mz5mb-linux-zen-6.19.9-dev/lib/modules/6.19.9-zen1/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/nix/store/r860nsk0z2953gjb1nflgqsdxk7mz5mb-linux-zen-6.19.9-dev/lib/modules/6.19.9-zen1/build&#x27;
make[1]: *** [/build/src/vboxguest-7.2.6_NixOS/vboxguest/Makefile-footer.gmk:146: vboxguest] Error 2
make[1]: Leaving directory &#x27;/build/src/vboxguest-7.2.6_NixOS/vboxguest&#x27;
make: *** [Makefile:49: vboxguest] Error 2</pre>

linuxPackages_zen.vmm_clock
<pre>make[2]: Entering directory &#x27;/build/source&#x27;
  CC [M]  vmm_clock_main.o
  CC [M]  pvclock.o
pvclock.c: In function &#x27;pvclock_clocksource_read&#x27;:
pvclock.c:64:17: error: implicit declaration of function &#x27;rdtsc&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
   64 |         delta = rdtsc() - tsc_timestamp;
      |                 ^~~~~
make[4]: *** [/nix/store/r860nsk0z2953gjb1nflgqsdxk7mz5mb-linux-zen-6.19.9-dev/lib/modules/6.19.9-zen1/source/scripts/Makefile.build:289: pvclock.o] Error 1
make[4]: *** Waiting for unfinished jobs....
vmm_clock_main.c: In function &#x27;vmm_detect&#x27;:
vmm_clock_main.c:134:24: error: implicit declaration of function &#x27;hypervisor_cpuid_base&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
  134 |                 return hypervisor_cpuid_base(&quot;OpenBSDVMM58&quot;, 0);
      |                        ^~~~~~~~~~~~~~~~~~~~~
make[4]: *** [/nix/store/r860nsk0z2953gjb1nflgqsdxk7mz5mb-linux-zen-6.19.9-dev/lib/modules/6.19.9-zen1/source/scripts/Makefile.build:289: vmm_clock_main.o] Error 1
make[3]: *** [/nix/store/r860nsk0z2953gjb1nflgqsdxk7mz5mb-linux-zen-6.19.9-dev/lib/modules/6.19.9-zen1/source/Makefile:2063: .] Error 2
make[2]: *** [/nix/store/r860nsk0z2953gjb1nflgqsdxk7mz5mb-linux-zen-6.19.9-dev/lib/modules/6.19.9-zen1/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/build/source&#x27;
make[1]: *** [/nix/store/r860nsk0z2953gjb1nflgqsdxk7mz5mb-linux-zen-6.19.9-dev/lib/modules/6.19.9-zen1/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/r860nsk0z2953gjb1nflgqsdxk7mz5mb-linux-zen-6.19.9-dev/lib/modules/6.19.9-zen1/build&#x27;
make: *** [Makefile:14: module] Error 2</pre>

---
### `aarch64-linux`

  :white_check_mark: 8 packages built:

- linuxPackages_zen.cpupower (linuxKernel.packages.linux_zen.cpupower)
- linuxPackages_zen.hyperv-daemons (linuxKernel.packages.linux_zen.hyperv-daemons)
- linuxPackages_zen.hyperv-daemons.bin (linuxKernel.packages.linux_zen.hyperv-daemons.bin)
- linuxPackages_zen.hyperv-daemons.lib (linuxKernel.packages.linux_zen.hyperv-daemons.lib)
- linuxPackages_zen.iio-utils (linuxKernel.packages.linux_zen.iio-utils)
- linuxPackages_zen.ply (linuxKernel.packages.linux_zen.ply)
- linuxPackages_zen.tmon (linuxKernel.packages.linux_zen.tmon)
- linuxPackages_zen.usbip (linuxKernel.packages.linux_zen.usbip)
