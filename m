From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] homepage-dashboard: 1.3.2 -> 1.4.6
Date: Tue, 05 Aug 2025 13:24:32 +0000
Message-ID: <430906.c3155206542@nixpkgs.nixlore.dev>
In-Reply-To: <430906@nixpkgs.nixlore.dev>
References: <430906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430906#issuecomment-3155206542
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Results of tests on my machine (not sure of ofborg is responding...):

`nix build .#nixosTests.homepage-dashboard -L`
<pre>
vm-test-run-homepage-dashboard> Machine state will be reset. To keep it, pass --keep-vm-state
vm-test-run-homepage-dashboard> start all VLans
vm-test-run-homepage-dashboard> start vlan
vm-test-run-homepage-dashboard> running vlan (pid 7; ctl /build/vde1.ctl)
vm-test-run-homepage-dashboard> (finished: start all VLans, in 0.00 seconds)
vm-test-run-homepage-dashboard> Test will time out and terminate in 3600 seconds
vm-test-run-homepage-dashboard> run the VM test script
vm-test-run-homepage-dashboard> additionally exposed symbols:
vm-test-run-homepage-dashboard>     machine,
vm-test-run-homepage-dashboard>     vlan1,
vm-test-run-homepage-dashboard>     start_all, test_script, machines, vlans, driver, log, os, create_machine, subtest, run_tests, join_all, retry, serial_stdout_off, serial_stdout_on, polling_condition, Machine, t, debug
vm-test-run-homepage-dashboard> machine: waiting for unit homepage-dashboard.service
vm-test-run-homepage-dashboard> machine: waiting for the VM to finish booting
vm-test-run-homepage-dashboard> machine: starting vm
vm-test-run-homepage-dashboard> mke2fs 1.47.2 (1-Jan-2025)
vm-test-run-homepage-dashboard> qemu-system-x86_64: Could not access KVM kernel module: Permission denied
vm-test-run-homepage-dashboard> qemu-system-x86_64: failed to initialize kvm: Permission denied
vm-test-run-homepage-dashboard> qemu-system-x86_64: falling back to tcg
vm-test-run-homepage-dashboard> machine # Disk image do not exist, creating the virtualisation disk image...
vm-test-run-homepage-dashboard> machine: QEMU running (pid 9)
vm-test-run-homepage-dashboard> machine # Formatting '/build/vm-state-machine/tmp.UMpylh9BmN', fmt=raw size=1073741824
vm-test-run-homepage-dashboard> machine # Discarding device blocks: done
vm-test-run-homepage-dashboard> machine # Creating filesystem with 262144 4k blocks and 65536 inodes
vm-test-run-homepage-dashboard> machine # Filesystem UUID: 69a6459b-e583-4680-bd30-5f861cd6c74c
vm-test-run-homepage-dashboard> machine # Superblock backups stored on blocks:
vm-test-run-homepage-dashboard> machine #       32768, 98304, 163840, 229376
vm-test-run-homepage-dashboard> machine #
vm-test-run-homepage-dashboard> machine # Allocating group tables: done
vm-test-run-homepage-dashboard> machine # Writing inode tables: done
vm-test-run-homepage-dashboard> machine # Creating journal (8192 blocks): done
vm-test-run-homepage-dashboard> machine # Writing superblocks and filesystem accounting information: 0/done
vm-test-run-homepage-dashboard> machine #
vm-test-run-homepage-dashboard> machine # Virtualisation disk image created.
vm-test-run-homepage-dashboard> machine # cSeaBIOS (version rel-1.16.3-0-ga6ed6b701f0a-prebuilt.qemu.org)
vm-test-run-homepage-dashboard> machine #
vm-test-run-homepage-dashboard> machine #
vm-test-run-homepage-dashboard> machine # iPXE (http://ipxe.org) 00:03.0 CA00 PCI2.10 PnP PMM+3EFD0A50+3EF30A50 CA00
vm-test-run-homepage-dashboard> machine # Press Ctrl-B to configure iPXE (PCI 00:03.0)...
vm-test-run-homepage-dashboard> machine #
vm-test-run-homepage-dashboard> machine #
vm-test-run-homepage-dashboard> machine #
vm-test-run-homepage-dashboard> machine #
vm-test-run-homepage-dashboard> machine # iPXE (http://ipxe.org) 00:09.0 CB00 PCI2.10 PnP PMM 3EFD0A50 3EF30A50 CB00
vm-test-run-homepage-dashboard> machine # Press Ctrl-B to configure iPXE (PCI 00:09.0)...
vm-test-run-homepage-dashboard> machine #
vm-test-run-homepage-dashboard> machine #
vm-test-run-homepage-dashboard> machine # Booting from ROM...
vm-test-run-homepage-dashboard> machine # Probing EDD (edd=off to disable)... oc[    0.000000] Linux version 6.12.41 (nixbld@localhost) (gcc (GCC) 14.3.0, GNU ld (GNU Binutils) 2.44) #1-NixOS SMP PREEMPT_DYNAMIC Fri Aug  1 08:48:47 UTC 2025
vm-test-run-homepage-dashboard> machine # [    0.000000] Command line: console=ttyS0 console=tty0 panic=1 boot.panic_on_fail clocksource=acpi_pm loglevel=7 net.ifnames=0 lsm=landlock,yama,bpf init=/nix/store/x0j9db7ih3xfhscd20wv0sr0cgkah1ix-nixos-system-machine-test/init regInfo=/nix/store/w30bfl4s10q57d2d663ggq5p064bg199-closure-info/registration console=ttyS0,115200n8 console=tty0
vm-test-run-homepage-dashboard> machine # [    0.000000] BIOS-provided physical RAM map:
vm-test-run-homepage-dashboard> machine # [    0.000000] BIOS-e820: [mem 0x0000000000000000-0x000000000009fbff] usable
vm-test-run-homepage-dashboard> machine # [    0.000000] BIOS-e820: [mem 0x000000000009fc00-0x000000000009ffff] reserved
vm-test-run-homepage-dashboard> machine # [    0.000000] BIOS-e820: [mem 0x00000000000f0000-0x00000000000fffff] reserved
vm-test-run-homepage-dashboard> machine # [    0.000000] BIOS-e820: [mem 0x0000000000100000-0x000000003ffdafff] usable
vm-test-run-homepage-dashboard> machine # [    0.000000] BIOS-e820: [mem 0x000000003ffdb000-0x000000003fffffff] reserved
vm-test-run-homepage-dashboard> machine # [    0.000000] BIOS-e820: [mem 0x00000000fffc0000-0x00000000ffffffff] reserved
vm-test-run-homepage-dashboard> machine # [    0.000000] BIOS-e820: [mem 0x000000fd00000000-0x000000ffffffffff] reserved
vm-test-run-homepage-dashboard> machine # [    0.000000] NX (Execute Disable) protection: active
vm-test-run-homepage-dashboard> machine # [    0.000000] APIC: Static calls initialized
vm-test-run-homepage-dashboard> machine # [    0.000000] SMBIOS 2.8 present.
vm-test-run-homepage-dashboard> machine # [    0.000000] DMI: QEMU Standard PC (i440FX + PIIX, 1996), BIOS rel-1.16.3-0-ga6ed6b701f0a-prebuilt.qemu.org 04/01/2014
vm-test-run-homepage-dashboard> machine # [    0.000000] DMI: Memory slots populated: 1/1
vm-test-run-homepage-dashboard> machine # [    0.000000] tsc: Fast TSC calibration using PIT
vm-test-run-homepage-dashboard> machine # [    0.000000] tsc: Detected 4500.050 MHz processor
vm-test-run-homepage-dashboard> machine # [    0.008505] last_pfn = 0x3ffdb max_arch_pfn = 0x10000000000
vm-test-run-homepage-dashboard> machine # [    0.008996] MTRR map: 4 entries (3 fixed + 1 variable; max 19), built from 8 variable MTRRs
vm-test-run-homepage-dashboard> machine # [    0.009112] x86/PAT: Configuration [0-7]: WB  WC  UC- UC  WB  WP  UC- WT
vm-test-run-homepage-dashboard> machine # [    0.023021] found SMP MP-table at [mem 0x000f5430-0x000f543f]
vm-test-run-homepage-dashboard> machine # [    0.024299] Using GB pages for direct mapping
vm-test-run-homepage-dashboard> machine # [    0.027222] RAMDISK: [mem 0x3f459000-0x3ffcffff]
vm-test-run-homepage-dashboard> machine # [    0.027549] ACPI: Early table checksum verification disabled
vm-test-run-homepage-dashboard> machine # [    0.027841] ACPI: RSDP 0x00000000000F5250 000014 (v00 BOCHS )
vm-test-run-homepage-dashboard> machine # [    0.028054] ACPI: RSDT 0x000000003FFE23D9 000034 (v01 BOCHS  BXPC     00000001 BXPC 00000001)
vm-test-run-homepage-dashboard> machine # [    0.028530] ACPI: FACP 0x000000003FFE228D 000074 (v01 BOCHS  BXPC     00000001 BXPC 00000001)
vm-test-run-homepage-dashboard> machine # [    0.028972] ACPI: DSDT 0x000000003FFE0040 00224D (v01 BOCHS  BXPC     00000001 BXPC 00000001)
vm-test-run-homepage-dashboard> machine # [    0.029026] ACPI: FACS 0x000000003FFE0000 000040
vm-test-run-homepage-dashboard> machine # [    0.029067] ACPI: APIC 0x000000003FFE2301 000078 (v03 BOCHS  BXPC     00000001 BXPC 00000001)
vm-test-run-homepage-dashboard> machine # [    0.029082] ACPI: HPET 0x000000003FFE2379 000038 (v01 BOCHS  BXPC     00000001 BXPC 00000001)
vm-test-run-homepage-dashboard> machine # [    0.029096] ACPI: WAET 0x000000003FFE23B1 000028 (v01 BOCHS  BXPC     00000001 BXPC 00000001)
vm-test-run-homepage-dashboard> machine # [    0.029163] ACPI: Reserving FACP table memory at [mem 0x3ffe228d-0x3ffe2300]
vm-test-run-homepage-dashboard> machine # [    0.029179] ACPI: Reserving DSDT table memory at [mem 0x3ffe0040-0x3ffe228c]
vm-test-run-homepage-dashboard> machine # [    0.029184] ACPI: Reserving FACS table memory at [mem 0x3ffe0000-0x3ffe003f]
vm-test-run-homepage-dashboard> machine # [    0.029188] ACPI: Reserving APIC table memory at [mem 0x3ffe2301-0x3ffe2378]
vm-test-run-homepage-dashboard> machine # [    0.029192] ACPI: Reserving HPET table memory at [mem 0x3ffe2379-0x3ffe23b0]
vm-test-run-homepage-dashboard> machine # [    0.029196] ACPI: Reserving WAET table memory at [mem 0x3ffe23b1-0x3ffe23d8]
vm-test-run-homepage-dashboard> machine # [    0.032198] No NUMA configuration found
vm-test-run-homepage-dashboard> machine # [    0.032212] Faking a node at [mem 0x0000000000000000-0x000000003ffdafff]
vm-test-run-homepage-dashboard> machine # [    0.032677] NODE_DATA(0) allocated [mem 0x3ffd58c0-0x3ffdadff]
vm-test-run-homepage-dashboard> machine # [    0.034506] Zone ranges:
vm-test-run-homepage-dashboard> machine # [    0.034522]   DMA      [mem 0x0000000000001000-0x0000000000ffffff]
vm-test-run-homepage-dashboard> machine # [    0.034570]   DMA32    [mem 0x0000000001000000-0x000000003ffdafff]
vm-test-run-homepage-dashboard> machine # [    0.034577]   Normal   empty
vm-test-run-homepage-dashboard> machine # [    0.034587]   Device   empty
vm-test-run-homepage-dashboard> machine # [    0.034594] Movable zone start for each node
vm-test-run-homepage-dashboard> machine # [    0.034615] Early memory node ranges
vm-test-run-homepage-dashboard> machine # [    0.034633]   node   0: [mem 0x0000000000001000-0x000000000009efff]
vm-test-run-homepage-dashboard> machine # [    0.034738]   node   0: [mem 0x0000000000100000-0x000000003ffdafff]
vm-test-run-homepage-dashboard> machine # [    0.034836] Initmem setup node 0 [mem 0x0000000000001000-0x000000003ffdafff]
vm-test-run-homepage-dashboard> machine # [    0.035680] On node 0, zone DMA: 1 pages in unavailable ranges
vm-test-run-homepage-dashboard> machine # [    0.035842] On node 0, zone DMA: 97 pages in unavailable ranges
vm-test-run-homepage-dashboard> machine # [    0.047592] On node 0, zone DMA32: 37 pages in unavailable ranges
vm-test-run-homepage-dashboard> machine # [    0.048052] ACPI: PM-Timer IO Port: 0x608
vm-test-run-homepage-dashboard> machine # [    0.048392] ACPI: LAPIC_NMI (acpi_id[0xff] dfl dfl lint[0x1])
vm-test-run-homepage-dashboard> machine # [    0.048678] IOAPIC[0]: apic_id 0, version 32, address 0xfec00000, GSI 0-23
vm-test-run-homepage-dashboard> machine # [    0.048764] ACPI: INT_SRC_OVR (bus 0 bus_irq 0 global_irq 2 dfl dfl)
vm-test-run-homepage-dashboard> machine # [    0.048963] ACPI: INT_SRC_OVR (bus 0 bus_irq 5 global_irq 5 high level)
vm-test-run-homepage-dashboard> machine # [    0.048996] ACPI: INT_SRC_OVR (bus 0 bus_irq 9 global_irq 9 high level)
vm-test-run-homepage-dashboard> machine # [    0.049065] ACPI: INT_SRC_OVR (bus 0 bus_irq 10 global_irq 10 high level)
vm-test-run-homepage-dashboard> machine # [    0.049070] ACPI: INT_SRC_OVR (bus 0 bus_irq 11 global_irq 11 high level)
vm-test-run-homepage-dashboard> machine # [    0.049193] ACPI: Using ACPI (MADT) for SMP configuration information
vm-test-run-homepage-dashboard> machine # [    0.049231] ACPI: HPET id: 0x8086a201 base: 0xfed00000
vm-test-run-homepage-dashboard> machine # [    0.049527] CPU topo: Max. logical packages:   1
vm-test-run-homepage-dashboard> machine # [    0.049539] CPU topo: Max. logical dies:       1
vm-test-run-homepage-dashboard> machine # [    0.049546] CPU topo: Max. dies per package:   1
vm-test-run-homepage-dashboard> machine # [    0.049590] CPU topo: Max. threads per core:   1
vm-test-run-homepage-dashboard> machine # [    0.049717] CPU topo: Num. cores per package:     1
vm-test-run-homepage-dashboard> machine # [    0.049728] CPU topo: Num. threads per package:   1
vm-test-run-homepage-dashboard> machine # [    0.049734] CPU topo: Allowing 1 present CPUs plus 0 hotplug CPUs
vm-test-run-homepage-dashboard> machine # [    0.050346] PM: hibernation: Registered nosave memory: [mem 0x00000000-0x00000fff]
vm-test-run-homepage-dashboard> machine # [    0.050365] PM: hibernation: Registered nosave memory: [mem 0x0009f000-0x000fffff]
vm-test-run-homepage-dashboard> machine # [    0.050452] [mem 0x40000000-0xfffbffff] available for PCI devices
vm-test-run-homepage-dashboard> machine # [    0.050494] Booting paravirtualized kernel on bare hardware
vm-test-run-homepage-dashboard> machine # [    0.050843] clocksource: refined-jiffies: mask: 0xffffffff max_cycles: 0xffffffff, max_idle_ns: 1910969940391419 ns
vm-test-run-homepage-dashboard> machine # [    0.059847] setup_percpu: NR_CPUS:384 nr_cpumask_bits:1 nr_cpu_ids:1 nr_node_ids:1
vm-test-run-homepage-dashboard> machine # [    0.061205] percpu: Embedded 116 pages/cpu s294912 r65536 d114688 u2097152
vm-test-run-homepage-dashboard> machine # [    0.062205] Kernel command line: console=ttyS0 console=tty0 panic=1 boot.panic_on_fail clocksource=acpi_pm loglevel=7 net.ifnames=0 lsm=landlock,yama,bpf init=/nix/store/x0j9db7ih3xfhscd20wv0sr0cgkah1ix-nixos-system-machine-test/init regInfo=/nix/store/w30bfl4s10q57d2d663ggq5p064bg199-closure-info/registration console=ttyS0,115200n8 console=tty0
vm-test-run-homepage-dashboard> machine # [    0.063361] Unknown kernel command line parameters "regInfo=/nix/store/w30bfl4s10q57d2d663ggq5p064bg199-closure-info/registration", will be passed to user space.
vm-test-run-homepage-dashboard> machine # [    0.063813] random: crng init done
vm-test-run-homepage-dashboard> machine # [    0.064084] Dentry cache hash table entries: 131072 (order: 8, 1048576 bytes, linear)
vm-test-run-homepage-dashboard> machine # [    0.064231] Inode-cache hash table entries: 65536 (order: 7, 524288 bytes, linear)
vm-test-run-homepage-dashboard> machine # [    0.066121] Fallback order for Node 0: 0
vm-test-run-homepage-dashboard> machine # [    0.066346] Built 1 zonelists, mobility grouping on.  Total pages: 262009
vm-test-run-homepage-dashboard> machine # [    0.066358] Policy zone: DMA32
vm-test-run-homepage-dashboard> machine # [    0.067096] mem auto-init: stack:all(zero), heap alloc:on, heap free:off
vm-test-run-homepage-dashboard> machine # [    0.083430] SLUB: HWalign=64, Order=0-3, MinObjects=0, CPUs=1, Nodes=1
vm-test-run-homepage-dashboard> machine # [    0.085058] allocated 2097152 bytes of page_ext
vm-test-run-homepage-dashboard> machine # [    0.086795] ftrace: allocating 46160 entries in 181 pages
vm-test-run-homepage-dashboard> machine # [    0.109673] ftrace: allocated 181 pages with 5 groups
vm-test-run-homepage-dashboard> machine # [    0.116822] Dynamic Preempt: voluntary
vm-test-run-homepage-dashboard> machine # [    0.120258] rcu: Preemptible hierarchical RCU implementation.
vm-test-run-homepage-dashboard> machine # [    0.120275] rcu:   RCU event tracing is enabled.
vm-test-run-homepage-dashboard> machine # [    0.120292] rcu:   RCU restricting CPUs from NR_CPUS=384 to nr_cpu_ids=1.
vm-test-run-homepage-dashboard> machine # [    0.120391]        Trampoline variant of Tasks RCU enabled.
vm-test-run-homepage-dashboard> machine # [    0.120396]        Rude variant of Tasks RCU enabled.
vm-test-run-homepage-dashboard> machine # [    0.120402]        Tracing variant of Tasks RCU enabled.
vm-test-run-homepage-dashboard> machine # [    0.120471] rcu: RCU calculated value of scheduler-enlistment delay is 100 jiffies.
vm-test-run-homepage-dashboard> machine # [    0.120495] rcu: Adjusting geometry for rcu_fanout_leaf=16, nr_cpu_ids=1
vm-test-run-homepage-dashboard> machine # [    0.121549] RCU Tasks: Setting shift to 0 and lim to 1 rcu_task_cb_adjust=1 rcu_task_cpu_ids=1.
vm-test-run-homepage-dashboard> machine # [    0.121568] RCU Tasks Rude: Setting shift to 0 and lim to 1 rcu_task_cb_adjust=1 rcu_task_cpu_ids=1.
vm-test-run-homepage-dashboard> machine # [    0.121577] RCU Tasks Trace: Setting shift to 0 and lim to 1 rcu_task_cb_adjust=1 rcu_task_cpu_ids=1.
vm-test-run-homepage-dashboard> machine # [    0.147687] NR_IRQS: 24832, nr_irqs: 256, preallocated irqs: 16
vm-test-run-homepage-dashboard> machine # [    0.155086] rcu: srcu_init: Setting srcu_struct sizes based on contention.
vm-test-run-homepage-dashboard> machine # [    0.158415] kfence: initialized - using 2097152 bytes for 255 objects at 0x(____ptrval____)-0x(____ptrval____)
vm-test-run-homepage-dashboard> machine # [    0.161903] Console: colour VGA+ 80x25
vm-test-run-homepage-dashboard> machine # [    0.162223] printk: legacy console [tty0] enabled
vm-test-run-homepage-dashboard> machine # [    0.167695] printk: legacy console [ttyS0] enabled
vm-test-run-homepage-dashboard> machine # [    0.178417] ACPI: Core revision 20240827
vm-test-run-homepage-dashboard> machine # [    0.182906] clocksource: hpet: mask: 0xffffffff max_cycles: 0xffffffff, max_idle_ns: 19112604467 ns
vm-test-run-homepage-dashboard> machine # [    0.186497] APIC: Switch to symmetric I/O mode setup
vm-test-run-homepage-dashboard> machine # [    0.187290] x2apic: IRQ remapping doesn't support X2APIC mode
vm-test-run-homepage-dashboard> machine # [    0.190493] ..TIMER: vector=0x30 apic1=0 pin1=2 apic2=-1 pin2=-1
vm-test-run-homepage-dashboard> machine # [    0.196043] clocksource: tsc-early: mask: 0xffffffffffffffff max_cycles: 0x40dd96fb2db, max_idle_ns: 440795247604 ns
vm-test-run-homepage-dashboard> machine # [    0.196523] Calibrating delay loop (skipped), value calculated using timer frequency.. 9000.10 BogoMIPS (lpj=4500050)
vm-test-run-homepage-dashboard> machine # [    0.198871] x86/cpu: User Mode Instruction Prevention (UMIP) activated
vm-test-run-homepage-dashboard> machine # [    0.207968] Last level iTLB entries: 4KB 0, 2MB 0, 4MB 0
vm-test-run-homepage-dashboard> machine # [    0.208207] Last level dTLB entries: 4KB 0, 2MB 0, 4MB 0, 1GB 0
vm-test-run-homepage-dashboard> machine # [    0.209547] Spectre V1 : Mitigation: usercopy/swapgs barriers and __user pointer sanitization
vm-test-run-homepage-dashboard> machine # [    0.210060] Spectre V2 : Mitigation: Retpolines
vm-test-run-homepage-dashboard> machine # [    0.210173] Spectre V2 : Spectre v2 / SpectreRSB: Filling RSB on context switch and VMEXIT
vm-test-run-homepage-dashboard> machine # [    0.210412] Speculative Store Bypass: Vulnerable
vm-test-run-homepage-dashboard> machine # [    0.213751] x86/fpu: Supporting XSAVE feature 0x001: 'x87 floating point registers'
vm-test-run-homepage-dashboard> machine # [    0.216648] x86/fpu: Supporting XSAVE feature 0x002: 'SSE registers'
vm-test-run-homepage-dashboard> machine # [    0.216860] x86/fpu: Supporting XSAVE feature 0x004: 'AVX registers'
vm-test-run-homepage-dashboard> machine # [    0.217037] x86/fpu: Supporting XSAVE feature 0x008: 'MPX bounds registers'
vm-test-run-homepage-dashboard> machine # [    0.217523] x86/fpu: Supporting XSAVE feature 0x010: 'MPX CSR'
vm-test-run-homepage-dashboard> machine # [    0.217778] x86/fpu: Supporting XSAVE feature 0x200: 'Protection Keys User registers'
vm-test-run-homepage-dashboard> machine # [    0.218137] x86/fpu: xstate_offset[2]:  576, xstate_sizes[2]:  256
vm-test-run-homepage-dashboard> machine # [    0.218525] x86/fpu: xstate_offset[3]:  960, xstate_sizes[3]:   64
vm-test-run-homepage-dashboard> machine # [    0.218701] x86/fpu: xstate_offset[4]: 1024, xstate_sizes[4]:   64
vm-test-run-homepage-dashboard> machine # [    0.218874] x86/fpu: xstate_offset[9]: 2688, xstate_sizes[9]:    8
vm-test-run-homepage-dashboard> machine # [    0.219059] x86/fpu: Enabled xstate features 0x21f, context size is 2696 bytes, using 'standard' format.
vm-test-run-homepage-dashboard> machine # [    0.421917] Freeing SMP alternatives memory: 40K
vm-test-run-homepage-dashboard> machine # [    0.422774] pid_max: default: 32768 minimum: 301
vm-test-run-homepage-dashboard> machine # [    0.428603] LSM: initializing lsm=capability,landlock,yama,bpf
vm-test-run-homepage-dashboard> machine # [    0.430720] landlock: Up and running.
vm-test-run-homepage-dashboard> machine # [    0.430814] Yama: becoming mindful.
vm-test-run-homepage-dashboard> machine # [    0.431935] LSM support for eBPF active
vm-test-run-homepage-dashboard> machine # [    0.434633] Mount-cache hash table entries: 2048 (order: 2, 16384 bytes, linear)
vm-test-run-homepage-dashboard> machine # [    0.435162] Mountpoint-cache hash table entries: 2048 (order: 2, 16384 bytes, linear)
vm-test-run-homepage-dashboard> machine # [    0.560366] smpboot: CPU0: AMD QEMU TCG CPU version 2.5+ (family: 0x6, model: 0x6, stepping: 0x3)
vm-test-run-homepage-dashboard> machine # [    0.569613] Performance Events: PMU not available due to virtualization, using software events only.
vm-test-run-homepage-dashboard> machine # [    0.570607] signal: max sigframe size: 3632
vm-test-run-homepage-dashboard> machine # [    0.571739] rcu: Hierarchical SRCU implementation.
vm-test-run-homepage-dashboard> machine # [    0.571854] rcu:   Max phase no-delay instances is 400.
vm-test-run-homepage-dashboard> machine # [    0.578636] NMI watchdog: Perf NMI watchdog permanently disabled
vm-test-run-homepage-dashboard> machine # [    0.579798] smp: Bringing up secondary CPUs ...
vm-test-run-homepage-dashboard> machine # [    0.580989] smp: Brought up 1 node, 1 CPU
vm-test-run-homepage-dashboard> machine # [    0.581165] smpboot: Total of 1 processors activated (9000.10 BogoMIPS)
vm-test-run-homepage-dashboard> machine # [    0.586091] Memory: 958700K/1048036K available (18432K kernel code, 2636K rwdata, 13020K rodata, 3432K init, 4612K bss, 82344K reserved, 0K cma-reserved)
vm-test-run-homepage-dashboard> machine # [    0.591769] devtmpfs: initialized
vm-test-run-homepage-dashboard> machine # [    0.594755] x86/mm: Memory block size: 128MB
vm-test-run-homepage-dashboard> machine # [    0.601048] clocksource: jiffies: mask: 0xffffffff max_cycles: 0xffffffff, max_idle_ns: 1911260446275000 ns
vm-test-run-homepage-dashboard> machine # [    0.601548] futex hash table entries: 256 (order: 2, 16384 bytes, linear)
vm-test-run-homepage-dashboard> machine # [    0.604215] pinctrl core: initialized pinctrl subsystem
vm-test-run-homepage-dashboard> machine # [    0.609891] PM: RTC time: 13:22:32, date: 2025-08-05
vm-test-run-homepage-dashboard> machine # [    0.622042] NET: Registered PF_NETLINK/PF_ROUTE protocol family
vm-test-run-homepage-dashboard> machine # [    0.625215] DMA: preallocated 128 KiB GFP_KERNEL pool for atomic allocations
vm-test-run-homepage-dashboard> machine # [    0.625990] DMA: preallocated 128 KiB GFP_KERNEL|GFP_DMA pool for atomic allocations
vm-test-run-homepage-dashboard> machine # [    0.626417] DMA: preallocated 128 KiB GFP_KERNEL|GFP_DMA32 pool for atomic allocations
vm-test-run-homepage-dashboard> machine # [    0.626713] audit: initializing netlink subsys (disabled)
vm-test-run-homepage-dashboard> machine # [    0.628392] audit: type=2000 audit(1754400152.443:1): state=initialized audit_enabled=0 res=1
vm-test-run-homepage-dashboard> machine # [    0.632243] thermal_sys: Registered thermal governor 'bang_bang'
vm-test-run-homepage-dashboard> machine # [    0.632269] thermal_sys: Registered thermal governor 'step_wise'
vm-test-run-homepage-dashboard> machine # [    0.632379] thermal_sys: Registered thermal governor 'user_space'
vm-test-run-homepage-dashboard> machine # [    0.632818] cpuidle: using governor menu
vm-test-run-homepage-dashboard> machine # [    0.634239] acpiphp: ACPI Hot Plug PCI Controller Driver version: 0.5
vm-test-run-homepage-dashboard> machine # [    0.636304] PCI: Using configuration type 1 for base access
vm-test-run-homepage-dashboard> machine # [    0.638828] kprobes: kprobe jump-optimization is enabled. All kprobes are optimized if possible.
vm-test-run-homepage-dashboard> machine # [    0.688265] HugeTLB: registered 1.00 GiB page size, pre-allocated 0 pages
vm-test-run-homepage-dashboard> machine # [    0.688404] HugeTLB: 16380 KiB vmemmap can be freed for a 1.00 GiB page
vm-test-run-homepage-dashboard> machine # [    0.688524] HugeTLB: registered 2.00 MiB page size, pre-allocated 0 pages
vm-test-run-homepage-dashboard> machine # [    0.688636] HugeTLB: 28 KiB vmemmap can be freed for a 2.00 MiB page
vm-test-run-homepage-dashboard> machine # [    0.706172] ACPI: Added _OSI(Module Device)
vm-test-run-homepage-dashboard> machine # [    0.706277] ACPI: Added _OSI(Processor Device)
vm-test-run-homepage-dashboard> machine # [    0.708907] ACPI: Added _OSI(Processor Aggregator Device)
vm-test-run-homepage-dashboard> machine # [    0.737483] ACPI: 1 ACPI AML tables successfully acquired and loaded
vm-test-run-homepage-dashboard> machine # [    0.762677] ACPI: Interpreter enabled
vm-test-run-homepage-dashboard> machine # [    0.763793] ACPI: PM: (supports S0 S3 S4 S5)
vm-test-run-homepage-dashboard> machine # [    0.763904] ACPI: Using IOAPIC for interrupt routing
vm-test-run-homepage-dashboard> machine # [    0.764378] PCI: Using host bridge windows from ACPI; if necessary, use "pci=nocrs" and report a bug
vm-test-run-homepage-dashboard> machine # [    0.764596] PCI: Using E820 reservations for host bridge windows
vm-test-run-homepage-dashboard> machine # [    0.765865] ACPI: Enabled 2 GPEs in block 00 to 0F
vm-test-run-homepage-dashboard> machine # [    0.791979] ACPI: PCI Root Bridge [PCI0] (domain 0000 [bus 00-ff])
vm-test-run-homepage-dashboard> machine # [    0.792627] acpi PNP0A03:00: _OSC: OS supports [ASPM ClockPM Segments MSI HPX-Type3]
vm-test-run-homepage-dashboard> machine # [    0.792885] acpi PNP0A03:00: _OSC: not requesting OS control; OS requires [ExtendedConfig ASPM ClockPM MSI]
vm-test-run-homepage-dashboard> machine # [    0.793588] acpi PNP0A03:00: fail to add MMCONFIG information, can't access extended configuration space under this bridge
vm-test-run-homepage-dashboard> machine # [    0.797069] acpiphp: Slot [3] registered
vm-test-run-homepage-dashboard> machine # [    0.797245] acpiphp: Slot [4] registered
vm-test-run-homepage-dashboard> machine # [    0.797476] acpiphp: Slot [5] registered
vm-test-run-homepage-dashboard> machine # [    0.797623] acpiphp: Slot [6] registered
vm-test-run-homepage-dashboard> machine # [    0.797755] acpiphp: Slot [7] registered
vm-test-run-homepage-dashboard> machine # [    0.797883] acpiphp: Slot [8] registered
vm-test-run-homepage-dashboard> machine # [    0.798015] acpiphp: Slot [9] registered
vm-test-run-homepage-dashboard> machine # [    0.798137] acpiphp: Slot [10] registered
vm-test-run-homepage-dashboard> machine # [    0.798262] acpiphp: Slot [11] registered
vm-test-run-homepage-dashboard> machine # [    0.798466] acpiphp: Slot [12] registered
vm-test-run-homepage-dashboard> machine # [    0.798620] acpiphp: Slot [13] registered
vm-test-run-homepage-dashboard> machine # [    0.798764] acpiphp: Slot [14] registered
vm-test-run-homepage-dashboard> machine # [    0.798890] acpiphp: Slot [15] registered
vm-test-run-homepage-dashboard> machine # [    0.799012] acpiphp: Slot [16] registered
vm-test-run-homepage-dashboard> machine # [    0.799145] acpiphp: Slot [17] registered
vm-test-run-homepage-dashboard> machine # [    0.799267] acpiphp: Slot [18] registered
vm-test-run-homepage-dashboard> machine # [    0.799445] acpiphp: Slot [19] registered
vm-test-run-homepage-dashboard> machine # [    0.799599] acpiphp: Slot [20] registered
vm-test-run-homepage-dashboard> machine # [    0.799725] acpiphp: Slot [21] registered
vm-test-run-homepage-dashboard> machine # [    0.799853] acpiphp: Slot [22] registered
vm-test-run-homepage-dashboard> machine # [    0.799975] acpiphp: Slot [23] registered
vm-test-run-homepage-dashboard> machine # [    0.800105] acpiphp: Slot [24] registered
vm-test-run-homepage-dashboard> machine # [    0.800229] acpiphp: Slot [25] registered
vm-test-run-homepage-dashboard> machine # [    0.800377] acpiphp: Slot [26] registered
vm-test-run-homepage-dashboard> machine # [    0.800534] acpiphp: Slot [27] registered
vm-test-run-homepage-dashboard> machine # [    0.800668] acpiphp: Slot [28] registered
vm-test-run-homepage-dashboard> machine # [    0.800799] acpiphp: Slot [29] registered
vm-test-run-homepage-dashboard> machine # [    0.800924] acpiphp: Slot [30] registered
vm-test-run-homepage-dashboard> machine # [    0.801047] acpiphp: Slot [31] registered
vm-test-run-homepage-dashboard> machine # [    0.801333] PCI host bridge to bus 0000:00
vm-test-run-homepage-dashboard> machine # [    0.801737] pci_bus 0000:00: root bus resource [io  0x0000-0x0cf7 window]
vm-test-run-homepage-dashboard> machine # [    0.801941] pci_bus 0000:00: root bus resource [io  0x0d00-0xffff window]
vm-test-run-homepage-dashboard> machine # [    0.802060] pci_bus 0000:00: root bus resource [mem 0x000a0000-0x000bffff window]
vm-test-run-homepage-dashboard> machine # [    0.802214] pci_bus 0000:00: root bus resource [mem 0x40000000-0xfebfffff window]
vm-test-run-homepage-dashboard> machine # [    0.802386] pci_bus 0000:00: root bus resource [mem 0x100000000-0x17fffffff window]
vm-test-run-homepage-dashboard> machine # [    0.802669] pci_bus 0000:00: root bus resource [bus 00-ff]
vm-test-run-homepage-dashboard> machine # [    0.803677] pci 0000:00:00.0: [8086:1237] type 00 class 0x060000 conventional PCI endpoint
vm-test-run-homepage-dashboard> machine # [    0.806655] pci 0000:00:01.0: [8086:7000] type 00 class 0x060100 conventional PCI endpoint
vm-test-run-homepage-dashboard> machine # [    0.807202] pci 0000:00:01.1: [8086:7010] type 00 class 0x010180 conventional PCI endpoint
vm-test-run-homepage-dashboard> machine # [    0.809932] pci 0000:00:01.1: BAR 4 [io  0xc1e0-0xc1ef]
vm-test-run-homepage-dashboard> machine # [    0.811418] pci 0000:00:01.1: BAR 0 [io  0x01f0-0x01f7]: legacy IDE quirk
vm-test-run-homepage-dashboard> machine # [    0.811572] pci 0000:00:01.1: BAR 1 [io  0x03f6]: legacy IDE quirk
vm-test-run-homepage-dashboard> machine # [    0.811697] pci 0000:00:01.1: BAR 2 [io  0x0170-0x0177]: legacy IDE quirk
vm-test-run-homepage-dashboard> machine # [    0.811820] pci 0000:00:01.1: BAR 3 [io  0x0376]: legacy IDE quirk
vm-test-run-homepage-dashboard> machine # [    0.812554] pci 0000:00:01.2: [8086:7020] type 00 class 0x0c0300 conventional PCI endpoint
vm-test-run-homepage-dashboard> machine # [    0.815395] pci 0000:00:01.2: BAR 4 [io  0xc100-0xc11f]
vm-test-run-homepage-dashboard> machine # [    0.820570] pci 0000:00:01.3: [8086:7113] type 00 class 0x068000 conventional PCI endpoint
vm-test-run-homepage-dashboard> machine # [    0.820977] pci 0000:00:01.3: quirk: [io  0x0600-0x063f] claimed by PIIX4 ACPI
vm-test-run-homepage-dashboard> machine # [    0.821136] pci 0000:00:01.3: quirk: [io  0x0700-0x070f] claimed by PIIX4 SMB
vm-test-run-homepage-dashboard> machine # [    0.821734] pci 0000:00:02.0: [1234:1111] type 00 class 0x030000 conventional PCI endpoint
vm-test-run-homepage-dashboard> machine # [    0.822396] pci 0000:00:02.0: BAR 0 [mem 0xfd000000-0xfdffffff pref]
vm-test-run-homepage-dashboard> machine # [    0.824383] pci 0000:00:02.0: BAR 2 [mem 0xfebd0000-0xfebd0fff]
vm-test-run-homepage-dashboard> machine # [    0.827990] pci 0000:00:02.0: ROM [mem 0xfebc0000-0xfebcffff pref]
vm-test-run-homepage-dashboard> machine # [    0.828453] pci 0000:00:02.0: Video device with shadowed ROM at [mem 0x000c0000-0x000dffff]
vm-test-run-homepage-dashboard> machine # [    0.829090] pci 0000:00:03.0: [1af4:1000] type 00 class 0x020000 conventional PCI endpoint
vm-test-run-homepage-dashboard> machine # [    0.829904] pci 0000:00:03.0: BAR 0 [io  0xc120-0xc13f]
vm-test-run-homepage-dashboard> machine # [    0.831395] pci 0000:00:03.0: BAR 1 [mem 0xfebd1000-0xfebd1fff]
vm-test-run-homepage-dashboard> machine # [    0.837209] pci 0000:00:03.0: BAR 4 [mem 0xfe000000-0xfe003fff 64bit pref]
vm-test-run-homepage-dashboard> machine # [    0.838395] pci 0000:00:03.0: ROM [mem 0xfeb40000-0xfeb7ffff pref]
vm-test-run-homepage-dashboard> machine # [    0.842018] pci 0000:00:04.0: [1af4:1005] type 00 class 0x00ff00 conventional PCI endpoint
vm-test-run-homepage-dashboard> machine # [    0.842881] pci 0000:00:04.0: BAR 0 [io  0xc140-0xc15f]
vm-test-run-homepage-dashboard> machine # [    0.843809] pci 0000:00:04.0: BAR 1 [mem 0xfebd2000-0xfebd2fff]
vm-test-run-homepage-dashboard> machine # [    0.848382] pci 0000:00:04.0: BAR 4 [mem 0xfe004000-0xfe007fff 64bit pref]
vm-test-run-homepage-dashboard> machine # [    0.852659] pci 0000:00:05.0: [1af4:1009] type 00 class 0x000200 conventional PCI endpoint
vm-test-run-homepage-dashboard> machine # [    0.853411] pci 0000:00:05.0: BAR 0 [io  0xc080-0xc0bf]
vm-test-run-homepage-dashboard> machine # [    0.854391] pci 0000:00:05.0: BAR 1 [mem 0xfebd3000-0xfebd3fff]
vm-test-run-homepage-dashboard> machine # [    0.857396] pci 0000:00:05.0: BAR 4 [mem 0xfe008000-0xfe00bfff 64bit pref]
vm-test-run-homepage-dashboard> machine # [    0.862867] pci 0000:00:06.0: [1af4:1009] type 00 class 0x000200 conventional PCI endpoint
vm-test-run-homepage-dashboard> machine # [    0.863761] pci 0000:00:06.0: BAR 0 [io  0xc160-0xc17f]
vm-test-run-homepage-dashboard> machine # [    0.864815] pci 0000:00:06.0: BAR 1 [mem 0xfebd4000-0xfebd4fff]
vm-test-run-homepage-dashboard> machine # [    0.866745] pci 0000:00:06.0: BAR 4 [mem 0xfe00c000-0xfe00ffff 64bit pref]
vm-test-run-homepage-dashboard> machine # [    0.873017] pci 0000:00:07.0: [1af4:1009] type 00 class 0x000200 conventional PCI endpoint
vm-test-run-homepage-dashboard> machine # [    0.873766] pci 0000:00:07.0: BAR 0 [io  0xc180-0xc19f]
vm-test-run-homepage-dashboard> machine # [    0.874775] pci 0000:00:07.0: BAR 1 [mem 0xfebd5000-0xfebd5fff]
vm-test-run-homepage-dashboard> machine # [    0.877408] pci 0000:00:07.0: BAR 4 [mem 0xfe010000-0xfe013fff 64bit pref]
vm-test-run-homepage-dashboard> machine # [    0.882862] pci 0000:00:08.0: [1af4:1001] type 00 class 0x010000 conventional PCI endpoint
vm-test-run-homepage-dashboard> machine # [    0.883722] pci 0000:00:08.0: BAR 0 [io  0xc000-0xc07f]
vm-test-run-homepage-dashboard> machine # [    0.884712] pci 0000:00:08.0: BAR 1 [mem 0xfebd6000-0xfebd6fff]
vm-test-run-homepage-dashboard> machine # [    0.887037] pci 0000:00:08.0: BAR 4 [mem 0xfe014000-0xfe017fff 64bit pref]
vm-test-run-homepage-dashboard> machine # [    0.891720] pci 0000:00:09.0: [1af4:1000] type 00 class 0x020000 conventional PCI endpoint
vm-test-run-homepage-dashboard> machine # [    0.892395] pci 0000:00:09.0: BAR 0 [io  0xc1a0-0xc1bf]
vm-test-run-homepage-dashboard> machine # [    0.894380] pci 0000:00:09.0: BAR 1 [mem 0xfebd7000-0xfebd7fff]
vm-test-run-homepage-dashboard> machine # [    0.896395] pci 0000:00:09.0: BAR 4 [mem 0xfe018000-0xfe01bfff 64bit pref]
vm-test-run-homepage-dashboard> machine # [    0.897394] pci 0000:00:09.0: ROM [mem 0xfeb80000-0xfebbffff pref]
vm-test-run-homepage-dashboard> machine # [    0.900946] pci 0000:00:0a.0: [1af4:1052] type 00 class 0x090000 conventional PCI endpoint
vm-test-run-homepage-dashboard> machine # [    0.901989] pci 0000:00:0a.0: BAR 1 [mem 0xfebd8000-0xfebd8fff]
vm-test-run-homepage-dashboard> machine # [    0.903393] pci 0000:00:0a.0: BAR 4 [mem 0xfe01c000-0xfe01ffff 64bit pref]
vm-test-run-homepage-dashboard> machine # [    0.908586] pci 0000:00:0b.0: [1af4:1003] type 00 class 0x078000 conventional PCI endpoint
vm-test-run-homepage-dashboard> machine # [    0.909398] pci 0000:00:0b.0: BAR 0 [io  0xc0c0-0xc0ff]
vm-test-run-homepage-dashboard> machine # [    0.910195] pci 0000:00:0b.0: BAR 1 [mem 0xfebd9000-0xfebd9fff]
vm-test-run-homepage-dashboard> machine # [    0.912382] pci 0000:00:0b.0: BAR 4 [mem 0xfe020000-0xfe023fff 64bit pref]
vm-test-run-homepage-dashboard> machine # [    0.917250] pci 0000:00:0c.0: [1af4:1005] type 00 class 0x00ff00 conventional PCI endpoint
vm-test-run-homepage-dashboard> machine # [    0.918008] pci 0000:00:0c.0: BAR 0 [io  0xc1c0-0xc1df]
vm-test-run-homepage-dashboard> machine # [    0.918671] pci 0000:00:0c.0: BAR 1 [mem 0xfebda000-0xfebdafff]
vm-test-run-homepage-dashboard> machine # [    0.920662] pci 0000:00:0c.0: BAR 4 [mem 0xfe024000-0xfe027fff 64bit pref]
vm-test-run-homepage-dashboard> machine # [    0.927587] ACPI: PCI: Interrupt link LNKA configured for IRQ 10
vm-test-run-homepage-dashboard> machine # [    0.928978] ACPI: PCI: Interrupt link LNKB configured for IRQ 10
vm-test-run-homepage-dashboard> machine # [    0.929569] ACPI: PCI: Interrupt link LNKC configured for IRQ 11
vm-test-run-homepage-dashboard> machine # [    0.930406] ACPI: PCI: Interrupt link LNKD configured for IRQ 11
vm-test-run-homepage-dashboard> machine # [    0.930696] ACPI: PCI: Interrupt link LNKS configured for IRQ 9
vm-test-run-homepage-dashboard> machine # [    0.933556] iommu: Default domain type: Translated
vm-test-run-homepage-dashboard> machine # [    0.933696] iommu: DMA domain TLB invalidation policy: lazy mode
vm-test-run-homepage-dashboard> machine # [    0.934172] ACPI: bus type USB registered
vm-test-run-homepage-dashboard> machine # [    0.934677] usbcore: registered new interface driver usbfs
vm-test-run-homepage-dashboard> machine # [    0.934993] usbcore: registered new interface driver hub
vm-test-run-homepage-dashboard> machine # [    0.935171] usbcore: registered new device driver usb
vm-test-run-homepage-dashboard> machine # [    0.943967] NetLabel: Initializing
vm-test-run-homepage-dashboard> machine # [    0.944056] NetLabel:  domain hash size = 128
vm-test-run-homepage-dashboard> machine # [    0.944138] NetLabel:  protocols = UNLABELED CIPSOv4 CALIPSO
vm-test-run-homepage-dashboard> machine # [    0.944811] NetLabel:  unlabeled traffic allowed by default
vm-test-run-homepage-dashboard> machine # [    0.944958] PCI: Using ACPI for IRQ routing
vm-test-run-homepage-dashboard> machine # [    0.948789] pci 0000:00:02.0: vgaarb: setting as boot VGA device
vm-test-run-homepage-dashboard> machine # [    0.948945] pci 0000:00:02.0: vgaarb: bridge control possible
vm-test-run-homepage-dashboard> machine # [    0.949077] pci 0000:00:02.0: vgaarb: VGA device added: decodes=io+mem,owns=io+mem,locks=none
vm-test-run-homepage-dashboard> machine # [    0.949248] vgaarb: loaded
vm-test-run-homepage-dashboard> machine # [    0.949724] hpet0: at MMIO 0xfed00000, IRQs 2, 8, 0
vm-test-run-homepage-dashboard> machine # [    0.949870] hpet0: 3 comparators, 64-bit 100.000000 MHz counter
vm-test-run-homepage-dashboard> machine # [    0.953961] clocksource: Switched to clocksource tsc-early
vm-test-run-homepage-dashboard> machine # [    0.959776] VFS: Disk quotas dquot_6.6.0
vm-test-run-homepage-dashboard> machine # [    0.959950] VFS: Dquot-cache hash table entries: 512 (order 0, 4096 bytes)
vm-test-run-homepage-dashboard> machine # [    0.963285] pnp: PnP ACPI init
vm-test-run-homepage-dashboard> machine # [    0.966791] pnp: PnP ACPI: found 6 devices
vm-test-run-homepage-dashboard> machine # [    0.984559] clocksource: acpi_pm: mask: 0xffffff max_cycles: 0xffffff, max_idle_ns: 2085701024 ns
vm-test-run-homepage-dashboard> machine # [    0.984854] clocksource: Switched to clocksource acpi_pm
vm-test-run-homepage-dashboard> machine # [    0.987059] NET: Registered PF_INET protocol family
vm-test-run-homepage-dashboard> machine # [    0.987977] IP idents hash table entries: 16384 (order: 5, 131072 bytes, linear)
vm-test-run-homepage-dashboard> machine # [    1.036284] tcp_listen_portaddr_hash hash table entries: 512 (order: 1, 8192 bytes, linear)
vm-test-run-homepage-dashboard> machine # [    1.036826] Table-perturb hash table entries: 65536 (order: 6, 262144 bytes, linear)
vm-test-run-homepage-dashboard> machine # [    1.037188] TCP established hash table entries: 8192 (order: 4, 65536 bytes, linear)
vm-test-run-homepage-dashboard> machine # [    1.037761] TCP bind hash table entries: 8192 (order: 6, 262144 bytes, linear)
vm-test-run-homepage-dashboard> machine # [    1.038163] TCP: Hash tables configured (established 8192 bind 8192)
vm-test-run-homepage-dashboard> machine # [    1.039524] MPTCP token hash table entries: 1024 (order: 2, 24576 bytes, linear)
vm-test-run-homepage-dashboard> machine # [    1.039921] UDP hash table entries: 512 (order: 2, 16384 bytes, linear)
vm-test-run-homepage-dashboard> machine # [    1.040229] UDP-Lite hash table entries: 512 (order: 2, 16384 bytes, linear)
vm-test-run-homepage-dashboard> machine # [    1.041461] NET: Registered PF_UNIX/PF_LOCAL protocol family
vm-test-run-homepage-dashboard> machine # [    1.041919] NET: Registered PF_XDP protocol family
vm-test-run-homepage-dashboard> machine # [    1.042556] pci_bus 0000:00: resource 4 [io  0x0000-0x0cf7 window]
vm-test-run-homepage-dashboard> machine # [    1.042685] pci_bus 0000:00: resource 5 [io  0x0d00-0xffff window]
vm-test-run-homepage-dashboard> machine # [    1.042791] pci_bus 0000:00: resource 6 [mem 0x000a0000-0x000bffff window]
vm-test-run-homepage-dashboard> machine # [    1.042853] pci_bus 0000:00: resource 7 [mem 0x40000000-0xfebfffff window]
vm-test-run-homepage-dashboard> machine # [    1.043103] pci_bus 0000:00: resource 8 [mem 0x100000000-0x17fffffff window]
vm-test-run-homepage-dashboard> machine # [    1.043624] pci 0000:00:01.0: PIIX3: Enabling Passive Release
vm-test-run-homepage-dashboard> machine # [    1.043797] pci 0000:00:00.0: Limiting direct PCI/PCI transfers
vm-test-run-homepage-dashboard> machine # [    1.051318] ACPI: \_SB_.LNKD: Enabled at IRQ 11
vm-test-run-homepage-dashboard> machine # [    1.056439] pci 0000:00:01.2: quirk_usb_early_handoff+0x0/0x7b0 took 12131 usecs
vm-test-run-homepage-dashboard> machine # [    1.057001] PCI: CLS 0 bytes, default 64
vm-test-run-homepage-dashboard> machine # [    1.062114] Trying to unpack rootfs image as initramfs...
vm-test-run-homepage-dashboard> machine # [    1.132461] Initialise system trusted keyrings
vm-test-run-homepage-dashboard> machine # [    1.134520] workingset: timestamp_bits=40 max_order=18 bucket_order=0
vm-test-run-homepage-dashboard> machine # [    1.223221] Key type asymmetric registered
vm-test-run-homepage-dashboard> machine # [    1.223417] Asymmetric key parser 'x509' registered
vm-test-run-homepage-dashboard> machine # [    1.223770] Block layer SCSI generic (bsg) driver version 0.4 loaded (major 251)
vm-test-run-homepage-dashboard> machine # [    1.225386] io scheduler mq-deadline registered
vm-test-run-homepage-dashboard> machine # [    1.225528] io scheduler kyber registered
vm-test-run-homepage-dashboard> machine # [    1.234770] Serial: 8250/16550 driver, 4 ports, IRQ sharing enabled
vm-test-run-homepage-dashboard> machine # [    1.241774] 00:04: ttyS0 at I/O 0x3f8 (irq = 4, base_baud = 115200) is a 16550A
vm-test-run-homepage-dashboard> machine # [    1.257504] Linux agpgart interface v0.103
vm-test-run-homepage-dashboard> machine # [    1.257741] ACPI: bus type drm_connector registered
vm-test-run-homepage-dashboard> machine # [    1.264360] usbcore: registered new interface driver usbserial_generic
vm-test-run-homepage-dashboard> machine # [    1.264627] usbserial: USB Serial support registered for generic
vm-test-run-homepage-dashboard> machine # [    1.264816] amd_pstate: the _CPC object is not present in SBIOS or ACPI disabled
vm-test-run-homepage-dashboard> machine # [    1.267419] drop_monitor: Initializing network drop monitor service
vm-test-run-homepage-dashboard> machine # [    1.269946] NET: Registered PF_INET6 protocol family
vm-test-run-homepage-dashboard> machine # [    1.523137] Freeing initrd memory: 11740K
vm-test-run-homepage-dashboard> machine # [    1.527050] Segment Routing with IPv6
vm-test-run-homepage-dashboard> machine # [    1.527328] In-situ OAM (IOAM) with IPv6
vm-test-run-homepage-dashboard> machine # [    1.529673] IPI shorthand broadcast: enabled
vm-test-run-homepage-dashboard> machine # [    1.540539] sched_clock: Marking stable (1511021640, 28831906)->(1554741915, -14888369)
vm-test-run-homepage-dashboard> machine # [    1.542503] registered taskstats version 1
vm-test-run-homepage-dashboard> machine # [    1.544104] Loading compiled-in X.509 certificates
vm-test-run-homepage-dashboard> machine # [    1.564943] Demotion targets for Node 0: null
vm-test-run-homepage-dashboard> machine # [    1.565803] Key type .fscrypt registered
vm-test-run-homepage-dashboard> machine # [    1.565968] Key type fscrypt-provisioning registered
vm-test-run-homepage-dashboard> machine # [    1.569019] PM:   Magic number: 5:588:381
vm-test-run-homepage-dashboard> machine # [    1.572023] RAS: Correctable Errors collector initialized.
vm-test-run-homepage-dashboard> machine # [    1.584523] clk: Disabling unused clocks
vm-test-run-homepage-dashboard> machine # [    1.584737] PM: genpd: Disabling unused power domains
vm-test-run-homepage-dashboard> machine # [    1.611494] Freeing unused decrypted memory: 2028K
vm-test-run-homepage-dashboard> machine # [    1.655417] Freeing unused kernel image (initmem) memory: 3432K
vm-test-run-homepage-dashboard> machine # [    1.655920] Write protecting the kernel read-only data: 32768k
vm-test-run-homepage-dashboard> machine # [    1.657604] Freeing unused kernel image (rodata/data gap) memory: 1316K
vm-test-run-homepage-dashboard> machine # [    1.750868] x86/mm: Checked W+X mappings: passed, no W+X pages found.
vm-test-run-homepage-dashboard> machine # [    1.751374] Run /init as init process
vm-test-run-homepage-dashboard> machine # [    2.073357] tsc: Refined TSC clocksource calibration: 4500.002 MHz
vm-test-run-homepage-dashboard> machine # [    2.073764] clocksource: tsc: mask: 0xffffffffffffffff max_cycles: 0x40dd69c88e2, max_idle_ns: 440795343347 ns
vm-test-run-homepage-dashboard> machine # [    2.077556] device-mapper: ioctl: 4.48.0-ioctl (2023-03-01) initialised: dm-devel@lists.linux.dev
vm-test-run-homepage-dashboard> machine # [    2.756399] i8042: PNP: PS/2 Controller [PNP0303:KBD,PNP0f13:MOU] at 0x60,0x64 irq 1,12
vm-test-run-homepage-dashboard> machine # [    2.779295] serio: i8042 KBD port at 0x60,0x64 irq 1
vm-test-run-homepage-dashboard> machine # [    2.779623] serio: i8042 AUX port at 0x60,0x64 irq 12
vm-test-run-homepage-dashboard> machine # [    2.817304] ACPI: \_SB_.LNKC: Enabled at IRQ 10
vm-test-run-homepage-dashboard> machine # [    2.861166] uhci_hcd 0000:00:01.2: UHCI Host Controller
vm-test-run-homepage-dashboard> machine # [    2.861569] uhci_hcd 0000:00:01.2: new USB bus registered, assigned bus number 1
vm-test-run-homepage-dashboard> machine # [    2.865407] uhci_hcd 0000:00:01.2: detected 2 ports
vm-test-run-homepage-dashboard> machine # [    2.866294] uhci_hcd 0000:00:01.2: irq 11, io port 0x0000c100
vm-test-run-homepage-dashboard> machine # [    2.880314] usb usb1: New USB device found, idVendor=1d6b, idProduct=0001, bcdDevice= 6.12
vm-test-run-homepage-dashboard> machine # [    2.880494] usb usb1: New USB device strings: Mfr=3, Product=2, SerialNumber=1
vm-test-run-homepage-dashboard> machine # [    2.880621] usb usb1: Product: UHCI Host Controller
vm-test-run-homepage-dashboard> machine # [    2.880707] usb usb1: Manufacturer: Linux 6.12.41 uhci_hcd
vm-test-run-homepage-dashboard> machine # [    2.880798] usb usb1: SerialNumber: 0000:00:01.2
vm-test-run-homepage-dashboard> machine # [    2.887516] hub 1-0:1.0: USB hub found
vm-test-run-homepage-dashboard> machine # [    2.889945] hub 1-0:1.0: 2 ports detected
vm-test-run-homepage-dashboard> machine # [    2.894340] ACPI: \_SB_.LNKA: Enabled at IRQ 10
vm-test-run-homepage-dashboard> machine # [    2.906531] SCSI subsystem initialized
vm-test-run-homepage-dashboard> machine # [    2.917219] ACPI: \_SB_.LNKB: Enabled at IRQ 11
vm-test-run-homepage-dashboard> machine # [    3.121084] usb 1-1: new full-speed USB device number 2 using uhci_hcd
vm-test-run-homepage-dashboard> machine # [    3.181737] scsi host0: ata_piix
vm-test-run-homepage-dashboard> machine # [    3.198541] scsi host1: ata_piix
vm-test-run-homepage-dashboard> machine # [    3.202172] ata1: PATA max MWDMA2 cmd 0x1f0 ctl 0x3f6 bmdma 0xc1e0 irq 14 lpm-pol 0
vm-test-run-homepage-dashboard> machine # [    3.202348] ata2: PATA max MWDMA2 cmd 0x170 ctl 0x376 bmdma 0xc1e8 irq 15 lpm-pol 0
vm-test-run-homepage-dashboard> machine # [    3.281485] virtio_blk virtio5: 1/0/0 default/read/poll queues
vm-test-run-homepage-dashboard> machine # [    3.290179] usb 1-1: New USB device found, idVendor=0627, idProduct=0001, bcdDevice= 0.00
vm-test-run-homepage-dashboard> machine # [    3.290362] usb 1-1: New USB device strings: Mfr=1, Product=3, SerialNumber=10
vm-test-run-homepage-dashboard> machine # [    3.290470] usb 1-1: Product: QEMU USB Tablet
vm-test-run-homepage-dashboard> machine # [    3.290538] usb 1-1: Manufacturer: QEMU
vm-test-run-homepage-dashboard> machine # [    3.290599] usb 1-1: SerialNumber: 28754-0000:00:01.2-1
vm-test-run-homepage-dashboard> machine # [    3.315927] virtio_blk virtio5: [vda] 2097152 512-byte logical blocks (1.07 GB/1.00 GiB)
vm-test-run-homepage-dashboard> machine # [    3.361296] ata2: found unknown device (class 0)
vm-test-run-homepage-dashboard> machine # [    3.366425] ata2.00: ATAPI: QEMU DVD-ROM, 2.5+, max UDMA/100
vm-test-run-homepage-dashboard> machine # [    3.377784] scsi 1:0:0:0: CD-ROM            QEMU     QEMU DVD-ROM     2.5+ PQ: 0 ANSI: 5
vm-test-run-homepage-dashboard> machine # [    3.441512] input: AT Translated Set 2 keyboard as /devices/platform/i8042/serio0/input/input0
vm-test-run-homepage-dashboard> machine # [    3.605366] netfs: FS-Cache loaded
vm-test-run-homepage-dashboard> machine # [    3.607636] hid: raw HID events driver (C) Jiri Kosina
vm-test-run-homepage-dashboard> machine # [    3.712518] usbcore: registered new interface driver usbhid
vm-test-run-homepage-dashboard> machine # [    3.712736] usbhid: USB HID core driver
vm-test-run-homepage-dashboard> machine # [    3.719270] 9pnet: Installing 9P2000 support
vm-test-run-homepage-dashboard> machine # [    3.756185] sr 1:0:0:0: [sr0] scsi3-mmc drive: 4x/4x cd/rw xa/form2 tray
vm-test-run-homepage-dashboard> machine # [    3.756541] cdrom: Uniform CD-ROM driver Revision: 3.20
vm-test-run-homepage-dashboard> machine # [    3.763260] input: QEMU QEMU USB Tablet as /devices/pci0000:00/0000:00:01.2/usb1/1-1/1-1:1.0/0003:0627:0001.0001/input/input2
vm-test-run-homepage-dashboard> machine # [    3.772550] hid-generic 0003:0627:0001.0001: input,hidraw0: USB HID v0.01 Mouse [QEMU QEMU USB Tablet] on usb-0000:00:01.2-1/input0
vm-test-run-homepage-dashboard> machine # [    4.449412] EXT4-fs (vda): mounted filesystem 69a6459b-e583-4680-bd30-5f861cd6c74c r/w with ordered data mode. Quota mode: none.
vm-test-run-homepage-dashboard> machine # [    4.533694] 9p: Installing v9fs 9p2000 file system support
vm-test-run-homepage-dashboard> machine # [    5.437118] EXT4-fs (vda): re-mounted 69a6459b-e583-4680-bd30-5f861cd6c74c.
vm-test-run-homepage-dashboard> machine # [    5.446653] booting system configuration /nix/store/x0j9db7ih3xfhscd20wv0sr0cgkah1ix-nixos-system-machine-test
vm-test-run-homepage-dashboard> machine # [    9.722753] systemd[1]: Inserted module 'autofs4'
vm-test-run-homepage-dashboard> machine # [    9.828594] systemd[1]: systemd 257.6 running in system mode (+PAM +AUDIT -SELINUX +APPARMOR +IMA +IPE +SMACK +SECCOMP +GCRYPT -GNUTLS +OPENSSL +ACL +BLKID +CURL +ELFUTILS +FIDO2 +IDN2 -IDN +IPTC +KMOD +LIBCRYPTSETUP +LIBCRYPTSETUP_PLUGINS +LIBFDISK +PCRE2 +PWQUALITY +P11KIT +QRENCODE +TPM2 +BZIP2 +LZ4 +XZ +ZLIB +ZSTD +BPF_FRAMEWORK -BTF -XKBCOMMON +UTMP -SYSVINIT +LIBARCHIVE)
vm-test-run-homepage-dashboard> machine # [    9.829317] systemd[1]: Detected virtualization qemu.
vm-test-run-homepage-dashboard> machine # [    9.829624] systemd[1]: Detected architecture x86-64.
vm-test-run-homepage-dashboard> machine # [    9.830033] systemd[1]: Detected first boot.
vm-test-run-homepage-dashboard> machine # [    9.838222] systemd[1]: Hostname set to <machine>.
vm-test-run-homepage-dashboard> machine # [    9.840388] systemd[1]: Initializing machine ID from random generator.
vm-test-run-homepage-dashboard> machine # [   10.430615] systemd[1]: bpf-restrict-fs: LSM BPF program attached
vm-test-run-homepage-dashboard> machine # [   11.670164] systemd[1]: Populated /etc with preset unit settings.
vm-test-run-homepage-dashboard> machine # [   12.352868] systemd[1]: Queued start job for default target Multi-User System.
vm-test-run-homepage-dashboard> machine # [   12.426517] systemd[1]: Created slice Slice /system/getty.
vm-test-run-homepage-dashboard> machine # [   12.432848] systemd[1]: Created slice Slice /system/modprobe.
vm-test-run-homepage-dashboard> machine # [   12.436802] systemd[1]: Created slice User and Session Slice.
vm-test-run-homepage-dashboard> machine # [   12.438529] systemd[1]: Started Dispatch Password Requests to Console Directory Watch.
vm-test-run-homepage-dashboard> machine # [   12.439203] systemd[1]: Started Forward Password Requests to Wall Directory Watch.
vm-test-run-homepage-dashboard> machine # [   12.440516] systemd[1]: Expecting device /dev/hvc0...
vm-test-run-homepage-dashboard> machine # [   12.440816] systemd[1]: Expecting device /dev/ttyS0...
vm-test-run-homepage-dashboard> machine # [   12.441222] systemd[1]: Expecting device /sys/subsystem/net/devices/eth1...
vm-test-run-homepage-dashboard> machine # [   12.441488] systemd[1]: Reached target Local Encrypted Volumes.
vm-test-run-homepage-dashboard> machine # [   12.441749] systemd[1]: Reached target Containers.
vm-test-run-homepage-dashboard> machine # [   12.442088] systemd[1]: Reached target Path Units.
vm-test-run-homepage-dashboard> machine # [   12.442277] systemd[1]: Reached target Remote File Systems.
vm-test-run-homepage-dashboard> machine # [   12.442445] systemd[1]: Reached target Slice Units.
vm-test-run-homepage-dashboard> machine # [   12.442630] systemd[1]: Reached target Swaps.
vm-test-run-homepage-dashboard> machine # [   12.454093] systemd[1]: Listening on Process Core Dump Socket.
vm-test-run-homepage-dashboard> machine # [   12.460622] systemd[1]: Listening on Credential Encryption/Decryption.
vm-test-run-homepage-dashboard> machine # [   12.463567] systemd[1]: Listening on Journal Audit Socket.
vm-test-run-homepage-dashboard> machine # [   12.464767] systemd[1]: Listening on Journal Socket (/dev/log).
vm-test-run-homepage-dashboard> machine # [   12.465633] systemd[1]: Listening on Journal Sockets.
vm-test-run-homepage-dashboard> machine # [   12.466784] systemd[1]: Listening on Userspace Out-Of-Memory (OOM) Killer Socket.
vm-test-run-homepage-dashboard> machine # [   12.467457] systemd[1]: Make TPM PCR Policy was skipped because of an unmet condition check (ConditionSecurity=measured-uki).
vm-test-run-homepage-dashboard> machine # [   12.468415] systemd[1]: Listening on udev Control Socket.
vm-test-run-homepage-dashboard> machine # [   12.468890] systemd[1]: Listening on udev Kernel Socket.
vm-test-run-homepage-dashboard> machine # [   12.490854] systemd[1]: Mounting Huge Pages File System...
vm-test-run-homepage-dashboard> machine # [   12.516336] systemd[1]: Mounting POSIX Message Queue File System...
vm-test-run-homepage-dashboard> machine # [   12.544597] systemd[1]: Mounting Kernel Debug File System...
vm-test-run-homepage-dashboard> machine # [   12.588311] systemd[1]: Mounting Kernel Trace File System...
vm-test-run-homepage-dashboard> machine # [   12.652880] systemd[1]: Starting Create List of Static Device Nodes...
vm-test-run-homepage-dashboard> machine # [   12.713727] systemd[1]: Starting Load Kernel Module 9pnet_virtio...
vm-test-run-homepage-dashboard> machine # [   12.788858] systemd[1]: Starting Load Kernel Module configfs...
vm-test-run-homepage-dashboard> machine # [   12.847530] systemd[1]: Starting Load Kernel Module drm...
vm-test-run-homepage-dashboard> machine # [   12.875092] systemd[1]: Starting Load Kernel Module efi_pstore...
vm-test-run-homepage-dashboard> machine # [   12.910188] systemd[1]: Starting Load Kernel Module fuse...
vm-test-run-homepage-dashboard> machine # [   12.931012] systemd[1]: Starting mount-pstore.service...
vm-test-run-homepage-dashboard> machine # [   12.932564] systemd[1]: File System Check on Root Device was skipped because of an unmet condition check (ConditionPathIsReadWrite=!/).
vm-test-run-homepage-dashboard> machine # [   12.934167] systemd[1]: Clear Stale Hibernate Storage Info was skipped because of an unmet condition check (ConditionPathExists=/sys/firmware/efi/efivars/HibernateLocation-8cf2644b-4b0b-428f-9387-6d876050dc67).
vm-test-run-homepage-dashboard> machine # [   12.974412] systemd[1]: Starting Journal Service...
vm-test-run-homepage-dashboard> machine # [   13.001540] systemd[1]: Starting Load Kernel Modules...
vm-test-run-homepage-dashboard> machine # [   13.033492] systemd[1]: Starting Userspace Out-Of-Memory (OOM) Killer...
vm-test-run-homepage-dashboard> machine # [   13.063527] systemd[1]: Starting Remount Root and Kernel File Systems...
vm-test-run-homepage-dashboard> machine # [   13.063889] systemd[1]: Early TPM SRK Setup was skipped because of an unmet condition check (ConditionSecurity=measured-uki).
vm-test-run-homepage-dashboard> machine # [   13.088666] systemd[1]: Starting Coldplug All udev Devices...
vm-test-run-homepage-dashboard> machine # [   13.133352] systemd[1]: Mounted Huge Pages File System.
vm-test-run-homepage-dashboard> machine # [   13.137416] systemd[1]: Mounted POSIX Message Queue File System.
vm-test-run-homepage-dashboard> machine # [   13.139453] systemd[1]: Mounted Kernel Debug File System.
vm-test-run-homepage-dashboard> machine # [   13.141884] systemd[1]: Mounted Kernel Trace File System.
vm-test-run-homepage-dashboard> machine # [   13.158319] systemd[1]: Finished Create List of Static Device Nodes.
vm-test-run-homepage-dashboard> machine # [   13.194789] systemd[1]: Starting Create Static Device Nodes in /dev gracefully...
vm-test-run-homepage-dashboard> machine # [   13.810647] EXT4-fs (vda): re-mounted 69a6459b-e583-4680-bd30-5f861cd6c74c.
vm-test-run-homepage-dashboard> machine # [   13.874774] systemd[1]: Finished Remount Root and Kernel File Systems.
vm-test-run-homepage-dashboard> machine # [   13.904141] systemd[1]: Starting Load/Save OS Random Seed...
vm-test-run-homepage-dashboard> machine # [   13.904415] systemd[1]: TPM SRK Setup was skipped because of an unmet condition check (ConditionSecurity=measured-uki).
vm-test-run-homepage-dashboard> machine # [   14.385369] bridge: filtering via arp/ip/ip6tables is no longer available by default. Update your scripts to load br_netfilter if you need this.
vm-test-run-homepage-dashboard> machine # [   14.455568] systemd-journald[380]: Collecting audit messages is enabled.
vm-test-run-homepage-dashboard> machine # [   14.460851] systemd[1]: Finished Create Static Device Nodes in /dev gracefully.
vm-test-run-homepage-dashboard> machine # [   14.497841] systemd[1]: Starting Create Static Device Nodes in /dev...
vm-test-run-homepage-dashboard> machine # [   14.549427] loop: module loaded
vm-test-run-homepage-dashboard> machine # [   14.568591] systemd[1]: Finished Load/Save OS Random Seed.
vm-test-run-homepage-dashboard> machine # [   14.571202] systemd[1]: Reached target First Boot Complete.
vm-test-run-homepage-dashboard> machine # [   14.718823] tun: Universal TUN/TAP device driver, 1.6
vm-test-run-homepage-dashboard> machine # [   14.761275] systemd[1]: Finished Load Kernel Modules.
vm-test-run-homepage-dashboard> machine # [   14.788761] systemd[1]: Starting Firewall...
vm-test-run-homepage-dashboard> machine # [   14.815822] systemd[1]: Starting Apply Kernel Variables...
vm-test-run-homepage-dashboard> machine # [   14.931218] systemd[1]: modprobe@9pnet_virtio.service: Deactivated successfully.
vm-test-run-homepage-dashboard> machine # [   14.935875] systemd[1]: Finished Load Kernel Module 9pnet_virtio.
vm-test-run-homepage-dashboard> machine # [   15.090865] systemd[1]: modprobe@drm.service: Deactivated successfully.
vm-test-run-homepage-dashboard> machine # [   15.095329] systemd[1]: Finished Load Kernel Module drm.
vm-test-run-homepage-dashboard> machine # [   15.308255] systemd[1]: modprobe@efi_pstore.service: Deactivated successfully.
vm-test-run-homepage-dashboard> machine # [   15.312398] systemd[1]: Finished Load Kernel Module efi_pstore.
vm-test-run-homepage-dashboard> machine # [   15.319310] systemd[1]: modprobe@configfs.service: Deactivated successfully.
vm-test-run-homepage-dashboard> machine # [   15.323175] systemd[1]: Finished Load Kernel Module configfs.
vm-test-run-homepage-dashboard> machine # [   15.341684] systemd[1]: Mounting Kernel Configuration File System...
vm-test-run-homepage-dashboard> machine # [   15.371858] systemd[1]: Finished Create Static Device Nodes in /dev.
vm-test-run-homepage-dashboard> machine # [   15.389097] systemd[1]: Reached target Preparation for Local File Systems.
vm-test-run-homepage-dashboard> machine # [   15.432698] systemd[1]: Mounting /run/wrappers...
vm-test-run-homepage-dashboard> machine # [   15.474827] systemd[1]: Starting Rule-based Manager for Device Events and Files...
vm-test-run-homepage-dashboard> machine # [   15.486413] systemd[1]: Mounted Kernel Configuration File System.
vm-test-run-homepage-dashboard> machine # [   15.691615] fuse: init (API version 7.41)
vm-test-run-homepage-dashboard> machine # [   15.739579] systemd[1]: modprobe@fuse.service: Deactivated successfully.
vm-test-run-homepage-dashboard> machine # [   15.744332] systemd[1]: Finished Load Kernel Module fuse.
vm-test-run-homepage-dashboard> machine # [   15.755716] systemd[1]: Finished Apply Kernel Variables.
vm-test-run-homepage-dashboard> machine # [   15.789724] systemd[1]: Mounting FUSE Control File System...
vm-test-run-homepage-dashboard> machine # [   15.916658] systemd[1]: Mounted FUSE Control File System.
vm-test-run-homepage-dashboard> machine # [   16.041103] systemd[1]: Started Userspace Out-Of-Memory (OOM) Killer.
vm-test-run-homepage-dashboard> machine # [   16.064848] systemd[1]: Mounted /run/wrappers.
vm-test-run-homepage-dashboard> machine # [   16.068284] systemd[1]: Reached target Local File Systems.
vm-test-run-homepage-dashboard> machine # [   16.083092] systemd[1]: Listening on Boot Entries Service Socket.
vm-test-run-homepage-dashboard> machine # [   16.105907] systemd[1]: Starting Create SUID/SGID Wrappers...
vm-test-run-homepage-dashboard> machine # [   16.107535] systemd[1]: Update Boot Loader Random Seed was skipped because no trigger condition checks were met.
vm-test-run-homepage-dashboard> machine # [   16.156562] systemd[1]: Starting Save Transient machine-id to Disk...
vm-test-run-homepage-dashboard> machine # [   16.625992] systemd[1]: etc-machine\x2did.mount: Deactivated successfully.
vm-test-run-homepage-dashboard> machine # [   16.654247] systemd[1]: Finished Save Transient machine-id to Disk.
vm-test-run-homepage-dashboard> machine # [   16.807727] systemd[1]: Started Journal Service.
vm-test-run-homepage-dashboard> machine # [   16.812509] systemd-modules-load[381]: Inserted module 'bridge'
vm-test-run-homepage-dashboard> machine # [   16.862670] systemd-modules-load[381]: Inserted module 'loop'
vm-test-run-homepage-dashboard> machine # [   16.881626] systemd-modules-load[381]: Inserted module 'macvlan'
vm-test-run-homepage-dashboard> machine # [   16.911451] systemd-modules-load[381]: Inserted module 'tap'
vm-test-run-homepage-dashboard> machine # [   16.925448] systemd-modules-load[381]: Inserted module 'tun'
vm-test-run-homepage-dashboard> machine # [   16.954971] systemd-oomd[382]: No swap; memory pressure usage will be degraded
vm-test-run-homepage-dashboard> machine # [   16.994523] systemd[1]: Starting Flush Journal to Persistent Storage...
vm-test-run-homepage-dashboard> machine # [   17.027647] systemd-udevd[410]: Using default interface naming scheme 'v257'.
vm-test-run-homepage-dashboard> machine # [   17.428673] systemd-journald[380]: Received client request to flush runtime journal.
vm-test-run-homepage-dashboard> machine # [   17.847366] systemd[1]: Started Rule-based Manager for Device Events and Files.
vm-test-run-homepage-dashboard> machine # [   17.882523] systemd[1]: Finished Flush Journal to Persistent Storage.
vm-test-run-homepage-dashboard> machine # [   17.906792] systemd[1]: Starting Create System Files and Directories...
vm-test-run-homepage-dashboard> machine # [   18.267826] systemd[1]: Finished Coldplug All udev Devices.
vm-test-run-homepage-dashboard> machine # [   18.765543] 516770b92klbp4hjc9n4729s2vfzr452-mount-pstore.sh[386]: Persistent Storage backend was not registered in time.
vm-test-run-homepage-dashboard> machine # [   18.784556] systemd[1]: Finished mount-pstore.service.
vm-test-run-homepage-dashboard> machine # [   18.786946] systemd[1]: Platform Persistent Storage Archival was skipped because of an unmet condition check (ConditionDirectoryNotEmpty=/sys/fs/pstore).
vm-test-run-homepage-dashboard> machine # [   18.856256] systemd[1]: Finished Create System Files and Directories.
vm-test-run-homepage-dashboard> machine # [   18.884283] systemd[1]: Starting Rebuild Journal Catalog...
vm-test-run-homepage-dashboard> machine # [   18.917255] systemd[1]: Starting Record System Boot/Shutdown in UTMP...
vm-test-run-homepage-dashboard> machine # [   19.404798] systemd[1]: Finished Record System Boot/Shutdown in UTMP.
vm-test-run-homepage-dashboard> machine # [   19.743700] systemd[1]: Finished Rebuild Journal Catalog.
vm-test-run-homepage-dashboard> machine # [   19.767258] systemd[1]: Starting Update is Completed...
vm-test-run-homepage-dashboard> machine # [   20.063862] systemd[1]: Finished Update is Completed.
vm-test-run-homepage-dashboard> machine # [   20.696860] systemd[1]: suid-sgid-wrappers.service: Deactivated successfully.
vm-test-run-homepage-dashboard> machine # [   20.703697] systemd[1]: Finished Create SUID/SGID Wrappers.
vm-test-run-homepage-dashboard> machine # [   20.709498] systemd[1]: Reached target System Initialization.
vm-test-run-homepage-dashboard> machine # [   20.716656] systemd[1]: Started Discard unused filesystem blocks once a week.
vm-test-run-homepage-dashboard> machine # [   20.723745] systemd[1]: Started Daily Cleanup of Temporary Directories.
vm-test-run-homepage-dashboard> machine # [   20.729630] systemd[1]: Reached target Timer Units.
vm-test-run-homepage-dashboard> machine # [   20.735375] systemd[1]: Listening on D-Bus System Message Bus Socket.
vm-test-run-homepage-dashboard> machine # [   20.739471] systemd[1]: Listening on Nix Daemon Socket.
vm-test-run-homepage-dashboard> machine # [   20.742432] systemd[1]: Listening on Hostname Service Socket.
vm-test-run-homepage-dashboard> machine # [   20.747736] systemd[1]: Reached target Socket Units.
vm-test-run-homepage-dashboard> machine # [   20.755546] systemd[1]: Reached target Basic System.
vm-test-run-homepage-dashboard> machine # [   20.761233] systemd[1]: Starting Name Service Cache Daemon (nsncd)...
vm-test-run-homepage-dashboard> machine # [   20.771223] systemd[1]: Started Reset console on configuration changes.
vm-test-run-homepage-dashboard> machine # [   20.793393] systemd[1]: Starting resolvconf update...
vm-test-run-homepage-dashboard> machine # [   20.826618] systemd[1]: Starting D-Bus System Message Bus...
vm-test-run-homepage-dashboard> machine # [   21.107528] systemd[1]: Found device /dev/hvc0.
vm-test-run-homepage-dashboard> machine # [   21.609236] systemd[1]: Started Name Service Cache Daemon (nsncd).
vm-test-run-homepage-dashboard> machine # [   21.613878] systemd[1]: Reached target Host and Network Name Lookups.
vm-test-run-homepage-dashboard> machine # [   21.627983] systemd[1]: Reached target User and Group Name Lookups.
vm-test-run-homepage-dashboard> machine # [   21.665427] nsncd[607]: Aug 05 13:22:53.429 INFO started, config: Config { ignored_request_types: {}, worker_count: 8, handoff_timeout: 10s }, path: "/var/run/nscd/socket"
vm-test-run-homepage-dashboard> machine # [   21.680969] systemd[1]: Starting User Login Management...
vm-test-run-homepage-dashboard> machine # [   21.800875] dbus-daemon[611]: dbus[611]: Unknown username "systemd-timesync" in message bus configuration file
vm-test-run-homepage-dashboard> machine # [   22.057747] systemd[1]: Started D-Bus System Message Bus.
vm-test-run-homepage-dashboard> machine # [   22.121649] systemd[1]: Found device /dev/ttyS0.
vm-test-run-homepage-dashboard> machine # [   22.139615] systemd[1]: Started backdoor.service.
vm-test-run-homepage-dashboard> machine # connecting to host...
vm-test-run-homepage-dashboard> machine # [   22.922325] (udev-worker)[536]: eth1: Config file /etc/systemd/network/40-eth1.link is applied to device based on potentially unpredictable interface name.
vm-test-run-homepage-dashboard> machine # [   22.948002] (udev-worker)[485]: Network interface NamePolicy= disabled on kernel command line.
vm-test-run-homepage-dashboard> machine # [   22.960554] (udev-worker)[536]: Network interface NamePolicy= disabled on kernel command line.
vm-test-run-homepage-dashboard> machine # [   22.960973] systemd[1]: Stopped target Host and Network Name Lookups.
vm-test-run-homepage-dashboard> machine # [   22.976825] systemd[1]: Stopping Host and Network Name Lookups...
vm-test-run-homepage-dashboard> machine # [   22.980981] systemd[1]: Stopped target User and Group Name Lookups.
vm-test-run-homepage-dashboard> machine # [   22.998873] systemd[1]: Stopping User and Group Name Lookups...
vm-test-run-homepage-dashboard> machine # [   22.999678] systemd[1]: Stopping Name Service Cache Daemon (nsncd)...
vm-test-run-homepage-dashboard> machine # [   23.027483] systemd[1]: nscd.service: Deactivated successfully.
vm-test-run-homepage-dashboard> machine # [   23.036369] systemd[1]: Stopped Name Service Cache Daemon (nsncd).
vm-test-run-homepage-dashboard> machine # [   23.113584] systemd[1]: Starting Name Service Cache Daemon (nsncd)...
vm-test-run-homepage-dashboard> machine: Guest shell says: b'Spawning backdoor root shell...\n'
vm-test-run-homepage-dashboard> machine: connected to guest root shell
vm-test-run-homepage-dashboard> machine: (connecting took 24.19 seconds)
vm-test-run-homepage-dashboard> machine: (finished: waiting for the VM to finish booting, in 24.25 seconds)
vm-test-run-homepage-dashboard> machine # [   23.396984] systemd-logind[626]: New seat seat0.
vm-test-run-homepage-dashboard> machine # [   23.440247] systemd[1]: Started User Login Management.
vm-test-run-homepage-dashboard> machine # [   23.724383] nsncd[693]: Aug 05 13:22:55.550 INFO started, config: Config { ignored_request_types: {}, worker_count: 8, handoff_timeout: 10s }, path: "/var/run/nscd/socket"
vm-test-run-homepage-dashboard> machine # [   23.727874] systemd[1]: Started Name Service Cache Daemon (nsncd).
vm-test-run-homepage-dashboard> machine # [   23.735967] systemd[1]: Reached target Host and Network Name Lookups.
vm-test-run-homepage-dashboard> machine # [   23.736583] systemd[1]: Reached target User and Group Name Lookups.
vm-test-run-homepage-dashboard> machine # [   23.934482] systemd[1]: Finished resolvconf update.
vm-test-run-homepage-dashboard> machine # [   23.978595] systemd[1]: Starting DHCP Client...
vm-test-run-homepage-dashboard> machine # [   24.521348] systemd[1]: Finished Firewall.
vm-test-run-homepage-dashboard> machine # [   24.525187] systemd[1]: Reached target Preparation for Network.
vm-test-run-homepage-dashboard> machine # [   24.976251] systemd[1]: Found device Virtio network device.
vm-test-run-homepage-dashboard> machine # [   25.005000] systemd[1]: Starting Address configuration of eth1...
vm-test-run-homepage-dashboard> machine # [   25.402923] dhcpcd[750]: dhcpcd-10.2.4 starting
vm-test-run-homepage-dashboard> machine # [   25.469862] network-addresses-eth1-start[754]: adding address 192.168.1.1/24... done
vm-test-run-homepage-dashboard> machine # [   25.489705] dhcpcd[762]: dev: loaded udev
vm-test-run-homepage-dashboard> machine # [   25.541859] network-addresses-eth1-start[754]: adding address 2001:db8:1::1/64... done
vm-test-run-homepage-dashboard> machine # [   25.619946] 8021q: 802.1Q VLAN Support v1.8
vm-test-run-homepage-dashboard> machine # [   25.621357] 8021q: adding VLAN 0 to HW filter on device eth1
vm-test-run-homepage-dashboard> machine # [   25.682656] systemd[1]: Finished Address configuration of eth1.
vm-test-run-homepage-dashboard> machine # [   25.720276] systemd[1]: Starting Networking Setup...
vm-test-run-homepage-dashboard> machine # [   26.205617] cfg80211: Loading compiled-in X.509 certificates for regulatory database
vm-test-run-homepage-dashboard> machine # [   26.286353] Loaded X.509 cert 'sforshee: 00b28ddf47aef9cea7'
vm-test-run-homepage-dashboard> machine # [   26.286922] Loaded X.509 cert 'wens: 61c038651aabdcf94bd0ac7ff06c7248db18c600'
vm-test-run-homepage-dashboard> machine # [   26.294848] platform regulatory.0: Direct firmware load for regulatory.db failed with error -2
vm-test-run-homepage-dashboard> machine # [   26.296431] cfg80211: failed to load regulatory.db
vm-test-run-homepage-dashboard> machine # [   26.799610] dhcpcd[788]: /nix/store/hhzrfx2cjw9f04fl3r71n9jdl7qvggqi-openresolv-3.16.5/sbin/.resolvconf-wrapped: line 1229: kill: (775) - Operation not permitted
vm-test-run-homepage-dashboard> machine # [   26.802666] dhcpcd[788]: clearing stale lock pid 775
vm-test-run-homepage-dashboard> machine # [   27.080435] 8021q: adding VLAN 0 to HW filter on device eth0
vm-test-run-homepage-dashboard> machine # [   27.061254] dhcpcd[762]: eth0: waiting for carrier
vm-test-run-homepage-dashboard> machine # [   27.067303] dhcpcd[762]: libudev: received NULL device
vm-test-run-homepage-dashboard> machine # [   27.067938] dhcpcd[762]: libudev: received NULL device
vm-test-run-homepage-dashboard> machine # [   27.069699] dhcpcd[762]: eth0: carrier acquired
vm-test-run-homepage-dashboard> machine # [   27.149789] dhcpcd[762]: DUID 00:01:00:01:30:24:c2:32:52:54:00:12:34:56
vm-test-run-homepage-dashboard> machine # [   27.154569] dhcpcd[762]: eth0: IAID 00:12:34:56
vm-test-run-homepage-dashboard> machine # [   27.156573] dhcpcd[762]: eth0: adding address fe80::5054:ff:fe12:3456
vm-test-run-homepage-dashboard> machine # [   27.187234] mousedev: PS/2 mouse device common for all mice
vm-test-run-homepage-dashboard> machine # [   27.220935] input: Power Button as /devices/LNXSYSTM:00/LNXPWRBN:00/input/input3
vm-test-run-homepage-dashboard> machine # [   27.268603] ACPI: button: Power Button [PWRF]
vm-test-run-homepage-dashboard> machine # [   27.316914] systemd[1]: Finished Networking Setup.
vm-test-run-homepage-dashboard> machine # [   27.324728] systemd[1]: Reached target Network.
vm-test-run-homepage-dashboard> machine # [   27.354714] systemd[1]: Starting Homepage Dashboard...
vm-test-run-homepage-dashboard> machine # [   27.379168] systemd[1]: Starting Permit User Sessions...
vm-test-run-homepage-dashboard> machine # [   27.389422] dhcpcd[762]: eth0: soliciting a DHCP lease
vm-test-run-homepage-dashboard> machine # [   27.472702] NET: Registered PF_PACKET protocol family
vm-test-run-homepage-dashboard> machine # [   27.477326] dhcpcd[762]: eth0: offered 10.0.2.15 from 10.0.2.2
vm-test-run-homepage-dashboard> machine # [   27.489995] dhcpcd[762]: eth0: probing address 10.0.2.15/24
vm-test-run-homepage-dashboard> machine # [   27.680670] systemd[1]: Finished Permit User Sessions.
vm-test-run-homepage-dashboard> machine # [   27.714844] systemd[1]: Started Getty on tty1.
vm-test-run-homepage-dashboard> machine # [   27.718797] systemd[1]: Reached target Login Prompts.
vm-test-run-homepage-dashboard> machine # [   27.988419] rtc_cmos 00:05: RTC can wake from S4
vm-test-run-homepage-dashboard> machine # [   28.052608] rtc_cmos 00:05: registered as rtc0
vm-test-run-homepage-dashboard> machine # [   28.053278] rtc_cmos 00:05: setting system clock to 2025-08-05T13:22:59 UTC (1754400179)
vm-test-run-homepage-dashboard> machine # [   28.108301] systemd-journald[380]: Time jumped backwards, rotating.
vm-test-run-homepage-dashboard> machine # [   28.110646] rtc_cmos 00:05: alarms up to one day, y3k, 242 bytes nvram, hpet irqs
vm-test-run-homepage-dashboard> machine # [   28.173935] parport_pc 00:03: reported by Plug and Play ACPI
vm-test-run-homepage-dashboard> machine # [   28.208069] Floppy drive(s): fd0 is 2.88M AMI BIOS
vm-test-run-homepage-dashboard> machine # [   28.211545] parport0: PC-style at 0x378, irq 7 [PCSPP(,...)]
vm-test-run-homepage-dashboard> machine # [   28.260465] FDC 0 is a S82078B
vm-test-run-homepage-dashboard> machine # [   28.470310] systemd[1]: Started Homepage Dashboard.
vm-test-run-homepage-dashboard> machine # [   28.727656] piix4_smbus 0000:00:01.3: SMBus Host Controller at 0x700, revision 0
vm-test-run-homepage-dashboard> machine # [   28.749194] i2c i2c-0: Memory type 0x07 not supported yet, not instantiating SPD
vm-test-run-homepage-dashboard> machine # [   28.864585] input: QEMU Virtio Keyboard as /devices/pci0000:00/0000:00:0a.0/virtio7/input/input4
vm-test-run-homepage-dashboard> machine # [   29.052391] bochs-drm 0000:00:02.0: vgaarb: deactivate vga console
vm-test-run-homepage-dashboard> machine # [   29.078242] Console: switching to colour dummy device 80x25
vm-test-run-homepage-dashboard> machine # [   29.115586] [drm] Found bochs VGA, ID 0xb0c5.
vm-test-run-homepage-dashboard> machine # [   29.115738] [drm] Framebuffer size 16384 kB @ 0xfd000000, mmio @ 0xfebd0000.
vm-test-run-homepage-dashboard> machine # [   29.193456] [drm] Found EDID data blob.
vm-test-run-homepage-dashboard> machine # [   29.274109] [drm] Initialized bochs-drm 1.0.0 for 0000:00:02.0 on minor 0
vm-test-run-homepage-dashboard> machine # [   29.401112] cryptd: max_cpu_qlen set to 1000
vm-test-run-homepage-dashboard> machine: (finished: waiting for unit homepage-dashboard.service, in 30.93 seconds)
vm-test-run-homepage-dashboard> machine: waiting for TCP port 8082 on localhost
vm-test-run-homepage-dashboard> machine # [   29.497536] fbcon: bochs-drmdrmfb (fb0) is primary device
vm-test-run-homepage-dashboard> machine # [   29.569992] input: ImExPS/2 Generic Explorer Mouse as /devices/platform/i8042/serio1/input/input5
vm-test-run-homepage-dashboard> machine # [   29.814950] Console: switching to colour frame buffer device 160x50
vm-test-run-homepage-dashboard> machine # [   29.968904] AES CTR mode by8 optimization enabled
vm-test-run-homepage-dashboard> machine # [   29.996260] bochs-drm 0000:00:02.0: [drm] fb0: bochs-drmdrmfb frame buffer device
vm-test-run-homepage-dashboard> machine # [   30.002221] dhcpcd[762]: eth0: soliciting an IPv6 router
vm-test-run-homepage-dashboard> machine # [   30.021848] dhcpcd[762]: eth0: Router Advertisement from fe80::2
vm-test-run-homepage-dashboard> machine # [   30.029475] dhcpcd[762]: eth0: adding address fec0::5054:ff:fe12:3456/64
vm-test-run-homepage-dashboard> machine # [   30.040531] dhcpcd[762]: eth0: adding route to fec0::/64
vm-test-run-homepage-dashboard> machine # [   30.051243] dhcpcd[762]: eth0: adding default route via fe80::2
vm-test-run-homepage-dashboard> machine # [   30.672826] systemd[1]: Listening on Load/Save RF Kill Switch Status /dev/rfkill Watch.
vm-test-run-homepage-dashboard> machine # [   30.989146] systemd[1]: Starting Virtual Console Setup...
vm-test-run-homepage-dashboard> machine # [   31.265550] systemd-logind[626]: Watching system buttons on /dev/input/event0 (AT Translated Set 2 keyboard)
vm-test-run-homepage-dashboard> machine # [   31.448175] systemd-logind[626]: Watching system buttons on /dev/input/event2 (Power Button)
vm-test-run-homepage-dashboard> machine # [   31.921124] ppdev: user-space parallel port driver
vm-test-run-homepage-dashboard> machine # [   32.536574] dhcpcd[762]: eth0: leased 10.0.2.15 for 86400 seconds
vm-test-run-homepage-dashboard> machine # [   32.544465] dhcpcd[762]: eth0: adding route to 10.0.2.0/24
vm-test-run-homepage-dashboard> machine # [   32.554396] dhcpcd[762]: eth0: adding default route via 10.0.2.2
vm-test-run-homepage-dashboard> machine # [   32.855341] systemd-logind[626]: Watching system buttons on /dev/input/event3 (QEMU Virtio Keyboard)
vm-test-run-homepage-dashboard> machine # [   33.667688] systemd[1]: Finished Virtual Console Setup.
vm-test-run-homepage-dashboard> machine # [   33.821718] systemd[1]: systemd-vconsole-setup.service: Deactivated successfully.
vm-test-run-homepage-dashboard> machine # [   33.829987] systemd[1]: Stopped Virtual Console Setup.
vm-test-run-homepage-dashboard> machine # [   33.831789] systemd[1]: Stopping Virtual Console Setup...
vm-test-run-homepage-dashboard> machine # [   33.858967] systemd[1]: Starting Virtual Console Setup...
vm-test-run-homepage-dashboard> machine # [   34.099553] systemd[1]: systemd-vconsole-setup.service: Deactivated successfully.
vm-test-run-homepage-dashboard> machine # [   34.109887] systemd[1]: Stopped Virtual Console Setup.
vm-test-run-homepage-dashboard> machine # [   34.135369] systemd[1]: Starting Virtual Console Setup...
vm-test-run-homepage-dashboard> machine # [   34.895338] systemd[1]: Started DHCP Client.
vm-test-run-homepage-dashboard> machine # [   34.903299] systemd[1]: Reached target Multi-User System.
vm-test-run-homepage-dashboard> machine # [   35.226173] kvm_amd: Nested Virtualization enabled
vm-test-run-homepage-dashboard> machine # [   35.226416] kvm_amd: Nested Paging enabled
vm-test-run-homepage-dashboard> machine # [   35.229684] kvm_amd: Virtual GIF supported
vm-test-run-homepage-dashboard> machine # [   35.229833] kvm_amd: PMU virtualization is disabled
vm-test-run-homepage-dashboard> machine # [   36.543263] systemd[1]: Finished Virtual Console Setup.
vm-test-run-homepage-dashboard> machine # [   36.576562] systemd[1]: Startup finished in 9.613s (kernel) + 26.898s (userspace) = 36.511s.
vm-test-run-homepage-dashboard> machine # [   39.631599] homepage[849]:    ▲ Next.js 15.4.5
vm-test-run-homepage-dashboard> machine # [   39.640562] homepage[849]:    - Local:        http://localhost:8082
vm-test-run-homepage-dashboard> machine # [   39.641158] homepage[849]:    - Network:      http://0.0.0.0:8082
vm-test-run-homepage-dashboard> machine # [   39.641480] homepage[849]:  ✓ Starting...
vm-test-run-homepage-dashboard> machine # Connection to localhost (127.0.0.1) 8082 port [tcp/us-cli] succeeded!
vm-test-run-homepage-dashboard> machine: (finished: waiting for TCP port 8082 on localhost, in 10.22 seconds)
vm-test-run-homepage-dashboard> machine: must succeed: curl --fail http://localhost:8082/
vm-test-run-homepage-dashboard> machine #   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
vm-test-run-homepage-dashboard> machine #                                  Dload  Upload   Total   Spent    Left  Speed
vm-test-run-homepage-dashboard> machine #   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0  0     0    0     0    0     0      0      0 --:--:--  0:00:01 --:--:--     0  0     0    0     0    0     0      0      0 --:--:--  0:00:02 --:--:--     0[   42.765442] homepage[849]:  ✓ Ready in 3.3s
vm-test-run-homepage-dashboard> machine #   0     0    0     0    0     0      0      0 --:--:--  0:00:03 --:--:--     0  0     0    0     0    0     0      0      0 --:--:--  0:00:04 --:--:--     0  0     0    0     0    0     0      0      0 --:--:--  0:00:05 --:--:--     0  0     0    0     0    0     0      0      0 --:--:--  0:00:06 --:--:--     0  0     0    0     0    0     0      0      0 --:--:--  0:00:07 --:--:--     0  0     0    0     0    0     0      0      0 --:--:--  0:00:08 --:--:--     0  0     0    0     0    0     0      0      0 --:--:--  0:00:09 --:--:--     0  0     0    0     0    0     0      0      0 --:--:--  0:00:10 --:--:--     0  0     0    0     0    0     0      0      0 --:--:--  0:00:11 --:--:--     0100 44802  100 44802    0     0   3749      0  0:00:11  0:00:11 --:--:--  9512100 44802  100 44802    0     0   3747      0  0:00:11  0:00:11 --:--:-- 12069
vm-test-run-homepage-dashboard> machine: (finished: must succeed: curl --fail http://localhost:8082/, in 12.29 seconds)
vm-test-run-homepage-dashboard> machine: must succeed: test -d /etc/homepage-dashboard
vm-test-run-homepage-dashboard> machine: (finished: must succeed: test -d /etc/homepage-dashboard, in 0.12 seconds)
vm-test-run-homepage-dashboard> machine: must succeed: curl --fail http://localhost:8082/site.webmanifest?v=4
vm-test-run-homepage-dashboard> machine #   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
vm-test-run-homepage-dashboard> machine #                                  Dload  Upload   Total   Spent    Left  Speed
vm-test-run-homepage-dashboard> machine #   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0  0     0    0     0    0     0      0      0 --:--:--  0:00:01 --:--:--     0  0     0    0     0    0     0      0      0 --:--:--  0:00:02 --:--:--     0100   329    0   329    0     0    134      0 --:--:--  0:00:02 --:--:--   134100   329    0   329    0     0    134      0 --:--:--  0:00:02 --:--:--   134
vm-test-run-homepage-dashboard> machine: (finished: must succeed: curl --fail http://localhost:8082/site.webmanifest?v=4, in 2.66 seconds)
vm-test-run-homepage-dashboard> machine: must succeed: curl --fail http://127.0.0.1:8082/api/bookmarks
vm-test-run-homepage-dashboard> machine #   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
vm-test-run-homepage-dashboard> machine #                                  Dload  Upload   Total   Spent    Left  Speed
vm-test-run-homepage-dashboard> machine #   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0100   109  100   109    0     0    126      0 --:--:-- --:--:-- --:--:--   126100   109  100   109    0     0    126      0 --:--:-- --:--:-- --:--:--   126
vm-test-run-homepage-dashboard> machine: (finished: must succeed: curl --fail http://127.0.0.1:8082/api/bookmarks, in 1.07 seconds)
vm-test-run-homepage-dashboard> (finished: run the VM test script, in 57.29 seconds)
vm-test-run-homepage-dashboard> test script finished in 57.50s
vm-test-run-homepage-dashboard> cleanup
vm-test-run-homepage-dashboard> kill machine (pid 9)
vm-test-run-homepage-dashboard> qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5/bin/python3.13)
vm-test-run-homepage-dashboard> kill vlan (pid 7)
vm-test-run-homepage-dashboard> (finished: cleanup, in 0.00 seconds)
</pre>
