From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] linuxKernel.kernels.linux_zen: 6.17.9 -> 6.18
Date: Sun, 07 Dec 2025 17:18:50 +0000
Message-ID: <468697.c3622595402@nixpkgs.nixlore.dev>
In-Reply-To: <468697@nixpkgs.nixlore.dev>
References: <468697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468697#issuecomment-3622595402
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 468697 --additional-package linuxKernel.kernels.linux_zen --additional-package linuxKernel.kernels.linux_zen.passthru.tests`
Commit: `a6b05b5005164c549dc35dfc5a836a59c4fe524b`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- linuxKernel.packages.linux_zen.broadcom_sta
- linuxPackages_zen.broadcom_sta

  :x: 18 packages failed to build:

- linuxPackages_zen.chipsec (linuxKernel.packages.linux_zen.chipsec)
- linuxPackages_zen.chipsec.dist (linuxKernel.packages.linux_zen.chipsec.dist)
- linuxPackages_zen.cryptodev (linuxKernel.packages.linux_zen.cryptodev)
- linuxPackages_zen.digimend (linuxKernel.packages.linux_zen.digimend)
- linuxPackages_zen.evdi (linuxKernel.packages.linux_zen.evdi)
- linuxPackages_zen.hpuefi-mod (linuxKernel.packages.linux_zen.hpuefi-mod)
- linuxPackages_zen.jool (linuxKernel.packages.linux_zen.jool)
- linuxPackages_zen.liquidtux (linuxKernel.packages.linux_zen.liquidtux)
- linuxPackages_zen.mba6x_bl (linuxKernel.packages.linux_zen.mba6x_bl)
- linuxPackages_zen.mbp2018-bridge-drv (linuxKernel.packages.linux_zen.mbp2018-bridge-drv)
- linuxPackages_zen.nvidia_x11_beta_open (linuxKernel.packages.linux_zen.nvidia_x11_beta_open, linuxPackages_zen.nvidia_x11_latest_open, linuxPackages_zen.nvidia_x11_production_open, linuxPackages_zen.nvidia_x11_stable_open)
- linuxPackages_zen.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_zen.nvidia_x11_vulkan_beta_open)
- linuxPackages_zen.openafs (linuxKernel.packages.linux_zen.openafs, linuxPackages_zen.openafs_1_8)
- linuxPackages_zen.rtl8821cu (linuxKernel.packages.linux_zen.rtl8821cu)
- linuxPackages_zen.rtl8852bu (linuxKernel.packages.linux_zen.rtl8852bu)
- linuxPackages_zen.vmm_clock (linuxKernel.packages.linux_zen.vmm_clock)
- linuxPackages_zen.xpad-noone (linuxKernel.packages.linux_zen.xpad-noone)
- linuxPackages_zen.xpadneo (linuxKernel.packages.linux_zen.xpadneo)

  :white_check_mark: 107 packages built:

- linux_zen (linuxPackages_zen.kernel)
- linux_zen.dev (linuxPackages_zen.kernel.dev)
- linux_zen.modules (linuxPackages_zen.kernel.modules)
- linuxKernel.kernels.linux_zen.passthru.tests.testsForKernel
- linuxKernel.kernels.linux_zen.passthru.tests.versionDoesNotDependOnPatchesEtc
- linuxPackages_zen.acer-wmi-battery (linuxKernel.packages.linux_zen.acer-wmi-battery)
- linuxPackages_zen.acpi_call (linuxKernel.packages.linux_zen.acpi_call)
- linuxPackages_zen.ajantv2 (linuxKernel.packages.linux_zen.ajantv2)
- linuxPackages_zen.akvcam (linuxKernel.packages.linux_zen.akvcam)
- linuxPackages_zen.amdgpu-i2c (linuxKernel.packages.linux_zen.amdgpu-i2c)
- linuxPackages_zen.amneziawg (linuxKernel.packages.linux_zen.amneziawg)
- linuxPackages_zen.apfs (linuxKernel.packages.linux_zen.apfs)
- linuxPackages_zen.asus-ec-sensors (linuxKernel.packages.linux_zen.asus-ec-sensors)
- linuxPackages_zen.batman_adv (linuxKernel.packages.linux_zen.batman_adv)
- linuxPackages_zen.bbswitch (linuxKernel.packages.linux_zen.bbswitch)
- linuxPackages_zen.bcachefs (linuxKernel.packages.linux_zen.bcachefs)
- linuxPackages_zen.ch9344 (linuxKernel.packages.linux_zen.ch9344)
- linuxPackages_zen.corefreq (linuxKernel.packages.linux_zen.corefreq)
- linuxPackages_zen.cpupower (linuxKernel.packages.linux_zen.cpupower)
- linuxPackages_zen.ddcci-driver (linuxKernel.packages.linux_zen.ddcci-driver)
- linuxPackages_zen.decklink (linuxKernel.packages.linux_zen.decklink)
- linuxPackages_zen.dpdk-kmods (linuxKernel.packages.linux_zen.dpdk-kmods)
- linuxPackages_zen.ecapture (linuxKernel.packages.linux_zen.ecapture)
- linuxPackages_zen.ena (linuxKernel.packages.linux_zen.ena)
- linuxPackages_zen.facetimehd (linuxKernel.packages.linux_zen.facetimehd)
- linuxPackages_zen.fanout (linuxKernel.packages.linux_zen.fanout)
- linuxPackages_zen.framework-laptop-kmod (linuxKernel.packages.linux_zen.framework-laptop-kmod)
- linuxPackages_zen.fwts-efi-runtime (linuxKernel.packages.linux_zen.fwts-efi-runtime)
- linuxPackages_zen.gasket (linuxKernel.packages.linux_zen.gasket)
- linuxPackages_zen.gcadapter-oc-kmod (linuxKernel.packages.linux_zen.gcadapter-oc-kmod)
- linuxPackages_zen.hid-ite8291r3 (linuxKernel.packages.linux_zen.hid-ite8291r3)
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
- linuxPackages_zen.linux-gpib (linuxKernel.packages.linux_zen.linux-gpib)
- linuxPackages_zen.lkrg (linuxKernel.packages.linux_zen.lkrg)
- linuxPackages_zen.lttng-modules (linuxKernel.packages.linux_zen.lttng-modules)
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
- linuxPackages_zen.nvidia_x11_legacy535 (linuxKernel.packages.linux_zen.nvidia_x11_legacy535)
- linuxPackages_zen.nvidia_x11_legacy535.bin (linuxKernel.packages.linux_zen.nvidia_x11_legacy535.bin)
- linuxPackages_zen.nvidia_x11_legacy535.firmware (linuxKernel.packages.linux_zen.nvidia_x11_legacy535.firmware)
- linuxPackages_zen.nvidia_x11_legacy535.lib32 (linuxKernel.packages.linux_zen.nvidia_x11_legacy535.lib32)
- linuxPackages_zen.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_zen.nvidia_x11_vulkan_beta)
- linuxPackages_zen.nvidia_x11_vulkan_beta.bin (linuxKernel.packages.linux_zen.nvidia_x11_vulkan_beta.bin)
- linuxPackages_zen.nvidia_x11_vulkan_beta.firmware (linuxKernel.packages.linux_zen.nvidia_x11_vulkan_beta.firmware)
- linuxPackages_zen.nvidia_x11_vulkan_beta.lib32 (linuxKernel.packages.linux_zen.nvidia_x11_vulkan_beta.lib32)
- linuxPackages_zen.nxp-pn5xx (linuxKernel.packages.linux_zen.nxp-pn5xx)
- linuxPackages_zen.openrazer (linuxKernel.packages.linux_zen.openrazer)
- linuxPackages_zen.opensnitch-ebpf (linuxKernel.packages.linux_zen.opensnitch-ebpf)
- linuxPackages_zen.ply (linuxKernel.packages.linux_zen.ply)
- linuxPackages_zen.qc71_laptop (linuxKernel.packages.linux_zen.qc71_laptop)
- linuxPackages_zen.r8125 (linuxKernel.packages.linux_zen.r8125)
- linuxPackages_zen.rr-zen_workaround (linuxKernel.packages.linux_zen.rr-zen_workaround)
- linuxPackages_zen.rtl8189es (linuxKernel.packages.linux_zen.rtl8189es)
- linuxPackages_zen.rtl8189fs (linuxKernel.packages.linux_zen.rtl8189fs)
- linuxPackages_zen.rtl8821ce (linuxKernel.packages.linux_zen.rtl8821ce)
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
- linuxPackages_zen.tsme-test (linuxKernel.packages.linux_zen.tsme-test)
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
- linuxPackages_zen.virtualbox (linuxKernel.packages.linux_zen.virtualbox)
- linuxPackages_zen.virtualboxGuestAdditions (linuxKernel.packages.linux_zen.virtualboxGuestAdditions)
- linuxPackages_zen.vmware (linuxKernel.packages.linux_zen.vmware)
- linuxPackages_zen.x86_energy_perf_policy (linuxKernel.packages.linux_zen.x86_energy_perf_policy)
- linuxPackages_zen.xone (linuxKernel.packages.linux_zen.xone)
- linuxPackages_zen.yt6801 (linuxKernel.packages.linux_zen.yt6801)
- linuxPackages_zen.zenergy (linuxKernel.packages.linux_zen.zenergy)
- linuxPackages_zen.zenpower (linuxKernel.packages.linux_zen.zenpower)

---

Error logs: `x86_64-linux`

linuxPackages_zen.chipsec
<pre>    super().run_command(command)
    ~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File &quot;/nix/store/jjqasz9apcfs8x1jm71dv81ayaqvfrln-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/_distutils/dist.py&quot;, line 1021, in run_command
    cmd_obj.run()
    ~~~~~~~~~~~^^
  File &quot;setup.py&quot;, line 141, in run
    driver_build_function()
    ~~~~~~~~~~~~~~~~~~~~~^^
  File &quot;setup.py&quot;, line 84, in _build_linux_driver
    subprocess.check_output([&quot;make&quot;, &quot;-C&quot;, build_driver])
    ~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/lib/python3.13/subprocess.py&quot;, line 472, in check_output
    return run(*popenargs, stdout=PIPE, timeout=timeout, check=True,
           ~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
               **kwargs).stdout
               ^^^^^^^^^
  File &quot;/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/lib/python3.13/subprocess.py&quot;, line 577, in run
    raise CalledProcessError(retcode, process.args,
                             output=stdout, stderr=stderr)
subprocess.CalledProcessError: Command &#x27;[&#x27;make&#x27;, &#x27;-C&#x27;, &#x27;/build/tmp.LXbHcIA7Ze/drivers/linux&#x27;]&#x27; returned non-zero exit status 2.</pre>

linuxPackages_zen.cryptodev
<pre>make[2]: Entering directory &#x27;/build/source&#x27;
  CC [M]  ioctl.o
  CC [M]  main.o
  CC [M]  cryptlib.o
  CC [M]  authenc.o
  CC [M]  zc.o
  CC [M]  util.o
util.c: In function &#x27;sg_advance&#x27;:
util.c:48:25: error: implicit declaration of function &#x27;nth_page&#x27;; did you mean &#x27;pte_page&#x27;? [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
   48 |                         nth_page(sg_page(sg), sg-&gt;offset / PAGE_SIZE);
      |                         ^~~~~~~~
      |                         pte_page
util.c:48:25: error: initialization of &#x27;struct page *&#x27; from &#x27;int&#x27; makes pointer from integer without a cast [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wint-conversion-Wint-conversion8;;]
make[4]: *** [/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/source/scripts/Makefile.build:287: util.o] Error 1
make[3]: *** [/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/source/Makefile:2008: .] Error 2
make[2]: *** [/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/build/source&#x27;
make[1]: *** [/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/build&#x27;
make: *** [Makefile:30: build] Error 2</pre>

linuxPackages_zen.digimend
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash CC=/nix/store/kzq78n13l8w24jn8bx4djj79k5j717f1-gcc-14.3.0/bin/gcc LD=/nix/store/dc9vaz50jg7mibk9xvqw5dqv89cxzla3-binutils-2.44/bin/ld AR=/nix/store/vr15iyyykg9zai6fpgvhcgyw7gckl78w-gcc-wrapper-14.3.0/bin/ar NM=/nix/store/vr15iyyykg9zai6fpgvhcgyw7gckl78w-gcc-wrapper-14.3.0/bin/nm STRIP=/nix/store/dc9vaz50jg7mibk9xvqw5dqv89cxzla3-binutils-2.44/bin/strip OBJCOPY=/nix/store/vr15iyyykg9zai6fpgvhcgyw7gckl78w-gcc-wrapper-14.3.0/bin/objcopy OBJDUMP=/nix/store/vr15iyyykg9zai6fpgvhcgyw7gckl78w-gcc-wrapper-14.3.0/bin/objdump READELF=/nix/store/vr15iyyykg9zai6fpgvhcgyw7gckl78w-gcc-wrapper-14.3.0/bin/readelf HOSTCC=/nix/store/vr15iyyykg9zai6fpgvhcgyw7gckl78w-gcc-wrapper-14.3.0/bin/cc HOSTCXX=/nix/store/vr15iyyykg9zai6fpgvhcgyw7gckl78w-gcc-wrapper-14.3.0/bin/c++ HOSTAR=/nix/store/xwydcyvlsa3cvssk0y5llgdhlhjvmqdm-binutils-wrapper-2.44/bin/ar HOSTLD=/nix/store/xwydcyvlsa3cvssk0y5llgdhlhjvmqdm-binutils-wrapper-2.44/bin/ld ARCH=x86_64 CROSS_COMPILE= KBUILD_OUTPUT=/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/build KVERSION=6.18.0-zen1 KDIR=/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/build DESTDIR=/nix/store/j1ddimnlk35xg21c8y7g6mdxv3v9r140-digimend-13-unstable-2025-01-02 INSTALL_MOD_PATH=/nix/store/j1ddimnlk35xg21c8y7g6mdxv3v9r140-digimend-13-unstable-2025-01-02
make -C /nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/build M=/build/source modules
make[1]: Entering directory &#x27;/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/build&#x27;
make[2]: Entering directory &#x27;/build/source&#x27;
  CC [M]  hid-kye.o
  CC [M]  hid-uclogic-core.o
hid-uclogic-core.c: In function &#x27;uclogic_remove&#x27;:
hid-uclogic-core.c:494:9: error: implicit declaration of function &#x27;del_timer_sync&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
  494 |         del_timer_sync(&amp;drvdata-&gt;inrange_timer);
      |         ^~~~~~~~~~~~~~
make[4]: *** [/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/source/scripts/Makefile.build:287: hid-uclogic-core.o] Error 1
make[3]: *** [/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/source/Makefile:2008: .] Error 2
make[2]: *** [/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/build/source&#x27;
make[1]: *** [/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/build&#x27;
make: *** [Makefile:26: modules] Error 2</pre>

linuxPackages_zen.evdi
<pre>      |         ^~~~~~~~~~~~~~~~~~~~~~~~~~
In file included from /nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/source/arch/x86/include/asm/bug.h:108,
                 from /nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/source/arch/x86/include/asm/alternative.h:9,
                 from /nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/source/arch/x86/include/asm/nospec-branch.h:10,
                 from /nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/source/arch/x86/include/asm/irqflags.h:9:
/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/source/include/linux/objpool.h: In function &#x27;__objpool_try_add_slot&#x27;:
/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/source/include/linux/objpool.h:202:42: warning: comparison of integer expressions of different signedness: &#x27;uint32_t&#x27; {aka &#x27;unsigned int&#x27;} and &#x27;int&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wno-sign-compare-Wsign-compare8;;]
  202 |                 WARN_ON_ONCE(tail - head &gt; pool-&gt;nr_objs);
      |                                          ^
/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/source/include/asm-generic/bug.h:111:32: note: in definition of macro &#x27;WARN_ON_ONCE&#x27;
  111 |         int __ret_warn_on = !!(condition);                      \
      |                                ^~~~~~~~~
make[4]: *** [/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/source/Makefile:2008: .] Error 2
make[3]: *** [/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/source/Makefile:248: __sub-make] Error 2
make[3]: Leaving directory &#x27;/build/source/module&#x27;
make[2]: *** [/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/build&#x27;
make[1]: *** [Makefile:83: module] Error 2
make[1]: Leaving directory &#x27;/build/source/module&#x27;
make: *** [Makefile:13: module] Error 2</pre>

linuxPackages_zen.hpuefi-mod
<pre>      |                                              ~~~~~~~~~~~~~~~~~~~~~~~~^~~~
hpuefi.c: In function &#x27;UefiDriverExit&#x27;:
hpuefi.h:38:53: error: passing argument 2 of &#x27;clear_bit&#x27; from incompatible pointer type [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
   38 | #define MEM_MAP_UNRESERVE(p) clear_bit(PG_reserved, &amp;((p)-&gt;flags))
      |                                                     ^~~~~~~~~~~~~
      |                                                     |
      |                                                     memdesc_flags_t *
hpuefi.c:366:14: note: in expansion of macro &#x27;MEM_MAP_UNRESERVE&#x27;
  366 |              MEM_MAP_UNRESERVE(virt_to_page(PagePtr));
      |              ^~~~~~~~~~~~~~~~~
/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/source/include/asm-generic/bitops/instrumented-atomic.h:39:72: note: expected &#x27;volatile long unsigned int *&#x27; but argument is of type &#x27;memdesc_flags_t *&#x27;
   39 | static __always_inline void clear_bit(long nr, volatile unsigned long *addr)
      |                                                ~~~~~~~~~~~~~~~~~~~~~~~~^~~~
make[4]: *** [/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/source/scripts/Makefile.build:287: hpuefi.o] Error 1
make[3]: *** [/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/source/Makefile:2008: .] Error 2
make[2]: *** [/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/build/hpuefi-mod-3.05&#x27;
make[1]: *** [/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/build&#x27;
make: *** [Makefile:13: default] Error 2</pre>

linuxPackages_zen.jool
<pre>  CC [M]  rfc7915/4to6.o
  CC [M]  rfc7915/6to4.o
rfc7915/6to4.c: In function &#x27;compute_flowix64&#x27;:
rfc7915/6to4.c:206:14: error: &#x27;struct flowi4&#x27; has no member named &#x27;flowi4_tos&#x27;
  206 |         flow4-&gt;flowi4_tos = xlat_tos(&amp;state-&gt;jool.globals, hdr6);
      |              ^~
rfc7915/6to4.c: In function &#x27;ttp64_ipv4_external&#x27;:
rfc7915/6to4.c:648:26: error: &#x27;struct flowi4&#x27; has no member named &#x27;flowi4_tos&#x27;
  648 |         hdr4-&gt;tos = flow4-&gt;flowi4_tos;
      |                          ^~
make[5]: *** [/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/source/scripts/Makefile.build:287: rfc7915/6to4.o] Error 1
make[4]: *** [/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/source/Makefile:2008: .] Error 2
make[3]: *** [/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/source/Makefile:248: __sub-make] Error 2
make[3]: Leaving directory &#x27;/build/source/src/mod/common&#x27;
make[2]: *** [/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/build&#x27;
make[1]: *** [Makefile:5: all] Error 2
make[1]: Leaving directory &#x27;/build/source/src/mod/common&#x27;
make: *** [Makefile:8: common] Error 2
make: Leaving directory &#x27;/build/source/src/mod&#x27;</pre>

linuxPackages_zen.liquidtux
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash CC=/nix/store/kzq78n13l8w24jn8bx4djj79k5j717f1-gcc-14.3.0/bin/gcc LD=/nix/store/dc9vaz50jg7mibk9xvqw5dqv89cxzla3-binutils-2.44/bin/ld AR=/nix/store/vr15iyyykg9zai6fpgvhcgyw7gckl78w-gcc-wrapper-14.3.0/bin/ar NM=/nix/store/vr15iyyykg9zai6fpgvhcgyw7gckl78w-gcc-wrapper-14.3.0/bin/nm STRIP=/nix/store/dc9vaz50jg7mibk9xvqw5dqv89cxzla3-binutils-2.44/bin/strip OBJCOPY=/nix/store/vr15iyyykg9zai6fpgvhcgyw7gckl78w-gcc-wrapper-14.3.0/bin/objcopy OBJDUMP=/nix/store/vr15iyyykg9zai6fpgvhcgyw7gckl78w-gcc-wrapper-14.3.0/bin/objdump READELF=/nix/store/vr15iyyykg9zai6fpgvhcgyw7gckl78w-gcc-wrapper-14.3.0/bin/readelf HOSTCC=/nix/store/vr15iyyykg9zai6fpgvhcgyw7gckl78w-gcc-wrapper-14.3.0/bin/cc HOSTCXX=/nix/store/vr15iyyykg9zai6fpgvhcgyw7gckl78w-gcc-wrapper-14.3.0/bin/c++ HOSTAR=/nix/store/xwydcyvlsa3cvssk0y5llgdhlhjvmqdm-binutils-wrapper-2.44/bin/ar HOSTLD=/nix/store/xwydcyvlsa3cvssk0y5llgdhlhjvmqdm-binutils-wrapper-2.44/bin/ld ARCH=x86_64 CROSS_COMPILE= KBUILD_OUTPUT=/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/build KDIR=/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/build
make W=1 -C /nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/build M=/build/source/drivers/hwmon modules
make[1]: Entering directory &#x27;/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/build&#x27;
make[2]: Entering directory &#x27;/build/source/drivers/hwmon&#x27;
  CC [M]  nzxt-kraken2.o
/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash: line 1: python3: command not found
make[4]: *** [/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/source/scripts/Makefile.build:287: nzxt-kraken2.o] Error 127
make[4]: *** Deleting file &#x27;nzxt-kraken2.o&#x27;
make[3]: *** [/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/source/Makefile:2008: .] Error 2
make[2]: *** [/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/build/source/drivers/hwmon&#x27;
make[1]: *** [/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/build&#x27;
make: *** [Makefile:7: modules] Error 2</pre>

linuxPackages_zen.mba6x_bl
<pre>make[1]: Entering directory &#x27;/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/build&#x27;
make[2]: Entering directory &#x27;/build/source&#x27;
  CC [M]  mba6x_bl.o
mba6x_bl.c: In function &#x27;platform_probe&#x27;:
mba6x_bl.c:325:9: error: implicit declaration of function &#x27;acpi_video_set_dmi_backlight_type&#x27;; did you mean &#x27;acpi_video_get_backlight_type&#x27;? [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
  325 |         acpi_video_set_dmi_backlight_type(acpi_backlight_vendor);
      |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |         acpi_video_get_backlight_type
mba6x_bl.c: At top level:
mba6x_bl.c:361:27: error: initialization of &#x27;void (*)(struct platform_device *)&#x27; from incompatible pointer type &#x27;int (*)(struct platform_device *)&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
  361 |         .remove         = platform_remove,
      |                           ^~~~~~~~~~~~~~~
mba6x_bl.c:361:27: note: (near initialization for &#x27;drv.remove&#x27;)
make[4]: *** [/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/source/scripts/Makefile.build:287: mba6x_bl.o] Error 1
make[3]: *** [/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/source/Makefile:2008: .] Error 2
make[2]: *** [/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/build/source&#x27;
make[1]: *** [/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/build&#x27;
make: *** [Makefile:8: all] Error 2</pre>

linuxPackages_zen.mbp2018-bridge-drv
<pre>      |                                   ^~~~~~~~~~~
In file included from /nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/source/include/linux/device.h:30,
                 from /nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/source/include/linux/pci.h:37,
                 from vhci/../queue.h:5,
                 from vhci/queue.h:5:
/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/source/include/linux/device/class.h:226:54: note: expected &#x27;const char *&#x27; but argument is of type &#x27;struct module *&#x27;
  226 | struct class * __must_check class_create(const char *name);
      |                                          ~~~~~~~~~~~~^~~~
vhci/vhci.c:725:22: error: too many arguments to function &#x27;class_create&#x27;
  725 |     bce_vhci_class = class_create(THIS_MODULE, &quot;bce-vhci&quot;);
      |                      ^~~~~~~~~~~~
/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/source/include/linux/device/class.h:226:29: note: declared here
  226 | struct class * __must_check class_create(const char *name);
      |                             ^~~~~~~~~~~~
make[3]: *** [/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/source/scripts/Makefile.build:287: vhci/vhci.o] Error 1
make[2]: *** [/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/source/Makefile:2008: .] Error 2
make[1]: *** [/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory &#x27;/build/source&#x27;
make: *** [/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/source/Makefile:248: __sub-make] Error 2
make: Leaving directory &#x27;/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/build&#x27;</pre>

linuxPackages_zen.nvidia_x11_beta_open
<pre>      |             ^~~~~~~~~~~~~~~
In file included from /nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/source/include/linux/mm.h:33,
                 from ././common/inc/nv-pgprot.h:30,
                 from ././common/inc/nv-linux.h:33,
                 from nvidia-uvm/uvm_linux.h:40,
                 from nvidia-uvm/uvm_common.h:43,
                 from nvidia-uvm/uvm_va_range_device_p2p.c:24:
/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/source/include/linux/memremap.h:214:21: note: declared here
  214 | struct dev_pagemap *get_dev_pagemap(unsigned long pfn);
      |                     ^~~~~~~~~~~~~~~
make[5]: *** [/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/source/scripts/Makefile.build:287: nvidia-uvm/uvm_va_range_device_p2p.o] Error 1
make[5]: *** Waiting for unfinished jobs....
make[4]: *** [/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/source/Makefile:2008: .] Error 2
make[3]: *** [/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/source/Makefile:248: __sub-make] Error 2
make[3]: Leaving directory &#x27;/build/source/kernel-open&#x27;
make[2]: *** [Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/source&#x27;
make[1]: *** [Makefile:138: modules] Error 2
make[1]: Leaving directory &#x27;/build/source/kernel-open&#x27;
make: *** [Makefile:59: modules] Error 2</pre>

linuxPackages_zen.nvidia_x11_vulkan_beta_open
<pre>In file included from /nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/source/include/linux/mm.h:33,
                 from ././common/inc/nv-pgprot.h:30,
                 from ././common/inc/nv-linux.h:33,
                 from nvidia-uvm/uvm_linux.h:40,
                 from nvidia-uvm/uvm_common.h:43,
                 from nvidia-uvm/uvm_va_range_device_p2p.c:24:
/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/source/include/linux/memremap.h:214:21: note: declared here
  214 | struct dev_pagemap *get_dev_pagemap(unsigned long pfn);
      |                     ^~~~~~~~~~~~~~~
  CC [M]  nvidia-uvm/uvm_range_group.o
make[5]: *** [/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/source/scripts/Makefile.build:287: nvidia-uvm/uvm_va_range_device_p2p.o] Error 1
make[5]: *** Waiting for unfinished jobs....
make[4]: *** [/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/source/Makefile:2008: .] Error 2
make[3]: *** [/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/source/Makefile:248: __sub-make] Error 2
make[3]: Leaving directory &#x27;/build/source/kernel-open&#x27;
make[2]: *** [Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/source&#x27;
make[1]: *** [Makefile:138: modules] Error 2
make[1]: Leaving directory &#x27;/build/source/kernel-open&#x27;
make: *** [Makefile:59: modules] Error 2</pre>

linuxPackages_zen.openafs
<pre>      |            ^~~~~~~~~~~
osi_vfsops.c:57:12: error: returning &#x27;int&#x27; from a function with return type &#x27;struct dentry *&#x27; makes pointer from integer without a cast [-Wint-conversion]
   57 |     return mount_nodev(fs_type, flags, data, afs_fill_super);
      |            ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
make[8]: *** [/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/source/scripts/Makefile.build:287: osi_vfsops.o] Error 1
make[7]: *** [/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/source/Makefile:2008: .] Error 2
make[6]: *** [/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/source/Makefile:248: __sub-make] Error 2
make[6]: Leaving directory &#x27;/build/openafs-1.8.13.2/src/libafs/MODLOAD-6.18.0-zen1-MP&#x27;
make[5]: *** [/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/source/Makefile:248: __sub-make] Error 2
make[5]: Leaving directory &#x27;/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/build&#x27;
FAILURE: make exit code 2
make[4]: *** [Makefile.afs:285: libafs.ko] Error 1
make[4]: Leaving directory &#x27;/build/openafs-1.8.13.2/src/libafs/MODLOAD-6.18.0-zen1-MP&#x27;
make[3]: *** [Makefile:190: linux_compdirs] Error 2
make[3]: Leaving directory &#x27;/build/openafs-1.8.13.2/src/libafs&#x27;
make[2]: *** [Makefile:463: libafs] Error 2
make[2]: Leaving directory &#x27;/build/openafs-1.8.13.2&#x27;
make[1]: *** [Makefile:650: build] Error 2
make[1]: Leaving directory &#x27;/build/openafs-1.8.13.2&#x27;
make: *** [Makefile:38: only_libafs] Error 2</pre>

linuxPackages_zen.rtl8821cu
<pre>In file included from /nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/source/include/linux/bpf.h:10,
                 from /nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/source/include/linux/security.h:35,
                 from /nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/source/include/net/scm.h:9,
                 from /nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/source/include/linux/netlink.h:9,
                 from /nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/source/include/uapi/linux/neighbour.h:6,
                 from /nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/source/include/linux/netdevice.h:44,
                 from ././include/osdep_service_linux.h:31,
                 from ././include/osdep_service.h:57,
                 from ././include/drv_types.h:27,
                 from core/rtw_swcrypto.c:15:
/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/source/include/crypto/sha2.h:504:6: note: previous declaration of &#x27;hmac_sha256&#x27; with type &#x27;void(const struct hmac_sha256_key *, const u8 *, size_t,  u8 *)&#x27; {aka &#x27;void(const struct hmac_sha256_key *, const unsigned char *, long unsigned int,  unsigned char *)&#x27;}
  504 | void hmac_sha256(const struct hmac_sha256_key *key,
      |      ^~~~~~~~~~~
make[4]: *** [/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/source/scripts/Makefile.build:287: core/rtw_swcrypto.o] Error 1
make[3]: *** [/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/source/Makefile:2008: .] Error 2
make[2]: *** [/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/build/source&#x27;
make[1]: *** [/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/build&#x27;
make: *** [Makefile:2501: modules] Error 2</pre>

linuxPackages_zen.rtl8852bu
<pre>In file included from /nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/source/include/linux/bpf.h:10,
                 from /nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/source/include/linux/security.h:35,
                 from /nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/source/include/net/scm.h:9,
                 from /nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/source/include/linux/netlink.h:9,
                 from /nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/source/include/uapi/linux/neighbour.h:6,
                 from /nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/source/include/linux/netdevice.h:44,
                 from ././include/osdep_service_linux.h:31,
                 from ././include/osdep_service.h:47,
                 from ././include/drv_types.h:25,
                 from core/rtw_swcrypto.c:15:
/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/source/include/crypto/sha2.h:504:6: note: previous declaration of &#x27;hmac_sha256&#x27; with type &#x27;void(const struct hmac_sha256_key *, const u8 *, size_t,  u8 *)&#x27; {aka &#x27;void(const struct hmac_sha256_key *, const unsigned char *, long unsigned int,  unsigned char *)&#x27;}
  504 | void hmac_sha256(const struct hmac_sha256_key *key,
      |      ^~~~~~~~~~~
make[4]: *** [/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/source/scripts/Makefile.build:287: core/rtw_swcrypto.o] Error 1
make[3]: *** [/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/source/Makefile:2008: .] Error 2
make[2]: *** [/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/build/source&#x27;
make[1]: *** [/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/build&#x27;
make: *** [Makefile:859: modules] Error 2</pre>

linuxPackages_zen.vmm_clock
<pre>make[2]: Entering directory &#x27;/build/source&#x27;
  CC [M]  vmm_clock_main.o
  CC [M]  pvclock.o
pvclock.c: In function &#x27;pvclock_clocksource_read&#x27;:
pvclock.c:64:17: error: implicit declaration of function &#x27;rdtsc&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
   64 |         delta = rdtsc() - tsc_timestamp;
      |                 ^~~~~
make[4]: *** [/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/source/scripts/Makefile.build:287: pvclock.o] Error 1
make[4]: *** Waiting for unfinished jobs....
vmm_clock_main.c: In function &#x27;vmm_detect&#x27;:
vmm_clock_main.c:134:24: error: implicit declaration of function &#x27;hypervisor_cpuid_base&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
  134 |                 return hypervisor_cpuid_base(&quot;OpenBSDVMM58&quot;, 0);
      |                        ^~~~~~~~~~~~~~~~~~~~~
make[4]: *** [/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/source/scripts/Makefile.build:287: vmm_clock_main.o] Error 1
make[3]: *** [/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/source/Makefile:2008: .] Error 2
make[2]: *** [/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/build/source&#x27;
make[1]: *** [/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/build&#x27;
make: *** [Makefile:14: module] Error 2</pre>

linuxPackages_zen.xpad-noone
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash CC=/nix/store/kzq78n13l8w24jn8bx4djj79k5j717f1-gcc-14.3.0/bin/gcc LD=/nix/store/dc9vaz50jg7mibk9xvqw5dqv89cxzla3-binutils-2.44/bin/ld AR=/nix/store/vr15iyyykg9zai6fpgvhcgyw7gckl78w-gcc-wrapper-14.3.0/bin/ar NM=/nix/store/vr15iyyykg9zai6fpgvhcgyw7gckl78w-gcc-wrapper-14.3.0/bin/nm STRIP=/nix/store/dc9vaz50jg7mibk9xvqw5dqv89cxzla3-binutils-2.44/bin/strip OBJCOPY=/nix/store/vr15iyyykg9zai6fpgvhcgyw7gckl78w-gcc-wrapper-14.3.0/bin/objcopy OBJDUMP=/nix/store/vr15iyyykg9zai6fpgvhcgyw7gckl78w-gcc-wrapper-14.3.0/bin/objdump READELF=/nix/store/vr15iyyykg9zai6fpgvhcgyw7gckl78w-gcc-wrapper-14.3.0/bin/readelf HOSTCC=/nix/store/vr15iyyykg9zai6fpgvhcgyw7gckl78w-gcc-wrapper-14.3.0/bin/cc HOSTCXX=/nix/store/vr15iyyykg9zai6fpgvhcgyw7gckl78w-gcc-wrapper-14.3.0/bin/c++ HOSTAR=/nix/store/xwydcyvlsa3cvssk0y5llgdhlhjvmqdm-binutils-wrapper-2.44/bin/ar HOSTLD=/nix/store/xwydcyvlsa3cvssk0y5llgdhlhjvmqdm-binutils-wrapper-2.44/bin/ld ARCH=x86_64 CROSS_COMPILE= KBUILD_OUTPUT=/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/build
make -C /nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/build M=/build/source modules
make[1]: Entering directory &#x27;/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/build&#x27;
make[2]: Entering directory &#x27;/build/source&#x27;
  CC [M]  xpad.o
xpad.c: In function &#x27;xpad_led_probe&#x27;:
xpad.c:1144:24: error: implicit declaration of function &#x27;ida_simple_get&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
 1144 |         xpad-&gt;pad_nr = ida_simple_get(&amp;xpad_pad_seq, 0, 0, GFP_KERNEL);
      |                        ^~~~~~~~~~~~~~
xpad.c:1167:9: error: implicit declaration of function &#x27;ida_simple_remove&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
 1167 |         ida_simple_remove(&amp;xpad_pad_seq, xpad-&gt;pad_nr);
      |         ^~~~~~~~~~~~~~~~~
make[4]: *** [/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/source/scripts/Makefile.build:287: xpad.o] Error 1
make[3]: *** [/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/source/Makefile:2008: .] Error 2
make[2]: *** [/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/build/source&#x27;
make[1]: *** [/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/build&#x27;
make: *** [Makefile:4: all] Error 2</pre>

linuxPackages_zen.xpadneo
<pre>Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash CC=/nix/store/kzq78n13l8w24jn8bx4djj79k5j717f1-gcc-14.3.0/bin/gcc LD=/nix/store/dc9vaz50jg7mibk9xvqw5dqv89cxzla3-binutils-2.44/bin/ld AR=/nix/store/vr15iyyykg9zai6fpgvhcgyw7gckl78w-gcc-wrapper-14.3.0/bin/ar NM=/nix/store/vr15iyyykg9zai6fpgvhcgyw7gckl78w-gcc-wrapper-14.3.0/bin/nm STRIP=/nix/store/dc9vaz50jg7mibk9xvqw5dqv89cxzla3-binutils-2.44/bin/strip OBJCOPY=/nix/store/vr15iyyykg9zai6fpgvhcgyw7gckl78w-gcc-wrapper-14.3.0/bin/objcopy OBJDUMP=/nix/store/vr15iyyykg9zai6fpgvhcgyw7gckl78w-gcc-wrapper-14.3.0/bin/objdump READELF=/nix/store/vr15iyyykg9zai6fpgvhcgyw7gckl78w-gcc-wrapper-14.3.0/bin/readelf HOSTCC=/nix/store/vr15iyyykg9zai6fpgvhcgyw7gckl78w-gcc-wrapper-14.3.0/bin/cc HOSTCXX=/nix/store/vr15iyyykg9zai6fpgvhcgyw7gckl78w-gcc-wrapper-14.3.0/bin/c++ HOSTAR=/nix/store/xwydcyvlsa3cvssk0y5llgdhlhjvmqdm-binutils-wrapper-2.44/bin/ar HOSTLD=/nix/store/xwydcyvlsa3cvssk0y5llgdhlhjvmqdm-binutils-wrapper-2.44/bin/ld ARCH=x86_64 CROSS_COMPILE= KBUILD_OUTPUT=/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/build -C /nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/build M=\$\(sourceRoot\) VERSION=0.9.7 modules
make: Entering directory &#x27;/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/build&#x27;
make[1]: Entering directory &#x27;/build/source/hid-xpadneo/src&#x27;
  CC [M]  hid-xpadneo.o
hid-xpadneo.c: In function &#x27;xpadneo_probe&#x27;:
hid-xpadneo.c:1196:21: error: implicit declaration of function &#x27;ida_simple_get&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
 1196 |         xdata-&gt;id = ida_simple_get(&amp;xpadneo_device_id_allocator, 0, 0, GFP_KERNEL);
      |                     ^~~~~~~~~~~~~~
hid-xpadneo.c: In function &#x27;xpadneo_release_device_id&#x27;:
hid-xpadneo.c:1291:17: error: implicit declaration of function &#x27;ida_simple_remove&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
 1291 |                 ida_simple_remove(&amp;xpadneo_device_id_allocator, xdata-&gt;id);
      |                 ^~~~~~~~~~~~~~~~~
make[3]: *** [/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/source/scripts/Makefile.build:287: hid-xpadneo.o] Error 1
make[2]: *** [/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/source/Makefile:2008: .] Error 2
make[1]: *** [/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory &#x27;/build/source/hid-xpadneo/src&#x27;
make: *** [/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/source/Makefile:248: __sub-make] Error 2
make: Leaving directory &#x27;/nix/store/b41wlmqmb0y4282whi4mzaybpfk3ba88-linux-zen-6.18-dev/lib/modules/6.18.0-zen1/build&#x27;</pre>
