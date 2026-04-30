From: "returntoreality" <returntoreality@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxKernel.kernels.linux_zen: 6.19.12-zen1 -> 7.0.3-zen1
Date: Thu, 30 Apr 2026 22:27:59 +0000
Message-ID: <515186.c4356590293@nixpkgs.nixlore.dev>
In-Reply-To: <515186@nixpkgs.nixlore.dev>
References: <515186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515186#issuecomment-4356590293
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 515186`
Commit: `844f5ab81a64fa4150390ee82f0f4f9cd646b29e`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- linuxKernel.packages.linux_zen.broadcom_sta
- linuxPackages_zen.broadcom_sta

  :x: 15 packages failed to build:

- linuxPackages_zen.apfs (linuxKernel.packages.linux_zen.apfs)
- linuxPackages_zen.drbd (linuxKernel.packages.linux_zen.drbd)
- linuxPackages_zen.facetimehd (linuxKernel.packages.linux_zen.facetimehd)
- linuxPackages_zen.lkrg (linuxKernel.packages.linux_zen.lkrg)
- linuxPackages_zen.lttng-modules (linuxKernel.packages.linux_zen.lttng-modules)
- linuxPackages_zen.mbp2018-bridge-drv (linuxKernel.packages.linux_zen.mbp2018-bridge-drv)
- linuxPackages_zen.nullfs (linuxKernel.packages.linux_zen.nullfs)
- linuxPackages_zen.opensnitch-ebpf (linuxKernel.packages.linux_zen.opensnitch-ebpf)
- linuxPackages_zen.shufflecake (linuxKernel.packages.linux_zen.shufflecake)
- linuxPackages_zen.shufflecake.bin (linuxKernel.packages.linux_zen.shufflecake.bin)
- linuxPackages_zen.tsme-test (linuxKernel.packages.linux_zen.tsme-test)
- linuxPackages_zen.vhba (linuxKernel.packages.linux_zen.vhba)
- linuxPackages_zen.virtualbox (linuxKernel.packages.linux_zen.virtualbox)
- linuxPackages_zen.virtualboxGuestAdditions (linuxKernel.packages.linux_zen.virtualboxGuestAdditions)
- linuxPackages_zen.vmm_clock (linuxKernel.packages.linux_zen.vmm_clock)

  :white_check_mark: 99 packages built:

- linux_zen (linuxPackages_zen.kernel)
- linux_zen.dev (linuxPackages_zen.kernel.dev)
- linux_zen.modules (linuxPackages_zen.kernel.modules)
- linuxPackages_zen.acer-wmi-battery (linuxKernel.packages.linux_zen.acer-wmi-battery)
- linuxPackages_zen.acpi_call (linuxKernel.packages.linux_zen.acpi_call)
- linuxPackages_zen.ajantv2 (linuxKernel.packages.linux_zen.ajantv2)
- linuxPackages_zen.akvcam (linuxKernel.packages.linux_zen.akvcam)
- linuxPackages_zen.amdgpu-i2c (linuxKernel.packages.linux_zen.amdgpu-i2c)
- linuxPackages_zen.amneziawg (linuxKernel.packages.linux_zen.amneziawg)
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
- linuxPackages_zen.nvidia_x11_beta_open (linuxKernel.packages.linux_zen.nvidia_x11_beta_open)
- linuxPackages_zen.nvidia_x11_latest_open (linuxKernel.packages.linux_zen.nvidia_x11_latest_open, linuxPackages_zen.nvidia_x11_production_open, linuxPackages_zen.nvidia_x11_stable_open)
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
- linuxPackages_zen.virtio_vmmci (linuxKernel.packages.linux_zen.virtio_vmmci)
- linuxPackages_zen.vmware (linuxKernel.packages.linux_zen.vmware)
- linuxPackages_zen.x86_energy_perf_policy (linuxKernel.packages.linux_zen.x86_energy_perf_policy)
- linuxPackages_zen.xone (linuxKernel.packages.linux_zen.xone)
- linuxPackages_zen.xpad-noone (linuxKernel.packages.linux_zen.xpad-noone)
- linuxPackages_zen.xpadneo (linuxKernel.packages.linux_zen.xpadneo)
- linuxPackages_zen.yt6801 (linuxKernel.packages.linux_zen.yt6801)
- linuxPackages_zen.zenergy (linuxKernel.packages.linux_zen.zenergy)
- linuxPackages_zen.zenpower (linuxKernel.packages.linux_zen.zenpower)

---

Error logs: `x86_64-linux`

linuxPackages_zen.apfs
<pre>  CC [M]  btree.o
  CC [M]  compress.o
  CC [M]  dir.o
  CC [M]  extents.o
  CC [M]  file.o
file.c:216:27: error: initialization of &#x27;int (*)(struct inode *, enum fs_update_time,  unsigned int)&#x27; from incompatible pointer type &#x27;int (*)(struct inode *, int)&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
  216 |         .update_time    = apfs_update_time,
      |                           ^~~~~~~~~~~~~~~~
file.c:216:27: note: (near initialization for &#x27;apfs_file_inode_operations.update_time&#x27;)
In file included from file.c:6:
apfs.h:1046:12: note: &#x27;apfs_update_time&#x27; declared here
 1046 | extern int apfs_update_time(struct inode *inode, int flags);
      |            ^~~~~~~~~~~~~~~~
make[4]: *** [/nix/store/gf8jqnna0im1lsk11bvjfj0lfyllzrvf-linux-zen-7.0.3-dev/lib/modules/7.0.3-zen1/source/scripts/Makefile.build:289: file.o] Error 1
make[3]: *** [/nix/store/gf8jqnna0im1lsk11bvjfj0lfyllzrvf-linux-zen-7.0.3-dev/lib/modules/7.0.3-zen1/source/Makefile:2103: .] Error 2
make[2]: *** [/nix/store/gf8jqnna0im1lsk11bvjfj0lfyllzrvf-linux-zen-7.0.3-dev/lib/modules/7.0.3-zen1/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/build/source&#x27;
make[1]: *** [/nix/store/gf8jqnna0im1lsk11bvjfj0lfyllzrvf-linux-zen-7.0.3-dev/lib/modules/7.0.3-zen1/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/gf8jqnna0im1lsk11bvjfj0lfyllzrvf-linux-zen-7.0.3-dev/lib/modules/7.0.3-zen1/build&#x27;
make: *** [Makefile:23: default] Error 2</pre>

linuxPackages_zen.drbd
<pre>drbd_transport_tcp.c:498:41: note: expected &#x27;struct sockaddr_unsized *&#x27; but argument is of type &#x27;struct sockaddr *&#x27;
drbd_transport_tcp.c:505:44: error: passing argument 2 of &#x27;socket-&gt;ops-&gt;connect&#x27; from incompatible pointer type [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
  505 |         what = &quot;connect&quot;;
      |                                            ^
      |                                            |
      |                                            struct sockaddr *
drbd_transport_tcp.c:505:44: note: expected &#x27;struct sockaddr_unsized *&#x27; but argument is of type &#x27;struct sockaddr *&#x27;
drbd_transport_tcp.c: In function &#x27;dtt_init_listener&#x27;:
drbd_transport_tcp.c:1033:38: error: passing argument 2 of &#x27;s_listen-&gt;ops-&gt;bind&#x27; from incompatible pointer type [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
 1033 |
      |                                      ^
      |                                      |
      |                                      struct sockaddr *
drbd_transport_tcp.c:1033:38: note: expected &#x27;struct sockaddr_unsized *&#x27; but argument is of type &#x27;struct sockaddr *&#x27;
make[4]: *** [/nix/store/gf8jqnna0im1lsk11bvjfj0lfyllzrvf-linux-zen-7.0.3-dev/lib/modules/7.0.3-zen1/source/scripts/Makefile.build:289: drbd_transport_tcp.o] Error 1
make[3]: *** [/nix/store/gf8jqnna0im1lsk11bvjfj0lfyllzrvf-linux-zen-7.0.3-dev/lib/modules/7.0.3-zen1/source/Makefile:2103: .] Error 2
make[2]: *** [/nix/store/gf8jqnna0im1lsk11bvjfj0lfyllzrvf-linux-zen-7.0.3-dev/lib/modules/7.0.3-zen1/source/Makefile:248: __sub-make] Error 2
make[1]: *** [Makefile:248: kbuild] Error 2
make[1]: Leaving directory &#x27;/build/drbd-9.2.16/drbd&#x27;
make: *** [Makefile:131: module] Error 2</pre>

linuxPackages_zen.facetimehd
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
make[4]: *** [/nix/store/gf8jqnna0im1lsk11bvjfj0lfyllzrvf-linux-zen-7.0.3-dev/lib/modules/7.0.3-zen1/source/scripts/Makefile.build:289: fthd_v4l2.o] Error 1
make[3]: *** [/nix/store/gf8jqnna0im1lsk11bvjfj0lfyllzrvf-linux-zen-7.0.3-dev/lib/modules/7.0.3-zen1/source/Makefile:2103: .] Error 2
make[2]: *** [/nix/store/gf8jqnna0im1lsk11bvjfj0lfyllzrvf-linux-zen-7.0.3-dev/lib/modules/7.0.3-zen1/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/build/source&#x27;
make[1]: *** [/nix/store/gf8jqnna0im1lsk11bvjfj0lfyllzrvf-linux-zen-7.0.3-dev/lib/modules/7.0.3-zen1/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/gf8jqnna0im1lsk11bvjfj0lfyllzrvf-linux-zen-7.0.3-dev/lib/modules/7.0.3-zen1/build&#x27;
make: *** [Makefile:12: all] Error 2</pre>

linuxPackages_zen.lkrg
<pre>src/modules/net/net.c: In function &#x27;maybe_reconnect&#x27;:
src/modules/net/net.c:143:45: error: passing argument 2 of &#x27;sk-&gt;ops-&gt;connect&#x27; from incompatible pointer type [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
  143 |         switch ((err = sk-&gt;ops-&gt;connect(sk, (struct sockaddr *)&amp;saddr, sizeof(saddr), O_WRONLY))) {
      |                                             ^~~~~~~~~~~~~~~~~~~~~~~~~
      |                                             |
      |                                             struct sockaddr *
src/modules/net/net.c:143:45: note: expected &#x27;struct sockaddr_unsized *&#x27; but argument is of type &#x27;struct sockaddr *&#x27;
  CC [M]  src/modules/exploit_detection/syscalls/p_sys_setfsuid/p_sys_setfsuid.o
  CC [M]  src/modules/exploit_detection/syscalls/p_sys_setgid/p_sys_setgid.o
  CC [M]  src/modules/exploit_detection/syscalls/p_sys_setregid/p_sys_setregid.o
  CC [M]  src/modules/exploit_detection/syscalls/p_sys_setresgid/p_sys_setresgid.o
  CC [M]  src/modules/exploit_detection/syscalls/p_sys_setfsgid/p_sys_setfsgid.o
make[4]: *** [/nix/store/gf8jqnna0im1lsk11bvjfj0lfyllzrvf-linux-zen-7.0.3-dev/lib/modules/7.0.3-zen1/source/scripts/Makefile.build:289: src/modules/net/net.o] Error 1
make[4]: *** Waiting for unfinished jobs....
make[3]: *** [/nix/store/gf8jqnna0im1lsk11bvjfj0lfyllzrvf-linux-zen-7.0.3-dev/lib/modules/7.0.3-zen1/source/Makefile:2103: .] Error 2
make[2]: *** [/nix/store/gf8jqnna0im1lsk11bvjfj0lfyllzrvf-linux-zen-7.0.3-dev/lib/modules/7.0.3-zen1/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/build/source&#x27;
make[1]: *** [/nix/store/gf8jqnna0im1lsk11bvjfj0lfyllzrvf-linux-zen-7.0.3-dev/lib/modules/7.0.3-zen1/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/gf8jqnna0im1lsk11bvjfj0lfyllzrvf-linux-zen-7.0.3-dev/lib/modules/7.0.3-zen1/build&#x27;
make: *** [Makefile:88: all] Error 2</pre>

linuxPackages_zen.lttng-modules
<pre>      |         ^~~~~~~~~~~~~~~~~~~~~~~~
probes/../../include/lttng/tracepoint-event-impl.h:838:9: note: in expansion of macro &#x27;_ctf_integer_ext_isuser0&#x27;
  838 |         _ctf_integer_ext_isuser##_user(_type, _item, _user_src, _byte_order, _base, _nowrite)
      |         ^~~~~~~~~~~~~~~~~~~~~~~
probes/../../include/lttng/events-write.h:10:9: note: in expansion of macro &#x27;_ctf_integer_ext&#x27;
   10 |         _ctf_integer_ext(_type, _item, _src, __BYTE_ORDER, 10, 0, 0)
      |         ^~~~~~~~~~~~~~~~
probes/../../include/instrumentation/events/writeback.h:959:17: note: in expansion of macro &#x27;ctf_integer&#x27;
  959 |                 ctf_integer(unsigned long, state, inode-&gt;i_state)
      |                 ^~~~~~~~~~~
make[5]: *** [/nix/store/gf8jqnna0im1lsk11bvjfj0lfyllzrvf-linux-zen-7.0.3-dev/lib/modules/7.0.3-zen1/source/scripts/Makefile.build:289: probes/lttng-probe-writeback.o] Error 1
make[5]: *** [/nix/store/gf8jqnna0im1lsk11bvjfj0lfyllzrvf-linux-zen-7.0.3-dev/lib/modules/7.0.3-zen1/source/scripts/Makefile.build:289: probes/lttng-probe-btrfs.o] Error 1
make[4]: *** [/nix/store/gf8jqnna0im1lsk11bvjfj0lfyllzrvf-linux-zen-7.0.3-dev/lib/modules/7.0.3-zen1/source/scripts/Makefile.build:548: probes] Error 2
make[4]: *** Waiting for unfinished jobs....
make[3]: *** [/nix/store/gf8jqnna0im1lsk11bvjfj0lfyllzrvf-linux-zen-7.0.3-dev/lib/modules/7.0.3-zen1/source/Makefile:2103: .] Error 2
make[2]: *** [/nix/store/gf8jqnna0im1lsk11bvjfj0lfyllzrvf-linux-zen-7.0.3-dev/lib/modules/7.0.3-zen1/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/build/source/src&#x27;
make[1]: *** [/nix/store/gf8jqnna0im1lsk11bvjfj0lfyllzrvf-linux-zen-7.0.3-dev/lib/modules/7.0.3-zen1/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/gf8jqnna0im1lsk11bvjfj0lfyllzrvf-linux-zen-7.0.3-dev/lib/modules/7.0.3-zen1/build&#x27;
make: *** [Makefile:31: modules] Error 2</pre>

linuxPackages_zen.mbp2018-bridge-drv
<pre>  652 |     aaudio_class = class_create(THIS_MODULE, &quot;aaudio&quot;);
      |                                 ^~~~~~~~~~~
In file included from /nix/store/gf8jqnna0im1lsk11bvjfj0lfyllzrvf-linux-zen-7.0.3-dev/lib/modules/7.0.3-zen1/source/include/linux/device.h:30,
                 from /nix/store/gf8jqnna0im1lsk11bvjfj0lfyllzrvf-linux-zen-7.0.3-dev/lib/modules/7.0.3-zen1/source/include/linux/pci.h:37:
/nix/store/gf8jqnna0im1lsk11bvjfj0lfyllzrvf-linux-zen-7.0.3-dev/lib/modules/7.0.3-zen1/source/include/linux/device/class.h:226:54: note: expected &#x27;const char *&#x27; but argument is of type &#x27;struct module *&#x27;
  226 | struct class * __must_check class_create(const char *name);
      |                                          ~~~~~~~~~~~~^~~~
audio/audio.c:652:20: error: too many arguments to function &#x27;class_create&#x27;; expected 1, have 2
  652 |     aaudio_class = class_create(THIS_MODULE, &quot;aaudio&quot;);
      |                    ^~~~~~~~~~~~              ~~~~~~~~
/nix/store/gf8jqnna0im1lsk11bvjfj0lfyllzrvf-linux-zen-7.0.3-dev/lib/modules/7.0.3-zen1/source/include/linux/device/class.h:226:29: note: declared here
  226 | struct class * __must_check class_create(const char *name);
      |                             ^~~~~~~~~~~~
make[3]: *** [/nix/store/gf8jqnna0im1lsk11bvjfj0lfyllzrvf-linux-zen-7.0.3-dev/lib/modules/7.0.3-zen1/source/scripts/Makefile.build:289: mailbox.o] Error 1
make[3]: *** [/nix/store/gf8jqnna0im1lsk11bvjfj0lfyllzrvf-linux-zen-7.0.3-dev/lib/modules/7.0.3-zen1/source/scripts/Makefile.build:289: audio/audio.o] Error 1
make[2]: *** [/nix/store/gf8jqnna0im1lsk11bvjfj0lfyllzrvf-linux-zen-7.0.3-dev/lib/modules/7.0.3-zen1/source/Makefile:2103: .] Error 2
make[1]: *** [/nix/store/gf8jqnna0im1lsk11bvjfj0lfyllzrvf-linux-zen-7.0.3-dev/lib/modules/7.0.3-zen1/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory &#x27;/build/source&#x27;
make: *** [/nix/store/gf8jqnna0im1lsk11bvjfj0lfyllzrvf-linux-zen-7.0.3-dev/lib/modules/7.0.3-zen1/source/Makefile:248: __sub-make] Error 2
make: Leaving directory &#x27;/nix/store/gf8jqnna0im1lsk11bvjfj0lfyllzrvf-linux-zen-7.0.3-dev/lib/modules/7.0.3-zen1/build&#x27;</pre>

linuxPackages_zen.nullfs
<pre>make -C /nix/store/gf8jqnna0im1lsk11bvjfj0lfyllzrvf-linux-zen-7.0.3-dev/lib/modules/7.0.3-zen1/build M=/build/source modules
make[1]: Entering directory &#x27;/nix/store/gf8jqnna0im1lsk11bvjfj0lfyllzrvf-linux-zen-7.0.3-dev/lib/modules/7.0.3-zen1/build&#x27;
make[2]: Entering directory &#x27;/build/source&#x27;
  CC [M]  nullfs.o
nullfs.c:713:6: error: &#x27;struct file_system_type&#x27; has no member named &#x27;mount&#x27;
  713 |     .mount      = nullfs_get_super,
      |      ^~~~~
nullfs.c:713:19: error: initialization of &#x27;int&#x27; from &#x27;struct dentry * (*)(struct file_system_type *, int,  const char *, void *)&#x27; makes integer from pointer without a cast [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wint-conversion-Wint-conversion8;;]
  713 |     .mount      = nullfs_get_super,
      |                   ^~~~~~~~~~~~~~~~
nullfs.c:713:19: note: (near initialization for &#x27;nullfs_type.fs_flags&#x27;)
nullfs.c:713:19: error: initializer element is not computable at load time
nullfs.c:713:19: note: (near initialization for &#x27;nullfs_type.fs_flags&#x27;)
make[4]: *** [/nix/store/gf8jqnna0im1lsk11bvjfj0lfyllzrvf-linux-zen-7.0.3-dev/lib/modules/7.0.3-zen1/source/scripts/Makefile.build:289: nullfs.o] Error 1
make[3]: *** [/nix/store/gf8jqnna0im1lsk11bvjfj0lfyllzrvf-linux-zen-7.0.3-dev/lib/modules/7.0.3-zen1/source/Makefile:2103: .] Error 2
make[2]: *** [/nix/store/gf8jqnna0im1lsk11bvjfj0lfyllzrvf-linux-zen-7.0.3-dev/lib/modules/7.0.3-zen1/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/build/source&#x27;
make[1]: *** [/nix/store/gf8jqnna0im1lsk11bvjfj0lfyllzrvf-linux-zen-7.0.3-dev/lib/modules/7.0.3-zen1/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/gf8jqnna0im1lsk11bvjfj0lfyllzrvf-linux-zen-7.0.3-dev/lib/modules/7.0.3-zen1/build&#x27;
make: *** [Makefile:5: ko] Error 2</pre>

linuxPackages_zen.opensnitch-ebpf
<pre>In file included from /nix/store/gf8jqnna0im1lsk11bvjfj0lfyllzrvf-linux-zen-7.0.3-dev/lib/modules/7.0.3-zen1/source/include/linux/ptrace.h:10:
In file included from /nix/store/gf8jqnna0im1lsk11bvjfj0lfyllzrvf-linux-zen-7.0.3-dev/lib/modules/7.0.3-zen1/source/include/linux/pid_namespace.h:11:
In file included from /nix/store/gf8jqnna0im1lsk11bvjfj0lfyllzrvf-linux-zen-7.0.3-dev/lib/modules/7.0.3-zen1/source/include/linux/ns_common.h:5:
/nix/store/gf8jqnna0im1lsk11bvjfj0lfyllzrvf-linux-zen-7.0.3-dev/lib/modules/7.0.3-zen1/source/include/linux/ns/ns_common_types.h:119:3: warning: declaration does not declare anything [-Wmissing-declarations]
  119 |                 struct ns_tree;
      |                 ^~~~~~~~~~~~~~
In file included from opensnitch-dns.c:25:
In file included from /nix/store/gf8jqnna0im1lsk11bvjfj0lfyllzrvf-linux-zen-7.0.3-dev/lib/modules/7.0.3-zen1/source/include/linux/ptrace.h:10:
In file included from /nix/store/gf8jqnna0im1lsk11bvjfj0lfyllzrvf-linux-zen-7.0.3-dev/lib/modules/7.0.3-zen1/source/include/linux/pid_namespace.h:11:
/nix/store/gf8jqnna0im1lsk11bvjfj0lfyllzrvf-linux-zen-7.0.3-dev/lib/modules/7.0.3-zen1/source/include/linux/ns_common.h:25:23: error: no member named &#x27;ns_id&#x27; in &#x27;struct ns_common&#x27;
   25 |         VFS_WARN_ON_ONCE(ns-&gt;ns_id == 0);
      |                          ~~  ^
/nix/store/gf8jqnna0im1lsk11bvjfj0lfyllzrvf-linux-zen-7.0.3-dev/lib/modules/7.0.3-zen1/source/include/linux/ns_common.h:26:13: error: no member named &#x27;ns_id&#x27; in &#x27;struct ns_common&#x27;
   26 |         return ns-&gt;ns_id &lt;= NS_LAST_INIT_ID;
      |                ~~  ^
/nix/store/gf8jqnna0im1lsk11bvjfj0lfyllzrvf-linux-zen-7.0.3-dev/lib/modules/7.0.3-zen1/source/include/linux/ns_common.h:62:26: error: no member named &#x27;__ns_ref_active&#x27; in &#x27;struct ns_common&#x27;
   62 |         return atomic_read(&amp;ns-&gt;__ns_ref_active);
      |                             ~~  ^
7 warnings and 4 errors generated.
make: *** [Makefile:67: opensnitch-dns.bc] Error 1</pre>

linuxPackages_zen.shufflecake
<pre>make[2]: Entering directory &#x27;/nix/store/gf8jqnna0im1lsk11bvjfj0lfyllzrvf-linux-zen-7.0.3-dev/lib/modules/7.0.3-zen1/build&#x27;
make[3]: Entering directory &#x27;/build/source/dm-sflc/bin&#x27;
  CC [M]  sflc.o
  CC [M]  dev_vol.o
  CC [M]  sysfs.o
  CC [M]  legacy/sflc_legacy.o
  CC [M]  legacy/target.o
legacy/target.c: In function &#x27;sflegc_parse_ctor_args&#x27;:
legacy/target.c:119:15: error: implicit declaration of function &#x27;hex2bin&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
  119 |         err = hex2bin(args-&gt;enckey, argv[i++], SFLEGC_SK_KEY_LEN);
      |               ^~~~~~~
make[5]: *** [/nix/store/gf8jqnna0im1lsk11bvjfj0lfyllzrvf-linux-zen-7.0.3-dev/lib/modules/7.0.3-zen1/source/scripts/Makefile.build:289: legacy/target.o] Error 1
make[4]: *** [/nix/store/gf8jqnna0im1lsk11bvjfj0lfyllzrvf-linux-zen-7.0.3-dev/lib/modules/7.0.3-zen1/source/Makefile:2103: .] Error 2
make[3]: *** [/nix/store/gf8jqnna0im1lsk11bvjfj0lfyllzrvf-linux-zen-7.0.3-dev/lib/modules/7.0.3-zen1/source/Makefile:248: __sub-make] Error 2
make[3]: Leaving directory &#x27;/build/source/dm-sflc/bin&#x27;
make[2]: *** [/nix/store/gf8jqnna0im1lsk11bvjfj0lfyllzrvf-linux-zen-7.0.3-dev/lib/modules/7.0.3-zen1/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/nix/store/gf8jqnna0im1lsk11bvjfj0lfyllzrvf-linux-zen-7.0.3-dev/lib/modules/7.0.3-zen1/build&#x27;
make[1]: *** [Makefile:28: default] Error 2
make[1]: Leaving directory &#x27;/build/source/dm-sflc&#x27;
make: *** [Makefile:26: default] Error 2</pre>

linuxPackages_zen.tsme-test
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/i27rhb3nr65rkrwz36bchkwmav6ggsmn-bash-5.3p9/bin/bash CC=/nix/store/sanx9fg8mry8mq92zhlm5qvb83qlxrlx-gcc-15.2.0/bin/gcc LD=/nix/store/p2vkw5s89ff1fs2d2rxqxiqil9s0jpcm-binutils-2.46/bin/ld AR=/nix/store/qd70v8g0561vm8m33kmnp79z00cgyi5n-gcc-wrapper-15.2.0/bin/ar NM=/nix/store/qd70v8g0561vm8m33kmnp79z00cgyi5n-gcc-wrapper-15.2.0/bin/nm STRIP=/nix/store/p2vkw5s89ff1fs2d2rxqxiqil9s0jpcm-binutils-2.46/bin/strip OBJCOPY=/nix/store/qd70v8g0561vm8m33kmnp79z00cgyi5n-gcc-wrapper-15.2.0/bin/objcopy OBJDUMP=/nix/store/qd70v8g0561vm8m33kmnp79z00cgyi5n-gcc-wrapper-15.2.0/bin/objdump READELF=/nix/store/qd70v8g0561vm8m33kmnp79z00cgyi5n-gcc-wrapper-15.2.0/bin/readelf HOSTCC=/nix/store/qd70v8g0561vm8m33kmnp79z00cgyi5n-gcc-wrapper-15.2.0/bin/cc HOSTCXX=/nix/store/qd70v8g0561vm8m33kmnp79z00cgyi5n-gcc-wrapper-15.2.0/bin/c++ HOSTAR=/nix/store/kfwagnh6i1mysf7vxq679rzh30z9zj3g-binutils-wrapper-2.46/bin/ar HOSTLD=/nix/store/kfwagnh6i1mysf7vxq679rzh30z9zj3g-binutils-wrapper-2.46/bin/ld ARCH=x86_64 CROSS_COMPILE= KBUILD_OUTPUT=/nix/store/gf8jqnna0im1lsk11bvjfj0lfyllzrvf-linux-zen-7.0.3-dev/lib/modules/7.0.3-zen1/build KDIR=/nix/store/gf8jqnna0im1lsk11bvjfj0lfyllzrvf-linux-zen-7.0.3-dev/lib/modules/7.0.3-zen1/build
make -C /nix/store/gf8jqnna0im1lsk11bvjfj0lfyllzrvf-linux-zen-7.0.3-dev/lib/modules/7.0.3-zen1/build M=$PWD
make[1]: Entering directory &#x27;/nix/store/gf8jqnna0im1lsk11bvjfj0lfyllzrvf-linux-zen-7.0.3-dev/lib/modules/7.0.3-zen1/build&#x27;
make[2]: Entering directory &#x27;/build/source&#x27;
  CC [M]  tsme-test.o
  MODPOST Module.symvers
ERROR: modpost: module tsme-test uses symbol __flush_tlb_all from namespace module:kvm,kvm-amd,kvm-intel, but does not import it.
make[4]: *** [/nix/store/gf8jqnna0im1lsk11bvjfj0lfyllzrvf-linux-zen-7.0.3-dev/lib/modules/7.0.3-zen1/source/scripts/Makefile.modpost:147: Module.symvers] Error 1
make[3]: *** [/nix/store/gf8jqnna0im1lsk11bvjfj0lfyllzrvf-linux-zen-7.0.3-dev/lib/modules/7.0.3-zen1/source/Makefile:2053: modpost] Error 2
make[2]: *** [/nix/store/gf8jqnna0im1lsk11bvjfj0lfyllzrvf-linux-zen-7.0.3-dev/lib/modules/7.0.3-zen1/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/build/source&#x27;
make[1]: *** [/nix/store/gf8jqnna0im1lsk11bvjfj0lfyllzrvf-linux-zen-7.0.3-dev/lib/modules/7.0.3-zen1/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/gf8jqnna0im1lsk11bvjfj0lfyllzrvf-linux-zen-7.0.3-dev/lib/modules/7.0.3-zen1/build&#x27;
make: *** [Makefile:8: all] Error 2</pre>

linuxPackages_zen.vhba
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/i27rhb3nr65rkrwz36bchkwmav6ggsmn-bash-5.3p9/bin/bash CC=/nix/store/sanx9fg8mry8mq92zhlm5qvb83qlxrlx-gcc-15.2.0/bin/gcc LD=/nix/store/p2vkw5s89ff1fs2d2rxqxiqil9s0jpcm-binutils-2.46/bin/ld AR=/nix/store/qd70v8g0561vm8m33kmnp79z00cgyi5n-gcc-wrapper-15.2.0/bin/ar NM=/nix/store/qd70v8g0561vm8m33kmnp79z00cgyi5n-gcc-wrapper-15.2.0/bin/nm STRIP=/nix/store/p2vkw5s89ff1fs2d2rxqxiqil9s0jpcm-binutils-2.46/bin/strip OBJCOPY=/nix/store/qd70v8g0561vm8m33kmnp79z00cgyi5n-gcc-wrapper-15.2.0/bin/objcopy OBJDUMP=/nix/store/qd70v8g0561vm8m33kmnp79z00cgyi5n-gcc-wrapper-15.2.0/bin/objdump READELF=/nix/store/qd70v8g0561vm8m33kmnp79z00cgyi5n-gcc-wrapper-15.2.0/bin/readelf HOSTCC=/nix/store/qd70v8g0561vm8m33kmnp79z00cgyi5n-gcc-wrapper-15.2.0/bin/cc HOSTCXX=/nix/store/qd70v8g0561vm8m33kmnp79z00cgyi5n-gcc-wrapper-15.2.0/bin/c++ HOSTAR=/nix/store/kfwagnh6i1mysf7vxq679rzh30z9zj3g-binutils-wrapper-2.46/bin/ar HOSTLD=/nix/store/kfwagnh6i1mysf7vxq679rzh30z9zj3g-binutils-wrapper-2.46/bin/ld ARCH=x86_64 CROSS_COMPILE= KBUILD_OUTPUT=/nix/store/gf8jqnna0im1lsk11bvjfj0lfyllzrvf-linux-zen-7.0.3-dev/lib/modules/7.0.3-zen1/build KDIR=/nix/store/gf8jqnna0im1lsk11bvjfj0lfyllzrvf-linux-zen-7.0.3-dev/lib/modules/7.0.3-zen1/build INSTALL_MOD_PATH=\$\(out\)
make -C /nix/store/gf8jqnna0im1lsk11bvjfj0lfyllzrvf-linux-zen-7.0.3-dev/lib/modules/7.0.3-zen1/build M=/build/vhba-module-20250329 modules
make[1]: Entering directory &#x27;/nix/store/gf8jqnna0im1lsk11bvjfj0lfyllzrvf-linux-zen-7.0.3-dev/lib/modules/7.0.3-zen1/build&#x27;
make[2]: Entering directory &#x27;/build/vhba-module-20250329&#x27;
  CC [M]  vhba.o
vhba.c:532:21: error: initialization of &#x27;enum scsi_qc_status (*)(struct Scsi_Host *, struct scsi_cmnd *)&#x27; from incompatible pointer type &#x27;int (*)(struct Scsi_Host *, struct scsi_cmnd *)&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
  532 |     .queuecommand = vhba_queuecommand,
      |                     ^~~~~~~~~~~~~~~~~
vhba.c:532:21: note: (near initialization for &#x27;vhba_template.queuecommand&#x27;)
vhba.c:474:12: note: &#x27;vhba_queuecommand&#x27; declared here
  474 | static int vhba_queuecommand (struct Scsi_Host *shost, struct scsi_cmnd *cmd)
      |            ^~~~~~~~~~~~~~~~~
make[4]: *** [/nix/store/gf8jqnna0im1lsk11bvjfj0lfyllzrvf-linux-zen-7.0.3-dev/lib/modules/7.0.3-zen1/source/scripts/Makefile.build:289: vhba.o] Error 1
make[3]: *** [/nix/store/gf8jqnna0im1lsk11bvjfj0lfyllzrvf-linux-zen-7.0.3-dev/lib/modules/7.0.3-zen1/source/Makefile:2103: .] Error 2
make[2]: *** [/nix/store/gf8jqnna0im1lsk11bvjfj0lfyllzrvf-linux-zen-7.0.3-dev/lib/modules/7.0.3-zen1/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/build/vhba-module-20250329&#x27;
make[1]: *** [/nix/store/gf8jqnna0im1lsk11bvjfj0lfyllzrvf-linux-zen-7.0.3-dev/lib/modules/7.0.3-zen1/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/gf8jqnna0im1lsk11bvjfj0lfyllzrvf-linux-zen-7.0.3-dev/lib/modules/7.0.3-zen1/build&#x27;
make: *** [Makefile:14: modules] Error 2</pre>

linuxPackages_zen.virtualbox
<pre>  CC [M]  combined-agnostic2.o
  CC [M]  combined-os-specific.o
  LD [M]  vboxdrv.o
vboxdrv.o: warning: objtool: supdrvTracerCommonDeregisterImpl+0x3d: relocation to !ENDBR: supdrvTracerProbeFireStub+0x0
vboxdrv.o: warning: objtool: g_aFunctions+0xe30: data relocation to !ENDBR: SUPR0TracerFireProbe+0x0
vboxdrv.o: warning: objtool: g_pfnSupdrvProbeFireKernel+0x0: data relocation to !ENDBR: supdrvTracerProbeFireStub+0x0
vboxdrv.o: warning: objtool: .export_symbol+0x4f8: data relocation to !ENDBR: SUPR0TracerFireProbe+0x0
  MODPOST Module.symvers
ERROR: modpost: module vboxdrv uses symbol cr4_update_irqsoff from namespace module:kvm,kvm-amd,kvm-intel, but does not import it.
ERROR: modpost: module vboxdrv uses symbol cr4_read_shadow from namespace module:kvm,kvm-amd,kvm-intel, but does not import it.
ERROR: modpost: module vboxdrv uses symbol __flush_tlb_all from namespace module:kvm,kvm-amd,kvm-intel, but does not import it.
make[5]: *** [/nix/store/gf8jqnna0im1lsk11bvjfj0lfyllzrvf-linux-zen-7.0.3-dev/lib/modules/7.0.3-zen1/source/scripts/Makefile.modpost:147: Module.symvers] Error 1
make[4]: *** [/nix/store/gf8jqnna0im1lsk11bvjfj0lfyllzrvf-linux-zen-7.0.3-dev/lib/modules/7.0.3-zen1/source/Makefile:2053: modpost] Error 2
make[3]: *** [/nix/store/gf8jqnna0im1lsk11bvjfj0lfyllzrvf-linux-zen-7.0.3-dev/lib/modules/7.0.3-zen1/source/Makefile:248: __sub-make] Error 2
make[3]: Leaving directory &#x27;/build/virtualbox-7.2.6-modsrc/vboxdrv&#x27;
make[2]: *** [/nix/store/gf8jqnna0im1lsk11bvjfj0lfyllzrvf-linux-zen-7.0.3-dev/lib/modules/7.0.3-zen1/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/nix/store/gf8jqnna0im1lsk11bvjfj0lfyllzrvf-linux-zen-7.0.3-dev/lib/modules/7.0.3-zen1/build&#x27;
make[1]: *** [/build/virtualbox-7.2.6-modsrc/vboxdrv/Makefile-footer.gmk:146: vboxdrv] Error 2
make[1]: Leaving directory &#x27;/build/virtualbox-7.2.6-modsrc/vboxdrv&#x27;
make: *** [Makefile:78: vboxdrv] Error 2</pre>

linuxPackages_zen.virtualboxGuestAdditions
<pre>make V= CONFIG_MODULE_SIG= CONFIG_MODULE_SIG_ALL= -C /nix/store/gf8jqnna0im1lsk11bvjfj0lfyllzrvf-linux-zen-7.0.3-dev/lib/modules/7.0.3-zen1/build M=/build/src/vboxguest-7.2.6_NixOS/vboxguest SRCROOT=/build/src/vboxguest-7.2.6_NixOS/vboxguest -j32 modules
make[2]: Entering directory &#x27;/nix/store/gf8jqnna0im1lsk11bvjfj0lfyllzrvf-linux-zen-7.0.3-dev/lib/modules/7.0.3-zen1/build&#x27;
make[3]: Entering directory &#x27;/build/src/vboxguest-7.2.6_NixOS/vboxguest&#x27;
  CC [M]  VBoxGuest-linux.o
  CC [M]  VBoxGuest-common.o
  CC [M]  common/string/strformatrt.o
  CC [M]  combined-agnostic.o
  CC [M]  combined-os-specific.o
  LD [M]  vboxguest.o
  MODPOST Module.symvers
ERROR: modpost: module vboxguest uses symbol __flush_tlb_all from namespace module:kvm,kvm-amd,kvm-intel, but does not import it.
make[5]: *** [/nix/store/gf8jqnna0im1lsk11bvjfj0lfyllzrvf-linux-zen-7.0.3-dev/lib/modules/7.0.3-zen1/source/scripts/Makefile.modpost:147: Module.symvers] Error 1
make[4]: *** [/nix/store/gf8jqnna0im1lsk11bvjfj0lfyllzrvf-linux-zen-7.0.3-dev/lib/modules/7.0.3-zen1/source/Makefile:2053: modpost] Error 2
make[3]: *** [/nix/store/gf8jqnna0im1lsk11bvjfj0lfyllzrvf-linux-zen-7.0.3-dev/lib/modules/7.0.3-zen1/source/Makefile:248: __sub-make] Error 2
make[3]: Leaving directory &#x27;/build/src/vboxguest-7.2.6_NixOS/vboxguest&#x27;
make[2]: *** [/nix/store/gf8jqnna0im1lsk11bvjfj0lfyllzrvf-linux-zen-7.0.3-dev/lib/modules/7.0.3-zen1/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/nix/store/gf8jqnna0im1lsk11bvjfj0lfyllzrvf-linux-zen-7.0.3-dev/lib/modules/7.0.3-zen1/build&#x27;
make[1]: *** [/build/src/vboxguest-7.2.6_NixOS/vboxguest/Makefile-footer.gmk:146: vboxguest] Error 2
make[1]: Leaving directory &#x27;/build/src/vboxguest-7.2.6_NixOS/vboxguest&#x27;
make: *** [Makefile:49: vboxguest] Error 2</pre>

linuxPackages_zen.vmm_clock
<pre>make[2]: Entering directory &#x27;/build/source&#x27;
  CC [M]  vmm_clock_main.o
  CC [M]  pvclock.o
pvclock.c: In function &#x27;pvclock_clocksource_read&#x27;:
pvclock.c:64:17: error: implicit declaration of function &#x27;rdtsc&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
   64 |         delta = rdtsc() - tsc_timestamp;
      |                 ^~~~~
make[4]: *** [/nix/store/gf8jqnna0im1lsk11bvjfj0lfyllzrvf-linux-zen-7.0.3-dev/lib/modules/7.0.3-zen1/source/scripts/Makefile.build:289: pvclock.o] Error 1
make[4]: *** Waiting for unfinished jobs....
vmm_clock_main.c: In function &#x27;vmm_detect&#x27;:
vmm_clock_main.c:134:24: error: implicit declaration of function &#x27;hypervisor_cpuid_base&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
  134 |                 return hypervisor_cpuid_base(&quot;OpenBSDVMM58&quot;, 0);
      |                        ^~~~~~~~~~~~~~~~~~~~~
make[4]: *** [/nix/store/gf8jqnna0im1lsk11bvjfj0lfyllzrvf-linux-zen-7.0.3-dev/lib/modules/7.0.3-zen1/source/scripts/Makefile.build:289: vmm_clock_main.o] Error 1
make[3]: *** [/nix/store/gf8jqnna0im1lsk11bvjfj0lfyllzrvf-linux-zen-7.0.3-dev/lib/modules/7.0.3-zen1/source/Makefile:2103: .] Error 2
make[2]: *** [/nix/store/gf8jqnna0im1lsk11bvjfj0lfyllzrvf-linux-zen-7.0.3-dev/lib/modules/7.0.3-zen1/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/build/source&#x27;
make[1]: *** [/nix/store/gf8jqnna0im1lsk11bvjfj0lfyllzrvf-linux-zen-7.0.3-dev/lib/modules/7.0.3-zen1/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/gf8jqnna0im1lsk11bvjfj0lfyllzrvf-linux-zen-7.0.3-dev/lib/modules/7.0.3-zen1/build&#x27;
make: *** [Makefile:14: module] Error 2</pre>
