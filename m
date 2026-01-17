From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mediawiki: Fix support for SQLite (#266761)
Date: Sat, 17 Jan 2026 09:15:29 +0000
Message-ID: <480468.c3762936869@nixpkgs.nixlore.dev>
In-Reply-To: <480468@nixpkgs.nixlore.dev>
References: <480468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480468#issuecomment-3762936869
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dpk Sure, sorry for not posting it right away:
```console
Machine state will be reset. To keep it, pass --keep-vm-state
start all VLans
start vlan
running vlan (pid 7; ctl /build/vde1.ctl)
(finished: start all VLans, in 0.00 seconds)
Test will time out and terminate in 3600 seconds
run the VM test script
additionally exposed symbols:
    machine,
    vlan1,
    start_all, test_script, machines, vlans, driver, log, os, create_machine, subtest, run_tests, join_all, retry, serial_stdout_off, serial_stdout_on, polling_condition, Machine, t, debug
start all VMs
machine: starting vm
mke2fs 1.47.3 (8-Jul-2025)
machine # Disk image does not exist, creating the virtualisation disk image...
machine # Formatting '/build/vm-state-machine/tmp.dXQzNyKdOh', fmt=raw size=1073741824
machine: QEMU running (pid 9)
machine # Discarding device blocks:      0/262144 done
machine # Creating filesystem with 262144 4k blocks and 65536 inodes
machine # Filesystem UUID: b55477b0-3b4d-4be9-8529-9cc116ef52cd
machine # Superblock backups stored on blocks:
machine # 	32768, 98304, 163840, 229376
machine # 
machine # Allocating group tables: 0/8   done
machine # Writing inode tables: 0/8   done
machine # Creating journal (8192 blocks): done
machine # Writing superblocks and filesystem accounting information: 0/8   done
machine # 
machine # Virtualisation disk image created.
(finished: start all VMs, in 0.13 seconds)
machine: waiting for unit phpfpm-mediawiki.service
machine: waiting for the VM to finish booting
machine # c[?7l[2JSeaBIOS (version rel-1.17.0-0-gb52ca86e094d-prebuilt.qemu.org)
machine # 
machine # 
machine # iPXE (http://ipxe.org) 00:03.0 CA00 PCI2.10 PnP PMM+3EFD1920+3EF31920 CA00
machine # Press Ctrl-B to configure iPXE (PCI 00:03.0)...
machine # 
machine # 
machine # 
machine # 
machine # iPXE (http://ipxe.org) 00:09.0 CB00 PCI2.10 PnP PMM 3EFD1920 3EF31920 CB00
machine # Press Ctrl-B to configure iPXE (PCI 00:09.0)...
machine # 
machine # 
machine # Booting from ROM...
machine # Probing EDD (edd=off to disable)... ok
machine # [    0.000000] Linux version 6.12.65 (nixbld@localhost) (gcc (GCC) 15.2.0, GNU ld (GNU Binutils) 2.44) #1-NixOS SMP PREEMPT_DYNAMIC Sun Jan 11 14:25:22 UTC 2026
machine # [    0.000000] Command line: console=ttyS0 console=tty0 panic=1 boot.panic_on_fail clocksource=acpi_pm loglevel=7 net.ifnames=0 lsm=landlock,yama,bpf init=/nix/store/fr5csi6fm44x4r08qcj2xq3p723xcfgg-nixos-system-machine-test/init regInfo=/nix/store/49dmi26xadv0qfd72d9vhf4azqzr6w65-closure-info/registration console=ttyS0,115200n8 console=tty0
machine # [    0.000000] BIOS-provided physical RAM map:
machine # [    0.000000] BIOS-e820: [mem 0x0000000000000000-0x000000000009fbff] usable
machine # [    0.000000] BIOS-e820: [mem 0x000000000009fc00-0x000000000009ffff] reserved
machine # [    0.000000] BIOS-e820: [mem 0x00000000000f0000-0x00000000000fffff] reserved
machine # [    0.000000] BIOS-e820: [mem 0x0000000000100000-0x000000003ffdafff] usable
machine # [    0.000000] BIOS-e820: [mem 0x000000003ffdb000-0x000000003fffffff] reserved
machine # [    0.000000] BIOS-e820: [mem 0x00000000feffc000-0x00000000feffffff] reserved
machine # [    0.000000] BIOS-e820: [mem 0x00000000fffc0000-0x00000000ffffffff] reserved
machine # [    0.000000] BIOS-e820: [mem 0x000000fd00000000-0x000000ffffffffff] reserved
machine # [    0.000000] NX (Execute Disable) protection: active
machine # [    0.000000] APIC: Static calls initialized
machine # [    0.000000] SMBIOS 2.8 present.
machine # [    0.000000] DMI: QEMU Standard PC (i440FX + PIIX, 1996), BIOS rel-1.17.0-0-gb52ca86e094d-prebuilt.qemu.org 04/01/2014
machine # [    0.000000] DMI: Memory slots populated: 1/1
machine # [    0.000000] Hypervisor detected: KVM
machine # [    0.000000] last_pfn = 0x3ffdb max_arch_pfn = 0x400000000
machine # [    0.000000] kvm-clock: Using msrs 4b564d01 and 4b564d00
machine # [    0.000000] kvm-clock: using sched offset of 1302767795 cycles
machine # [    0.000002] clocksource: kvm-clock: mask: 0xffffffffffffffff max_cycles: 0x1cd42e4dffb, max_idle_ns: 881590591483 ns
machine # [    0.000004] tsc: Detected 4199.976 MHz processor
machine # [    0.000632] last_pfn = 0x3ffdb max_arch_pfn = 0x400000000
machine # [    0.000935] MTRR map: 4 entries (3 fixed + 1 variable; max 19), built from 8 variable MTRRs
machine # [    0.000946] x86/PAT: Configuration [0-7]: WB  WC  UC- UC  WB  WP  UC- WT
machine # [    0.003035] found SMP MP-table at [mem 0x000f5470-0x000f547f]
machine # [    0.003046] Using GB pages for direct mapping
machine # [    0.003106] RAMDISK: [mem 0x3f3be000-0x3ffcffff]
machine # [    0.003133] ACPI: Early table checksum verification disabled
machine # [    0.003135] ACPI: RSDP 0x00000000000F5290 000014 (v00 BOCHS )
machine # [    0.003137] ACPI: RSDT 0x000000003FFE23D9 000034 (v01 BOCHS  BXPC     00000001 BXPC 00000001)
machine # [    0.003140] ACPI: FACP 0x000000003FFE228D 000074 (v01 BOCHS  BXPC     00000001 BXPC 00000001)
machine # [    0.003143] ACPI: DSDT 0x000000003FFE0040 00224D (v01 BOCHS  BXPC     00000001 BXPC 00000001)
machine # [    0.003144] ACPI: FACS 0x000000003FFE0000 000040
machine # [    0.003145] ACPI: APIC 0x000000003FFE2301 000078 (v03 BOCHS  BXPC     00000001 BXPC 00000001)
machine # [    0.003147] ACPI: HPET 0x000000003FFE2379 000038 (v01 BOCHS  BXPC     00000001 BXPC 00000001)
machine # [    0.003148] ACPI: WAET 0x000000003FFE23B1 000028 (v01 BOCHS  BXPC     00000001 BXPC 00000001)
machine # [    0.003149] ACPI: Reserving FACP table memory at [mem 0x3ffe228d-0x3ffe2300]
machine # [    0.003150] ACPI: Reserving DSDT table memory at [mem 0x3ffe0040-0x3ffe228c]
machine # [    0.003150] ACPI: Reserving FACS table memory at [mem 0x3ffe0000-0x3ffe003f]
machine # [    0.003151] ACPI: Reserving APIC table memory at [mem 0x3ffe2301-0x3ffe2378]
machine # [    0.003151] ACPI: Reserving HPET table memory at [mem 0x3ffe2379-0x3ffe23b0]
machine # [    0.003152] ACPI: Reserving WAET table memory at [mem 0x3ffe23b1-0x3ffe23d8]
machine # [    0.004340] No NUMA configuration found
machine # [    0.004341] Faking a node at [mem 0x0000000000000000-0x000000003ffdafff]
machine # [    0.004344] NODE_DATA(0) allocated [mem 0x3ffd58c0-0x3ffdadff]
machine # [    0.004508] Zone ranges:
machine # [    0.004509]   DMA      [mem 0x0000000000001000-0x0000000000ffffff]
machine # [    0.004510]   DMA32    [mem 0x0000000001000000-0x000000003ffdafff]
machine # [    0.004511]   Normal   empty
machine # [    0.004511]   Device   empty
machine # [    0.004512] Movable zone start for each node
machine # [    0.004512] Early memory node ranges
machine # [    0.004512]   node   0: [mem 0x0000000000001000-0x000000000009efff]
machine # [    0.004513]   node   0: [mem 0x0000000000100000-0x000000003ffdafff]
machine # [    0.004514] Initmem setup node 0 [mem 0x0000000000001000-0x000000003ffdafff]
machine # [    0.005586] On node 0, zone DMA: 1 pages in unavailable ranges
machine # [    0.006814] On node 0, zone DMA: 97 pages in unavailable ranges
machine # [    0.153077] On node 0, zone DMA32: 37 pages in unavailable ranges
machine # [    0.155363] ACPI: PM-Timer IO Port: 0x608
machine # [    0.155400] ACPI: LAPIC_NMI (acpi_id[0xff] dfl dfl lint[0x1])
machine # [    0.155523] IOAPIC[0]: apic_id 0, version 17, address 0xfec00000, GSI 0-23
machine # [    0.155525] ACPI: INT_SRC_OVR (bus 0 bus_irq 0 global_irq 2 dfl dfl)
machine # [    0.155527] ACPI: INT_SRC_OVR (bus 0 bus_irq 5 global_irq 5 high level)
machine # [    0.155527] ACPI: INT_SRC_OVR (bus 0 bus_irq 9 global_irq 9 high level)
machine # [    0.155528] ACPI: INT_SRC_OVR (bus 0 bus_irq 10 global_irq 10 high level)
machine # [    0.155529] ACPI: INT_SRC_OVR (bus 0 bus_irq 11 global_irq 11 high level)
machine # [    0.155530] ACPI: Using ACPI (MADT) for SMP configuration information
machine # [    0.155531] ACPI: HPET id: 0x8086a201 base: 0xfed00000
machine # [    0.155534] TSC deadline timer available
machine # [    0.155538] CPU topo: Max. logical packages:   1
machine # [    0.155538] CPU topo: Max. logical dies:       1
machine # [    0.155539] CPU topo: Max. dies per package:   1
machine # [    0.155541] CPU topo: Max. threads per core:   1
machine # [    0.155542] CPU topo: Num. cores per package:     1
machine # [    0.155542] CPU topo: Num. threads per package:   1
machine # [    0.155542] CPU topo: Allowing 1 present CPUs plus 0 hotplug CPUs
machine # [    0.155584] kvm-guest: APIC: eoi() replaced with kvm_guest_apic_eoi_write()
machine # [    0.155664] PM: hibernation: Registered nosave memory: [mem 0x00000000-0x00000fff]
machine # [    0.155665] PM: hibernation: Registered nosave memory: [mem 0x0009f000-0x000fffff]
machine # [    0.155666] [mem 0x40000000-0xfeffbfff] available for PCI devices
machine # [    0.155667] Booting paravirtualized kernel on KVM
machine # [    0.155669] clocksource: refined-jiffies: mask: 0xffffffff max_cycles: 0xffffffff, max_idle_ns: 1910969940391419 ns
machine # [    0.158912] setup_percpu: NR_CPUS:384 nr_cpumask_bits:1 nr_cpu_ids:1 nr_node_ids:1
machine # [    0.177030] percpu: Embedded 116 pages/cpu s294912 r65536 d114688 u2097152
machine # [    0.177216] kvm-guest: PV spinlocks disabled, single CPU
machine # [    0.177218] Kernel command line: console=ttyS0 console=tty0 panic=1 boot.panic_on_fail clocksource=acpi_pm loglevel=7 net.ifnames=0 lsm=landlock,yama,bpf init=/nix/store/fr5csi6fm44x4r08qcj2xq3p723xcfgg-nixos-system-machine-test/init regInfo=/nix/store/49dmi26xadv0qfd72d9vhf4azqzr6w65-closure-info/registration console=ttyS0,115200n8 console=tty0
machine # [    0.177280] Unknown kernel command line parameters "regInfo=/nix/store/49dmi26xadv0qfd72d9vhf4azqzr6w65-closure-info/registration", will be passed to user space.
machine # [    0.177491] random: crng init done
machine # [    0.184072] Dentry cache hash table entries: 131072 (order: 8, 1048576 bytes, linear)
machine # [    0.188835] Inode-cache hash table entries: 65536 (order: 7, 524288 bytes, linear)
machine # [    0.188921] Fallback order for Node 0: 0
machine # [    0.188923] Built 1 zonelists, mobility grouping on.  Total pages: 262009
machine # [    0.188924] Policy zone: DMA32
machine # [    0.191040] mem auto-init: stack:all(zero), heap alloc:on, heap free:off
machine # [    0.197226] SLUB: HWalign=64, Order=0-3, MinObjects=0, CPUs=1, Nodes=1
machine # [    0.214512] allocated 2097152 bytes of page_ext
machine # [    0.215082] ftrace: allocating 46324 entries in 181 pages
machine # [    0.228613] ftrace: allocated 181 pages with 5 groups
machine # [    0.232686] Dynamic Preempt: voluntary
machine # [    0.234767] rcu: Preemptible hierarchical RCU implementation.
machine # [    0.234768] rcu: 	RCU event tracing is enabled.
machine # [    0.234769] rcu: 	RCU restricting CPUs from NR_CPUS=384 to nr_cpu_ids=1.
machine # [    0.234770] 	Trampoline variant of Tasks RCU enabled.
machine # [    0.234770] 	Rude variant of Tasks RCU enabled.
machine # [    0.234770] 	Tracing variant of Tasks RCU enabled.
machine # [    0.234771] rcu: RCU calculated value of scheduler-enlistment delay is 100 jiffies.
machine # [    0.234772] rcu: Adjusting geometry for rcu_fanout_leaf=16, nr_cpu_ids=1
machine # [    0.234775] RCU Tasks: Setting shift to 0 and lim to 1 rcu_task_cb_adjust=1 rcu_task_cpu_ids=1.
machine # [    0.234776] RCU Tasks Rude: Setting shift to 0 and lim to 1 rcu_task_cb_adjust=1 rcu_task_cpu_ids=1.
machine # [    0.234776] RCU Tasks Trace: Setting shift to 0 and lim to 1 rcu_task_cb_adjust=1 rcu_task_cpu_ids=1.
machine # [    0.243655] NR_IRQS: 24832, nr_irqs: 256, preallocated irqs: 16
machine # [    0.244603] rcu: srcu_init: Setting srcu_struct sizes based on contention.
machine # [    0.244774] kfence: initialized - using 2097152 bytes for 255 objects at 0x(____ptrval____)-0x(____ptrval____)
machine # [    0.263470] Console: colour VGA+ 80x25
machine # [    0.263473] printk: legacy console [tty0] enabled
machine # [    0.408178] printk: legacy console [ttyS0] enabled
machine # [    0.739945] ACPI: Core revision 20240827
machine # [    0.743194] clocksource: hpet: mask: 0xffffffff max_cycles: 0xffffffff, max_idle_ns: 19112604467 ns
machine # [    0.749114] APIC: Switch to symmetric I/O mode setup
machine # [    0.753580] x2apic enabled
machine # [    0.756796] APIC: Switched APIC routing to: physical x2apic
machine # [    0.765919] ..TIMER: vector=0x30 apic1=0 pin1=2 apic2=-1 pin2=-1
machine # [    0.769737] clocksource: tsc-early: mask: 0xffffffffffffffff max_cycles: 0x3c8a4af46fe, max_idle_ns: 440795376377 ns
machine # [    0.776192] Calibrating delay loop (skipped) preset value.. 8399.95 BogoMIPS (lpj=4199976)
machine # [    0.779363] x86/cpu: User Mode Instruction Prevention (UMIP) activated
machine # [    0.782440] Last level iTLB entries: 4KB 512, 2MB 255, 4MB 127
machine # [    0.784192] Last level dTLB entries: 4KB 512, 2MB 255, 4MB 127, 1GB 0
machine # [    0.786206] Spectre V1 : Mitigation: usercopy/swapgs barriers and __user pointer sanitization
machine # [    0.788213] Spectre V2 : Mitigation: Enhanced / Automatic IBRS
machine # [    0.790194] Spectre V2 : mitigation: Enabling conditional Indirect Branch Prediction Barrier
machine # [    0.792192] Speculative Store Bypass: Mitigation: Speculative Store Bypass disabled via prctl
machine # [    0.794191] active return thunk: srso_alias_return_thunk
machine # [    0.796193] Speculative Return Stack Overflow: Mitigation: Safe RET
machine # [    0.798191] Transient Scheduler Attacks: Forcing mitigation on in a VM
machine # [    0.800192] Transient Scheduler Attacks: Vulnerable: Clear CPU buffers attempted, no microcode
machine # [    0.802371] x86/fpu: Supporting XSAVE feature 0x001: 'x87 floating point registers'
machine # [    0.804193] x86/fpu: Supporting XSAVE feature 0x002: 'SSE registers'
machine # [    0.806192] x86/fpu: Supporting XSAVE feature 0x004: 'AVX registers'
machine # [    0.808192] x86/fpu: Supporting XSAVE feature 0x020: 'AVX-512 opmask'
machine # [    0.810192] x86/fpu: Supporting XSAVE feature 0x040: 'AVX-512 Hi256'
machine # [    0.812192] x86/fpu: Supporting XSAVE feature 0x080: 'AVX-512 ZMM_Hi256'
machine # [    0.815192] x86/fpu: Supporting XSAVE feature 0x200: 'Protection Keys User registers'
machine # [    0.817193] x86/fpu: xstate_offset[2]:  576, xstate_sizes[2]:  256
machine # [    0.819191] x86/fpu: xstate_offset[5]:  832, xstate_sizes[5]:   64
machine # [    0.821191] x86/fpu: xstate_offset[6]:  896, xstate_sizes[6]:  512
machine # [    0.823192] x86/fpu: xstate_offset[7]: 1408, xstate_sizes[7]: 1024
machine # [    0.825192] x86/fpu: xstate_offset[9]: 2432, xstate_sizes[9]:    8
machine # [    0.827193] x86/fpu: Enabled xstate features 0x2e7, context size is 2440 bytes, using 'compacted' format.
machine # [    0.856123] Freeing SMP alternatives memory: 40K
machine # [    0.858193] pid_max: default: 32768 minimum: 301
machine # [    0.860241] LSM: initializing lsm=capability,landlock,yama,bpf
machine # [    0.862321] landlock: Up and running.
machine # [    0.864193] Yama: becoming mindful.
machine # [    0.866360] LSM support for eBPF active
machine # [    0.868452] Mount-cache hash table entries: 2048 (order: 2, 16384 bytes, linear)
machine # [    0.870311] Mountpoint-cache hash table entries: 2048 (order: 2, 16384 bytes, linear)
machine # [    0.876069] smpboot: CPU0: AMD Ryzen 9 7950X3D 16-Core Processor (family: 0x19, model: 0x61, stepping: 0x2)
machine # [    0.881525] Performance Events: Fam17h+ core perfctr, AMD PMU driver.
machine # [    0.883213] ... version:                2
machine # [    0.884204] ... bit width:              48
machine # [    0.885202] ... generic registers:      6
machine # [    0.886203] ... value mask:             0000ffffffffffff
machine # [    0.888202] ... max period:             00007fffffffffff
machine # [    0.890203] ... fixed-purpose events:   0
machine # [    0.892207] ... event mask:             000000000000003f
machine # [    0.894296] signal: max sigframe size: 3376
machine # [    0.896450] rcu: Hierarchical SRCU implementation.
machine # [    0.898203] rcu: 	Max phase no-delay instances is 400.
machine # [    0.904936] smp: Bringing up secondary CPUs ...
machine # [    0.906210] smp: Brought up 1 node, 1 CPU
machine # [    0.907205] smpboot: Total of 1 processors activated (8399.95 BogoMIPS)
machine # [    0.910311] Memory: 962044K/1048036K available (16384K kernel code, 2656K rwdata, 12632K rodata, 3420K init, 3572K bss, 78896K reserved, 0K cma-reserved)
machine # [    0.912970] devtmpfs: initialized
machine # [    0.914460] x86/mm: Memory block size: 128MB
machine # [    0.918591] clocksource: jiffies: mask: 0xffffffff max_cycles: 0xffffffff, max_idle_ns: 1911260446275000 ns
machine # [    0.920387] futex hash table entries: 256 (order: 2, 16384 bytes, linear)
machine # [    0.922277] pinctrl core: initialized pinctrl subsystem
machine # [    0.925584] PM: RTC time: 03:02:46, date: 2026-01-17
machine # [    0.946206] NET: Registered PF_NETLINK/PF_ROUTE protocol family
machine # [    0.949344] DMA: preallocated 128 KiB GFP_KERNEL pool for atomic allocations
machine # [    0.951246] DMA: preallocated 128 KiB GFP_KERNEL|GFP_DMA pool for atomic allocations
machine # [    0.954880] DMA: preallocated 128 KiB GFP_KERNEL|GFP_DMA32 pool for atomic allocations
machine # [    0.956212] audit: initializing netlink subsys (disabled)
machine # [    0.959595] thermal_sys: Registered thermal governor 'fair_share'
machine # [    0.959597] thermal_sys: Registered thermal governor 'bang_bang'
machine # [    0.961208] audit: type=2000 audit(1768618966.574:1): state=initialized audit_enabled=0 res=1
machine # [    0.965205] thermal_sys: Registered thermal governor 'step_wise'
machine # [    0.965207] thermal_sys: Registered thermal governor 'user_space'
machine # [    0.967205] thermal_sys: Registered thermal governor 'power_allocator'
machine # [    0.969225] cpuidle: using governor menu
machine # [    0.974704] acpiphp: ACPI Hot Plug PCI Controller Driver version: 0.5
machine # [    0.977076] PCI: Using configuration type 1 for base access
machine # [    0.978203] PCI: Using configuration type 1 for extended access
machine # [    0.980474] kprobes: kprobe jump-optimization is enabled. All kprobes are optimized if possible.
machine # [    1.004346] HugeTLB: registered 1.00 GiB page size, pre-allocated 0 pages
machine # [    1.006202] HugeTLB: 16380 KiB vmemmap can be freed for a 1.00 GiB page
machine # [    1.008204] HugeTLB: registered 2.00 MiB page size, pre-allocated 0 pages
machine # [    1.010204] HugeTLB: 28 KiB vmemmap can be freed for a 2.00 MiB page
machine # [    1.018502] ACPI: Added _OSI(Module Device)
machine # [    1.020204] ACPI: Added _OSI(Processor Device)
machine # [    1.021204] ACPI: Added _OSI(Processor Aggregator Device)
machine # [    1.025499] ACPI: 1 ACPI AML tables successfully acquired and loaded
machine # [    1.029285] ACPI: Interpreter enabled
machine # [    1.030215] ACPI: PM: (supports S0 S3 S4 S5)
machine # [    1.031203] ACPI: Using IOAPIC for interrupt routing
machine # [    1.032261] PCI: Using host bridge windows from ACPI; if necessary, use "pci=nocrs" and report a bug
machine # [    1.034203] PCI: Using E820 reservations for host bridge windows
machine # [    1.036351] ACPI: Enabled 2 GPEs in block 00 to 0F
machine # [    1.045390] ACPI: PCI Root Bridge [PCI0] (domain 0000 [bus 00-ff])
machine # [    1.047209] acpi PNP0A03:00: _OSC: OS supports [ExtendedConfig ASPM ClockPM Segments MSI HPX-Type3]
machine # [    1.049916] acpiphp: Slot [3] registered
machine # [    1.051246] acpiphp: Slot [4] registered
machine # [    1.052303] acpiphp: Slot [5] registered
machine # [    1.053310] acpiphp: Slot [6] registered
machine # [    1.054247] acpiphp: Slot [7] registered
machine # [    1.055246] acpiphp: Slot [8] registered
machine # [    1.056295] acpiphp: Slot [9] registered
machine # [    1.057245] acpiphp: Slot [10] registered
machine # [    1.058262] acpiphp: Slot [11] registered
machine # [    1.059246] acpiphp: Slot [12] registered
machine # [    1.060360] acpiphp: Slot [13] registered
machine # [    1.062248] acpiphp: Slot [14] registered
machine # [    1.063243] acpiphp: Slot [15] registered
machine # [    1.064304] acpiphp: Slot [16] registered
machine # [    1.065245] acpiphp: Slot [17] registered
machine # [    1.066253] acpiphp: Slot [18] registered
machine # [    1.067300] acpiphp: Slot [19] registered
machine # [    1.068301] acpiphp: Slot [20] registered
machine # [    1.070249] acpiphp: Slot [21] registered
machine # [    1.071248] acpiphp: Slot [22] registered
machine # [    1.072297] acpiphp: Slot [23] registered
machine # [    1.073323] acpiphp: Slot [24] registered
machine # [    1.074245] acpiphp: Slot [25] registered
machine # [    1.075248] acpiphp: Slot [26] registered
machine # [    1.076244] acpiphp: Slot [27] registered
machine # [    1.077298] acpiphp: Slot [28] registered
machine # [    1.078244] acpiphp: Slot [29] registered
machine # [    1.079251] acpiphp: Slot [30] registered
machine # [    1.081316] acpiphp: Slot [31] registered
machine # [    1.082239] PCI host bridge to bus 0000:00
machine # [    1.083206] pci_bus 0000:00: root bus resource [io  0x0000-0x0cf7 window]
machine # [    1.085203] pci_bus 0000:00: root bus resource [io  0x0d00-0xffff window]
machine # [    1.087205] pci_bus 0000:00: root bus resource [mem 0x000a0000-0x000bffff window]
machine # [    1.089204] pci_bus 0000:00: root bus resource [mem 0x40000000-0xfebfffff window]
machine # [    1.091204] pci_bus 0000:00: root bus resource [mem 0x100000000-0x17fffffff window]
machine # [    1.093203] pci_bus 0000:00: root bus resource [bus 00-ff]
machine # [    1.096051] pci 0000:00:00.0: [8086:1237] type 00 class 0x060000 conventional PCI endpoint
machine # [    1.098889] pci 0000:00:01.0: [8086:7000] type 00 class 0x060100 conventional PCI endpoint
machine # [    1.102450] pci 0000:00:01.1: [8086:7010] type 00 class 0x010180 conventional PCI endpoint
machine # [    1.108157] pci 0000:00:01.1: BAR 4 [io  0xc1e0-0xc1ef]
machine # [    1.110769] pci 0000:00:01.1: BAR 0 [io  0x01f0-0x01f7]: legacy IDE quirk
machine # [    1.112203] pci 0000:00:01.1: BAR 1 [io  0x03f6]: legacy IDE quirk
machine # [    1.114203] pci 0000:00:01.1: BAR 2 [io  0x0170-0x0177]: legacy IDE quirk
machine # [    1.116204] pci 0000:00:01.1: BAR 3 [io  0x0376]: legacy IDE quirk
machine # [    1.118760] pci 0000:00:01.2: [8086:7020] type 00 class 0x0c0300 conventional PCI endpoint
machine # [    1.123203] pci 0000:00:01.2: BAR 4 [io  0xc100-0xc11f]
machine # [    1.128007] pci 0000:00:01.3: [8086:7113] type 00 class 0x068000 conventional PCI endpoint
machine # [    1.130957] pci 0000:00:01.3: quirk: [io  0x0600-0x063f] claimed by PIIX4 ACPI
machine # [    1.132244] pci 0000:00:01.3: quirk: [io  0x0700-0x070f] claimed by PIIX4 SMB
machine # [    1.134964] pci 0000:00:02.0: [1234:1111] type 00 class 0x030000 conventional PCI endpoint
machine # [    1.138354] pci 0000:00:02.0: BAR 0 [mem 0xfd000000-0xfdffffff pref]
machine # [    1.143272] pci 0000:00:02.0: BAR 2 [mem 0xfebd0000-0xfebd0fff]
machine # [    1.151359] pci 0000:00:02.0: ROM [mem 0xfebc0000-0xfebcffff pref]
machine # [    1.155971] pci 0000:00:02.0: Video device with shadowed ROM at [mem 0x000c0000-0x000dffff]
machine # [    1.163610] pci 0000:00:03.0: [1af4:1000] type 00 class 0x020000 conventional PCI endpoint
machine # [    1.166203] pci 0000:00:03.0: BAR 0 [io  0xc120-0xc13f]
machine # [    1.169048] pci 0000:00:03.0: BAR 1 [mem 0xfebd1000-0xfebd1fff]
machine # [    1.173203] pci 0000:00:03.0: BAR 4 [mem 0xfe000000-0xfe003fff 64bit pref]
machine # [    1.176141] pci 0000:00:03.0: ROM [mem 0xfeb40000-0xfeb7ffff pref]
machine # [    1.182232] pci 0000:00:04.0: [1af4:1005] type 00 class 0x00ff00 conventional PCI endpoint
machine # [    1.185203] pci 0000:00:04.0: BAR 0 [io  0xc140-0xc15f]
machine # [    1.188249] pci 0000:00:04.0: BAR 1 [mem 0xfebd2000-0xfebd2fff]
machine # [    1.193096] pci 0000:00:04.0: BAR 4 [mem 0xfe004000-0xfe007fff 64bit pref]
machine # [    1.198933] pci 0000:00:05.0: [1af4:1009] type 00 class 0x000200 conventional PCI endpoint
machine # [    1.201171] pci 0000:00:05.0: BAR 0 [io  0xc080-0xc0bf]
machine # [    1.203091] pci 0000:00:05.0: BAR 1 [mem 0xfebd3000-0xfebd3fff]
machine # [    1.206629] pci 0000:00:05.0: BAR 4 [mem 0xfe008000-0xfe00bfff 64bit pref]
machine # [    1.212262] pci 0000:00:06.0: [1af4:1009] type 00 class 0x000200 conventional PCI endpoint
machine # [    1.215204] pci 0000:00:06.0: BAR 0 [io  0xc160-0xc17f]
machine # [    1.217991] pci 0000:00:06.0: BAR 1 [mem 0xfebd4000-0xfebd4fff]
machine # [    1.222032] pci 0000:00:06.0: BAR 4 [mem 0xfe00c000-0xfe00ffff 64bit pref]
machine # [    1.229977] pci 0000:00:07.0: [1af4:1009] type 00 class 0x000200 conventional PCI endpoint
machine # [    1.232153] pci 0000:00:07.0: BAR 0 [io  0xc180-0xc19f]
machine # [    1.233958] pci 0000:00:07.0: BAR 1 [mem 0xfebd5000-0xfebd5fff]
machine # [    1.238203] pci 0000:00:07.0: BAR 4 [mem 0xfe010000-0xfe013fff 64bit pref]
machine # [    1.244203] pci 0000:00:08.0: [1af4:1001] type 00 class 0x010000 conventional PCI endpoint
machine # [    1.247203] pci 0000:00:08.0: BAR 0 [io  0xc000-0xc07f]
machine # [    1.250104] pci 0000:00:08.0: BAR 1 [mem 0xfebd6000-0xfebd6fff]
machine # [    1.253691] pci 0000:00:08.0: BAR 4 [mem 0xfe014000-0xfe017fff 64bit pref]
machine # [    1.259825] pci 0000:00:09.0: [1af4:1000] type 00 class 0x020000 conventional PCI endpoint
machine # [    1.262156] pci 0000:00:09.0: BAR 0 [io  0xc1a0-0xc1bf]
machine # [    1.263969] pci 0000:00:09.0: BAR 1 [mem 0xfebd7000-0xfebd7fff]
machine # [    1.267674] pci 0000:00:09.0: BAR 4 [mem 0xfe018000-0xfe01bfff 64bit pref]
machine # [    1.269948] pci 0000:00:09.0: ROM [mem 0xfeb80000-0xfebbffff pref]
machine # [    1.274440] pci 0000:00:0a.0: [1af4:1052] type 00 class 0x090000 conventional PCI endpoint
machine # [    1.277535] pci 0000:00:0a.0: BAR 1 [mem 0xfebd8000-0xfebd8fff]
machine # [    1.281203] pci 0000:00:0a.0: BAR 4 [mem 0xfe01c000-0xfe01ffff 64bit pref]
machine # [    1.287014] pci 0000:00:0b.0: [1af4:1003] type 00 class 0x078000 conventional PCI endpoint
machine # [    1.289203] pci 0000:00:0b.0: BAR 0 [io  0xc0c0-0xc0ff]
machine # [    1.291979] pci 0000:00:0b.0: BAR 1 [mem 0xfebd9000-0xfebd9fff]
machine # [    1.295203] pci 0000:00:0b.0: BAR 4 [mem 0xfe020000-0xfe023fff 64bit pref]
machine # [    1.302043] pci 0000:00:0c.0: [1af4:1005] type 00 class 0x00ff00 conventional PCI endpoint
machine # [    1.304138] pci 0000:00:0c.0: BAR 0 [io  0xc1c0-0xc1df]
machine # [    1.305932] pci 0000:00:0c.0: BAR 1 [mem 0xfebda000-0xfebdafff]
machine # [    1.309501] pci 0000:00:0c.0: BAR 4 [mem 0xfe024000-0xfe027fff 64bit pref]
machine # [    1.317805] ACPI: PCI: Interrupt link LNKA configured for IRQ 10
machine # [    1.319488] ACPI: PCI: Interrupt link LNKB configured for IRQ 10
machine # [    1.321419] ACPI: PCI: Interrupt link LNKC configured for IRQ 11
machine # [    1.323429] ACPI: PCI: Interrupt link LNKD configured for IRQ 11
machine # [    1.325343] ACPI: PCI: Interrupt link LNKS configured for IRQ 9
machine # [    1.331314] iommu: Default domain type: Translated
machine # [    1.333202] iommu: DMA domain TLB invalidation policy: lazy mode
machine # [    1.336799] ACPI: bus type USB registered
machine # [    1.338581] usbcore: registered new interface driver usbfs
machine # [    1.340254] usbcore: registered new interface driver hub
machine # [    1.342257] usbcore: registered new device driver usb
machine # [    1.352084] NetLabel: Initializing
machine # [    1.353202] NetLabel:  domain hash size = 128
machine # [    1.354203] NetLabel:  protocols = UNLABELED CIPSOv4 CALIPSO
machine # [    1.356627] NetLabel:  unlabeled traffic allowed by default
machine # [    1.358244] PCI: Using ACPI for IRQ routing
machine # [    1.361606] pci 0000:00:02.0: vgaarb: setting as boot VGA device
machine # [    1.362190] pci 0000:00:02.0: vgaarb: bridge control possible
machine # [    1.362190] pci 0000:00:02.0: vgaarb: VGA device added: decodes=io+mem,owns=io+mem,locks=none
machine # [    1.362205] vgaarb: loaded
machine # [    1.364980] hpet0: at MMIO 0xfed00000, IRQs 2, 8, 0
machine # [    1.366202] hpet0: 3 comparators, 64-bit 100.000000 MHz counter
machine # [    1.371900] clocksource: Switched to clocksource kvm-clock
machine # [    1.389304] VFS: Disk quotas dquot_6.6.0
machine # [    1.392042] VFS: Dquot-cache hash table entries: 512 (order 0, 4096 bytes)
machine # [    1.397190] pnp: PnP ACPI init
machine # [    1.400958] pnp: PnP ACPI: found 6 devices
machine # [    1.415303] clocksource: acpi_pm: mask: 0xffffff max_cycles: 0xffffff, max_idle_ns: 2085701024 ns
machine # [    1.420702] clocksource: Switched to clocksource acpi_pm
machine # [    1.424488] NET: Registered PF_INET protocol family
machine # [    1.429481] IP idents hash table entries: 16384 (order: 5, 131072 bytes, linear)
machine # [    1.514103] tcp_listen_portaddr_hash hash table entries: 512 (order: 1, 8192 bytes, linear)
machine # [    1.519352] Table-perturb hash table entries: 65536 (order: 6, 262144 bytes, linear)
machine # [    1.524571] TCP established hash table entries: 8192 (order: 4, 65536 bytes, linear)
machine # [    1.529684] TCP bind hash table entries: 8192 (order: 6, 262144 bytes, linear)
machine # [    1.534290] TCP: Hash tables configured (established 8192 bind 8192)
machine # [    1.539106] MPTCP token hash table entries: 1024 (order: 3, 24576 bytes, linear)
machine # [    1.543911] UDP hash table entries: 512 (order: 2, 16384 bytes, linear)
machine # [    1.548071] UDP-Lite hash table entries: 512 (order: 2, 16384 bytes, linear)
machine # [    1.552916] NET: Registered PF_UNIX/PF_LOCAL protocol family
machine # [    1.556777] NET: Registered PF_XDP protocol family
machine # [    1.560118] pci_bus 0000:00: resource 4 [io  0x0000-0x0cf7 window]
machine # [    1.564029] pci_bus 0000:00: resource 5 [io  0x0d00-0xffff window]
machine # [    1.567911] pci_bus 0000:00: resource 6 [mem 0x000a0000-0x000bffff window]
machine # [    1.572271] pci_bus 0000:00: resource 7 [mem 0x40000000-0xfebfffff window]
machine # [    1.576679] pci_bus 0000:00: resource 8 [mem 0x100000000-0x17fffffff window]
machine # [    1.581184] pci 0000:00:01.0: PIIX3: Enabling Passive Release
machine # [    1.585055] pci 0000:00:00.0: Limiting direct PCI/PCI transfers
machine # [    1.590935] ACPI: \_SB_.LNKD: Enabled at IRQ 11
machine # [    1.596176] PCI: CLS 0 bytes, default 64
machine # [    1.600489] Trying to unpack rootfs image as initramfs...
machine # [    1.604443] clocksource: tsc: mask: 0xffffffffffffffff max_cycles: 0x3c8a4af46fe, max_idle_ns: 440795376377 ns
machine # [    1.643981] Initialise system trusted keyrings
machine # [    1.652010] workingset: timestamp_bits=40 max_order=18 bucket_order=0
machine # [    1.682891] Key type asymmetric registered
machine # [    1.689682] Asymmetric key parser 'x509' registered
machine # [    1.698243] Block layer SCSI generic (bsg) driver version 0.4 loaded (major 251)
machine # [    1.710151] io scheduler mq-deadline registered
machine # [    1.713193] io scheduler kyber registered
machine # [    1.725881] Serial: 8250/16550 driver, 4 ports, IRQ sharing enabled
machine # [    1.738450] 00:04: ttyS0 at I/O 0x3f8 (irq = 4, base_baud = 115200) is a 16550A
machine # [    1.755154] Linux agpgart interface v0.103
machine # [    1.761686] ACPI: bus type drm_connector registered
machine # [    1.772867] usbcore: registered new interface driver usbserial_generic
machine # [    1.782716] usbserial: USB Serial support registered for generic
machine # [    1.786691] amd_pstate: The CPPC feature is supported but currently disabled by the BIOS.
machine # [    1.786691] Please enable it if your BIOS has the CPPC option.
machine # [    1.794940] amd_pstate: the _CPC object is not present in SBIOS or ACPI disabled
machine # [    1.814121] drop_monitor: Initializing network drop monitor service
machine # [    1.824026] NET: Registered PF_INET6 protocol family
machine # [    2.121367] Freeing initrd memory: 12360K
machine # [    2.125442] Segment Routing with IPv6
machine # [    2.128200] In-situ OAM (IOAM) with IPv6
machine # [    2.132217] IPI shorthand broadcast: enabled
machine # [    2.138414] registered taskstats version 1
machine # [    2.142112] Loading compiled-in X.509 certificates
machine # [    2.150082] Demotion targets for Node 0: null
machine # [    2.153220] Key type .fscrypt registered
machine # [    2.155967] Key type fscrypt-provisioning registered
machine # [    2.160121] PM:   Magic number: 10:522:7
machine # [    2.163905] RAS: Correctable Errors collector initialized.
machine # [    2.170768] Unstable clock detected, switching default tracing clock to "global"
machine # [    2.170768] If you want to keep using the local clock, then add:
machine # [    2.170768]   "trace_clock=local"
machine # [    2.170768] on the kernel command line
machine # [    2.182996] clk: Disabling unused clocks
machine # [    2.185802] PM: genpd: Disabling unused power domains
machine # [    2.208332] Freeing unused decrypted memory: 2028K
machine # [    2.235851] Freeing unused kernel image (initmem) memory: 3420K
machine # [    2.240532] Write protecting the kernel read-only data: 30720k
machine # [    2.260259] Freeing unused kernel image (rodata/data gap) memory: 1704K
machine # [    2.301270] x86/mm: Checked W+X mappings: passed, no W+X pages found.
machine # [    2.305462] Run /init as init process
machine # [    2.369268] device-mapper: ioctl: 4.48.0-ioctl (2023-03-01) initialised: dm-devel@lists.linux.dev
machine # [    2.610319] i8042: PNP: PS/2 Controller [PNP0303:KBD,PNP0f13:MOU] at 0x60,0x64 irq 1,12
machine # [    2.630202] ACPI: \_SB_.LNKC: Enabled at IRQ 10
machine # [    2.639836] uhci_hcd 0000:00:01.2: UHCI Host Controller
machine # [    2.658519] serio: i8042 KBD port at 0x60,0x64 irq 1
machine # [    2.661907] uhci_hcd 0000:00:01.2: new USB bus registered, assigned bus number 1
machine # [    2.668285] SCSI subsystem initialized
machine # [    2.673684] serio: i8042 AUX port at 0x60,0x64 irq 12
machine # [    2.680994] uhci_hcd 0000:00:01.2: detected 2 ports
machine # [    2.688775] ACPI: \_SB_.LNKA: Enabled at IRQ 10
machine # [    2.699404] uhci_hcd 0000:00:01.2: irq 11, io port 0x0000c100
machine # [    2.713076] usb usb1: New USB device found, idVendor=1d6b, idProduct=0001, bcdDevice= 6.12
machine # [    2.718250] usb usb1: New USB device strings: Mfr=3, Product=2, SerialNumber=1
machine # [    2.722869] usb usb1: Product: UHCI Host Controller
machine # [    2.726131] usb usb1: Manufacturer: Linux 6.12.65 uhci_hcd
machine # [    2.729717] usb usb1: SerialNumber: 0000:00:01.2
machine # [    2.734108] ACPI: \_SB_.LNKB: Enabled at IRQ 11
machine # [    2.753174] scsi host0: ata_piix
machine # [    2.759293] scsi host1: ata_piix
machine # [    2.764519] hub 1-0:1.0: USB hub found
machine # [    2.769827] ata1: PATA max MWDMA2 cmd 0x1f0 ctl 0x3f6 bmdma 0xc1e0 irq 14 lpm-pol 0
machine # [    2.774651] ata2: PATA max MWDMA2 cmd 0x170 ctl 0x376 bmdma 0xc1e8 irq 15 lpm-pol 0
machine # [    2.784169] hub 1-0:1.0: 2 ports detected
machine # [    2.936968] ata2: found unknown device (class 0)
machine # [    2.941707] ata2.00: ATAPI: QEMU DVD-ROM, 2.5+, max UDMA/100
machine # [    2.949385] scsi 1:0:0:0: CD-ROM            QEMU     QEMU DVD-ROM     2.5+ PQ: 0 ANSI: 5
machine # [    3.007733] usb 1-1: new full-speed USB device number 2 using uhci_hcd
machine # [    3.059886] input: AT Translated Set 2 keyboard as /devices/platform/i8042/serio0/input/input0
machine # [    3.091211] virtio_blk virtio5: 1/0/0 default/read/poll queues
machine # [    3.127879] virtio_blk virtio5: [vda] 2097152 512-byte logical blocks (1.07 GB/1.00 GiB)
machine # [    3.136115] netfs: FS-Cache loaded
machine # [    3.145278] sr 1:0:0:0: [sr0] scsi3-mmc drive: 4x/4x cd/rw xa/form2 tray
machine # [    3.149647] cdrom: Uniform CD-ROM driver Revision: 3.20
machine # [    3.157343] 9pnet: Installing 9P2000 support
machine # [    3.201983] usb 1-1: New USB device found, idVendor=0627, idProduct=0001, bcdDevice= 0.00
machine # [    3.207330] usb 1-1: New USB device strings: Mfr=1, Product=3, SerialNumber=10
machine # [    3.211968] usb 1-1: Product: QEMU USB Tablet
machine # [    3.214954] usb 1-1: Manufacturer: QEMU
machine # [    3.217700] usb 1-1: SerialNumber: 28754-0000:00:01.2-1
machine # [    3.246491] hid: raw HID events driver (C) Jiri Kosina
machine # [    3.259336] usbcore: registered new interface driver usbhid
machine # [    3.263111] usbhid: USB HID core driver
machine # [    3.272028] input: QEMU QEMU USB Tablet as /devices/pci0000:00/0000:00:01.2/usb1/1-1/1-1:1.0/0003:0627:0001.0001/input/input2
machine # [    3.287229] hid-generic 0003:0627:0001.0001: input,hidraw0: USB HID v0.01 Mouse [QEMU QEMU USB Tablet] on usb-0000:00:01.2-1/input0
machine # [    3.711568] EXT4-fs (vda): mounted filesystem b55477b0-3b4d-4be9-8529-9cc116ef52cd r/w with ordered data mode. Quota mode: none.
machine # [    3.736486] 9p: Installing v9fs 9p2000 file system support
machine # [    4.027812] EXT4-fs (vda): re-mounted b55477b0-3b4d-4be9-8529-9cc116ef52cd.
machine # [    4.034895] booting system configuration /nix/store/fr5csi6fm44x4r08qcj2xq3p723xcfgg-nixos-system-machine-test
machine # [    6.095421] systemd[1]: Inserted module 'autofs4'
machine # [    6.148837] systemd[1]: systemd 258.2 running in system mode (+PAM +AUDIT -SELINUX +APPARMOR +IMA +IPE +SMACK +SECCOMP +GCRYPT -GNUTLS +OPENSSL +ACL +BLKID +CURL +ELFUTILS +FIDO2 +IDN2 -IDN -IPTC +KMOD +LIBCRYPTSETUP +LIBCRYPTSETUP_PLUGINS +LIBFDISK +PCRE2 +PWQUALITY +P11KIT +QRENCODE +TPM2 +BZIP2 +LZ4 +XZ +ZLIB +ZSTD +BPF_FRAMEWORK -BTF -XKBCOMMON +UTMP -SYSVINIT +LIBARCHIVE)
machine # [    6.168051] systemd[1]: Detected virtualization kvm.
machine # [    6.171389] systemd[1]: Detected architecture x86-64.
machine # [    6.174844] systemd[1]: Detected first boot.
machine # [    6.180890] systemd[1]: Initializing machine ID from random generator.
machine # [    6.202034] systemd[1]: Hostname set to <machine>.
machine # [    6.320458] systemd[1]: bpf-restrict-fs: LSM BPF program attached
machine # [    6.498022] systemd[1]: Applying preset policy.
machine # [    7.096226] systemd[1]: Populated /etc with preset unit settings.
machine # [    7.616888] systemd[1]: Queued start job for default target Multi-User System.
machine # [    7.650971] systemd[1]: Created slice Slice /system/getty.
machine # [    7.654544] systemd[1]: Created slice Slice /system/modprobe.
machine # [    7.658309] systemd[1]: Created slice PHP FastCGI Process Manager Slice.
machine # [    7.662336] systemd[1]: Created slice User and Session Slice.
machine # [    7.666024] systemd[1]: Started Dispatch Password Requests to Console Directory Watch.
machine # [    7.670136] systemd[1]: Started Forward Password Requests to Wall Directory Watch.
machine # [    7.674061] systemd[1]: Expecting device /dev/hvc0...
machine # [    7.676758] systemd[1]: Expecting device /dev/ttyS0...
machine # [    7.679453] systemd[1]: Expecting device /sys/subsystem/net/devices/eth1...
machine # [    7.682909] systemd[1]: Reached target Local Encrypted Volumes.
machine # [    7.686026] systemd[1]: Reached target Virtual Machines and Containers.
machine # [    7.689351] systemd[1]: Reached target Path Units.
machine # [    7.692001] systemd[1]: Reached target Remote File Systems.
machine # [    7.695170] systemd[1]: Reached target Slice Units.
machine # [    7.697866] systemd[1]: Reached target Swaps.
machine # [    7.703906] systemd[1]: Listening on Process Core Dump Socket.
machine # [    7.709403] systemd[1]: Listening on Credential Encryption/Decryption.
machine # [    7.713382] systemd[1]: Listening on Journal Audit Socket.
machine # [    7.716557] systemd[1]: Listening on Journal Socket (/dev/log).
machine # [    7.719821] systemd[1]: Listening on Journal Sockets.
machine # [    7.722981] systemd[1]: Listening on Userspace Out-Of-Memory (OOM) Killer Socket.
machine # [    7.726834] systemd[1]: Make TPM PCR Policy was skipped because of an unmet condition check (ConditionSecurity=measured-uki).
machine # [    7.732238] systemd[1]: Listening on udev Control Socket.
machine # [    7.735303] systemd[1]: Listening on udev Kernel Socket.
machine # [    7.742872] systemd[1]: Mounting Huge Pages File System...
machine # [    7.748960] systemd[1]: Mounting POSIX Message Queue File System...
machine # [    7.758849] systemd[1]: Mounting Kernel Debug File System...
machine # [    7.773243] systemd[1]: Mounting Kernel Trace File System...
machine # [    7.791807] systemd[1]: Starting Create List of Static Device Nodes...
machine # [    7.803335] systemd[1]: Load Kernel Module 9pnet_virtio was skipped because of an unmet condition check (ConditionKernelModuleLoaded=!9pnet_virtio).
machine # [    7.817739] systemd[1]: Starting Load Kernel Module configfs...
machine # [    7.821341] systemd[1]: Load Kernel Module drm was skipped because of an unmet condition check (ConditionKernelModuleLoaded=!drm).
machine # [    7.833833] systemd[1]: Starting Load Kernel Module efi_pstore...
machine # [    7.844039] systemd[1]: Starting Load Kernel Module fuse...
machine # [    7.849868] systemd[1]: File System Check on Root Device was skipped because of an unmet condition check (ConditionPathIsReadWrite=!/).
machine # [    7.856891] systemd[1]: Clear Stale Hibernate Storage Info was skipped because of an unmet condition check (ConditionPathExists=/sys/firmware/efi/efivars/HibernateLocation-8cf2644b-4b0b-428f-9387-6d876050dc67).
machine # [    7.876098] systemd[1]: Starting Journal Service...
machine # [    7.884796] systemd[1]: Starting Load Kernel Modules...
machine # [    7.898357] systemd[1]: Starting Userspace Out-Of-Memory (OOM) Killer...
machine # [    7.909900] systemd[1]: Starting Remount Root and Kernel File Systems...
machine # [    7.917803] systemd[1]: Early TPM SRK Setup was skipped because of an unmet condition check (ConditionSecurity=measured-uki).
machine # [    7.933900] systemd[1]: Starting Coldplug All udev Devices...
machine # [    7.947323] systemd[1]: Mounted Huge Pages File System.
machine # [    7.953464] systemd[1]: Mounted POSIX Message Queue File System.
machine # [    7.959976] systemd[1]: Mounted Kernel Debug File System.
machine # [    7.967064] systemd[1]: Mounted Kernel Trace File System.
machine # [    7.977884] systemd[1]: Finished Create List of Static Device Nodes.
machine # [    7.985817] systemd[1]: modprobe@configfs.service: Deactivated successfully.
machine # [    7.995960] systemd[1]: Finished Load Kernel Module configfs.
machine # [    8.003271] systemd[1]: modprobe@efi_pstore.service: Deactivated successfully.
machine # [    8.013851] systemd[1]: Finished Load Kernel Module efi_pstore.
machine # [    8.028424] systemd[1]: Mounting Kernel Configuration File System...
machine # [    8.041272] fuse: init (API version 7.41)
machine # [    8.049732] systemd[1]: Starting Create Static Device Nodes in /dev gracefully...
machine # [    8.066327] systemd[1]: Mounted Kernel Configuration File System.
machine # [    8.079261] systemd[1]: modprobe@fuse.service: Deactivated successfully.
machine # [    8.087898] systemd[1]: Finished Load Kernel Module fuse.
machine # [    8.097396] EXT4-fs (vda): re-mounted b55477b0-3b4d-4be9-8529-9cc116ef52cd.
machine # [    8.102183] systemd[1]: Mounting FUSE Control File System...
machine # [    8.105228] loop: module loaded
machine # [    8.128754] systemd-journald[381]: Collecting audit messages is enabled.
machine # [    8.140991] systemd[1]: Finished Load Kernel Modules.
machine # [    8.152102] systemd[1]: Finished Remount Root and Kernel File Systems.
machine # [    8.160549] systemd[1]: Mounted FUSE Control File System.
machine # [    8.193454] systemd[1]: Starting Firewall...
machine # [    8.198790] systemd[1]: Platform Persistent Storage Archival was skipped because of an unmet condition check (ConditionDirectoryNotEmpty=/sys/fs/pstore).
machine # [    8.219863] systemd[1]: Starting Load/Save OS Random Seed...
machine # [    8.233784] systemd[1]: Starting Apply Kernel Variables...
machine # [    8.239769] systemd[1]: TPM SRK Setup was skipped because of an unmet condition check (ConditionSecurity=measured-uki).
machine # [    8.424854] systemd[1]: Started Userspace Out-Of-Memory (OOM) Killer.
machine # [    8.472522] systemd[1]: Finished Create Static Device Nodes in /dev gracefully.
machine # [    8.487103] systemd[1]: Starting Create Static Device Nodes in /dev...
machine # [    8.507718] systemd[1]: Finished Apply Kernel Variables.
machine # [    8.562962] systemd[1]: Finished Load/Save OS Random Seed.
machine # [    8.570201] systemd[1]: Reached target First Boot Complete.
machine # [    8.632816] systemd[1]: Finished Create Static Device Nodes in /dev.
machine # [    8.640377] systemd[1]: Reached target Preparation for Local File Systems.
machine # [    8.652471] systemd[1]: Starting Rule-based Manager for Device Events and Files...
machine # [    8.673016] systemd[1]: Started Journal Service.
machine # [    8.155382] systemd-modules-load[382]: Inserted module 'loop'
machine # [    8.172313] systemd-oomd[383]: No swap; memory pressure usage will be degraded
machine # [    8.192383] systemd[1]: Starting Flush Journal to Persistent Storage...
machine # [    8.782755] systemd-journald[381]: Received client request to flush runtime journal.
machine # [    9.142732] systemd-udevd[407]: Using default interface naming scheme 'v258'.
machine # [    9.164513] systemd[1]: Finished Coldplug All udev Devices.
machine # [    9.173489] systemd[1]: Mounting /run/wrappers...
machine # [    9.187567] systemd[1]: Mounted /run/wrappers.
machine # [    9.201200] systemd[1]: Reached target Local File Systems.
machine # [    9.220157] systemd[1]: Listening on Boot Entries Service Socket.
machine # [    9.239802] systemd[1]: Starting Create SUID/SGID Wrappers...
machine # [    9.252240] systemd[1]: Update Boot Loader Random Seed was skipped because no trigger condition checks were met.
machine # [    9.267664] systemd[1]: Starting Save Transient machine-id to Disk...
machine # [    9.278491] systemd[1]: Started Rule-based Manager for Device Events and Files.
machine # [    9.291440] systemd[1]: etc-machine\x2did.mount: Deactivated successfully.
machine # [    9.302581] systemd[1]: Finished Save Transient machine-id to Disk.
machine # [    9.313513] systemd[1]: Finished Flush Journal to Persistent Storage.
machine # [    9.324532] systemd[1]: Starting Create System Files and Directories...
machine # [    9.385665] systemd[1]: Finished Create System Files and Directories.
machine # [    9.404255] systemd[1]: Starting Rebuild Journal Catalog...
machine # [    9.416183] systemd[1]: Starting Record System Boot/Shutdown in UTMP...
machine # [    9.469297] systemd[1]: Found device /dev/hvc0.
machine # [    9.519662] systemd[1]: Finished Record System Boot/Shutdown in UTMP.
machine # [    9.607491] systemd[1]: Finished Rebuild Journal Catalog.
machine # [    9.618777] systemd[1]: Starting Update is Completed...
machine # [    9.630336] systemd[1]: Found device /dev/ttyS0.
machine # [    9.639475] (udev-worker)[502]: Network interface NamePolicy= disabled on kernel command line.
machine # [    9.657719] systemd[1]: suid-sgid-wrappers.service: Deactivated successfully.
machine # [    9.672408] systemd[1]: Finished Create SUID/SGID Wrappers.
machine # [    9.683127] (udev-worker)[504]: eth1: Config file /etc/systemd/network/40-eth1.link is applied to device based on potentially unpredictable interface name.
machine # [    9.708769] (udev-worker)[504]: Network interface NamePolicy= disabled on kernel command line.
machine # [    9.733297] systemd[1]: Finished Update is Completed.
machine # [    9.751229] systemd[1]: Reached target System Initialization.
machine # [    9.773753] systemd[1]: Started Discard unused filesystem blocks once a week.
machine # [    9.799506] systemd[1]: Started Daily Cleanup of Temporary Directories.
machine # [    9.825751] systemd[1]: Reached target Timer Units.
machine # [    9.856279] systemd[1]: Listening on D-Bus System Message Bus Socket.
machine # [    9.874993] systemd[1]: Listening on Nix Daemon Socket.
machine # [    9.901579] systemd[1]: Listening on Hostname Service Socket.
machine # [    9.925699] systemd[1]: Reached target Socket Units.
machine # [    9.951237] systemd[1]: Reached target Basic System.
machine # [    9.976876] systemd[1]: Started backdoor.service.
machine # connecting to host...
machine # [   10.000504] systemd[1]: Starting Import lastlog data into lastlog2 database...
machine # [   10.030898] systemd[1]: Starting mediawiki-init.service...
machine # [   10.053382] systemd[1]: Starting Name Service Cache Daemon (nsncd)...
machine # [   10.079796] systemd[1]: Started Reset console on configuration changes.
machine: Guest shell says: b'Spawning backdoor root shell...\n'
machine: connected to guest root shell
machine: (connecting took 12.43 seconds)
machine: (finished: waiting for the VM to finish booting, in 12.43 seconds)
machine # [   10.101231] systemd[1]: Starting resolvconf update...
machine # [   10.115577] systemd[1]: Starting D-Bus System Message Bus...
machine # [   10.134816] systemd[1]: Finished Import lastlog data into lastlog2 database.
machine # [   10.159165] nsncd[607]: Jan 17 03:02:56.245 INFO started, config: Config { ignored_request_types: {}, worker_count: 8, handoff_timeout: 10s }, path: "/var/run/nscd/socket"
machine # [   10.200828] systemd[1]: Started Name Service Cache Daemon (nsncd).
machine # [   10.224876] systemd[1]: Reached target Host and Network Name Lookups.
machine # [   10.237768] dbus-daemon[611]: dbus[611]: Unknown username "systemd-timesync" in message bus configuration file
machine # [   10.270598] systemd[1]: Reached target User and Group Name Lookups.
machine # [   10.292407] systemd[1]: Starting User Login Management...
machine # [   10.305289] systemd[1]: Finished Firewall.
machine # [   10.318468] systemd[1]: Started D-Bus System Message Bus.
machine # [   10.465132] systemd-logind[641]: New seat seat0.
machine # [   10.490600] systemd[1]: Started User Login Management.
machine # [   10.502197] systemd[1]: Starting linger-users.service...
machine # [   10.517573] systemd[1]: Found device Virtio network device.
machine # [   10.593259] systemd[1]: Stopped target Host and Network Name Lookups.
machine # [   10.599287] systemd[1]: Stopping Host and Network Name Lookups...
machine # [   10.609864] systemd[1]: Stopped target User and Group Name Lookups.
machine # [   10.631746] systemd[1]: Stopping User and Group Name Lookups...
machine # [   10.647387] systemd[1]: Stopping Name Service Cache Daemon (nsncd)...
machine # [   10.663519] systemd[1]: nscd.service: Deactivated successfully.
machine # [   10.682871] systemd[1]: Stopped Name Service Cache Daemon (nsncd).
machine # [   10.703778] systemd[1]: Starting Name Service Cache Daemon (nsncd)...
machine # [   10.717751] systemd[1]: linger-users.service: Deactivated successfully.
machine # [   10.732544] systemd[1]: Finished linger-users.service.
machine # [   10.752238] systemd[1]: Started Name Service Cache Daemon (nsncd).
machine # [   10.762298] systemd[1]: Reached target Host and Network Name Lookups.
machine # [   10.773930] nsncd[698]: Jan 17 03:02:56.894 INFO started, config: Config { ignored_request_types: {}, worker_count: 8, handoff_timeout: 10s }, path: "/var/run/nscd/socket"
machine # [   10.797924] systemd[1]: Reached target User and Group Name Lookups.
machine # [   10.822752] systemd[1]: Finished resolvconf update.
machine # [   10.833966] systemd[1]: Reached target Preparation for Network.
machine # [   10.844846] systemd[1]: Starting DHCP Client...
machine # [   10.854965] systemd[1]: Starting Address configuration of eth1...
machine # [   11.464777] mousedev: PS/2 mouse device common for all mice
machine # [   11.547066] input: Power Button as /devices/LNXSYSTM:00/LNXPWRBN:00/input/input3
machine # [   11.032817] network-addresses-eth1-start[727]: adding address 192.168.1.1/24... done
machine # [   11.068476] network-addresses-eth1-start[727]: adding address 2001:db8:1::1/64... done
machine # [   11.109391] systemd[1]: Finished Address configuration of eth1.
machine # [   11.119304] systemd[1]: Starting Networking Setup...
machine # [   11.667006] ACPI: button: Power Button [PWRF]
machine # [   11.195675] dhcpcd[734]: dhcpcd-10.2.4 starting
machine # [   11.226912] dhcpcd[746]: dev: loaded udev
machine # [   11.764460] rtc_cmos 00:05: RTC can wake from S4
machine # [   11.789353] 8021q: 802.1Q VLAN Support v1.8
machine # [   11.794231] 8021q: adding VLAN 0 to HW filter on device eth1
machine # [   11.817923] parport_pc 00:03: reported by Plug and Play ACPI
machine # [   11.839835] rtc_cmos 00:05: registered as rtc0
machine # [   11.874241] parport0: PC-style at 0x378, irq 7 [PCSPP(,...)]
machine # [   11.890775] rtc_cmos 00:05: setting system clock to 2026-01-17T03:02:57 UTC (1768618977)
machine # [   11.978416] rtc_cmos 00:05: alarms up to one day, y3k, 242 bytes nvram, hpet irqs
machine # [   12.011008] Floppy drive(s): fd0 is 2.88M AMI BIOS
machine # [   12.057281] FDC 0 is a S82078B
machine # [   12.091755] cfg80211: Loading compiled-in X.509 certificates for regulatory database
machine # [   12.132281] Loaded X.509 cert 'sforshee: 00b28ddf47aef9cea7'
machine # [   12.138957] Loaded X.509 cert 'wens: 61c038651aabdcf94bd0ac7ff06c7248db18c600'
machine # [   12.149217] platform regulatory.0: Direct firmware load for regulatory.db failed with error -2
machine # [   12.157397] cfg80211: failed to load regulatory.db
machine # [   11.683675] systemd[1]: Finished Networking Setup.
machine # [   11.696403] systemd[1]: Reached target Network.
machine # [   11.709646] systemd[1]: Starting Apache HTTPD...
machine # [   11.722361] systemd[1]: Starting Permit User Sessions...
machine # [   11.830506] systemd[1]: Finished Permit User Sessions.
machine # [   11.847516] systemd[1]: Started Getty on tty1.
machine # [   11.863410] systemd[1]: Reached target Login Prompts.[   12.393090] 8021q: adding VLAN 0 to HW filter on device eth0
machine # 
machine # [   11.889224] dhcpcd[746]: eth0: waiting for carrier
machine # [   11.898473] dhcpcd[746]: libudev: received NULL device
machine # [   11.910749] dhcpcd[746]: libudev: received NULL device
machine # [   11.981606] dhcpcd[746]: eth0: carrier acquired
machine # [   12.017460] dhcpcd[746]: DUID 00:01:00:01:30:fd:b8:62:52:54:00:12:34:56
machine # [   12.030720] dhcpcd[746]: eth0: IAID 00:12:34:56
machine # [   12.040427] dhcpcd[746]: eth0: adding address fe80::5054:ff:fe12:3456
machine # [   12.724826] piix4_smbus 0000:00:01.3: SMBus Host Controller at 0x700, revision 0
machine # [   12.774977] input: QEMU Virtio Keyboard as /devices/pci0000:00/0000:00:0a.0/virtio7/input/input4
machine # [   12.819760] i2c i2c-0: Memory type 0x07 not supported yet, not instantiating SPD
machine # [   12.897129] cryptd: max_cpu_qlen set to 1000
machine # [   12.926219] bochs-drm 0000:00:02.0: vgaarb: deactivate vga console
machine # [   12.940489] input: VirtualPS/2 VMware VMMouse as /devices/platform/i8042/serio1/input/input6
machine # [   12.947365] input: VirtualPS/2 VMware VMMouse as /devices/platform/i8042/serio1/input/input5
machine # [   12.479392] systemd[1]: httpd.service: Can't open PID file '/run/httpd/httpd.pid' (yet?) after start: No such file or directory
machine # [   12.501149] systemd[1]: Started Apache HTTPD.
machine # [   12.987446] AES CTR mode by8 optimization enabled
machine # [   13.045807] Console: switching to colour dummy device 80x25
machine # [   13.122263] [drm] Found bochs VGA, ID 0xb0c5.
machine # [   13.123733] [drm] Framebuffer size 16384 kB @ 0xfd000000, mmio @ 0xfebd0000.
machine # [   13.201744] [drm] Found EDID data blob.
machine # [   12.700868] systemd[1]: Starting Virtual Console Setup...
machine # [   13.240372] [drm] Initialized bochs-drm 1.0.0 for 0000:00:02.0 on minor 0
machine # [   12.740375] dhcpcd[746]: eth0: soliciting a DHCP lease
machine # [   13.281451] NET: Registered PF_PACKET protocol family
machine # [   12.771159] dhcpcd[746]: eth0: offered 10.0.2.15 from 10.0.2.2
machine # [   12.779287] dhcpcd[746]: eth0: probing address 10.0.2.15/24
machine # [   12.787389] systemd-logind[641]: Watching system buttons on /dev/input/event0 (AT Translated Set 2 keyboard)
machine # [   12.849698] systemd[1]: Listening on Load/Save RF Kill Switch Status /dev/rfkill Watch.
machine # [   12.880335] systemd-logind[641]: Watching system buttons on /dev/input/event2 (Power Button)
machine # [   13.751195] systemd-logind[641]: Watching system buttons on /dev/input/event5 (QEMU Virtio Keyboard)
machine # [   13.419834] fbcon: bochs-drmdrmfb (fb0) is primary device
machine # [   14.144964] ppdev: user-space parallel port driver
machine # [   14.315275] Console: switching to colour frame buffer device 160x50
machine # [   14.433289] kvm_amd: TSC scaling supported
machine # [   14.433317] kvm_amd: Nested Virtualization enabled
machine # [   14.433318] kvm_amd: Nested Paging enabled
machine # [   14.433344] kvm_amd: LBR virtualization supported
machine # [   14.433346] kvm_amd: Virtual GIF supported
machine # [   14.433346] kvm_amd: Virtual NMI enabled
machine # [   14.449482] bochs-drm 0000:00:02.0: [drm] fb0: bochs-drmdrmfb frame buffer device
machine # [   13.959345] systemd[1]: systemd-vconsole-setup.service: Deactivated successfully.
machine # [   13.966484] systemd[1]: Stopped Virtual Console Setup.
machine # [   13.984417] systemd[1]: Starting Virtual Console Setup...
machine # [   14.548414] EDAC MC: Ver: 3.0.0
machine # [   14.469399] systemd[1]: Finished Virtual Console Setup.
machine # [   14.864619] dhcpcd[746]: eth0: soliciting an IPv6 router
machine # [   14.875459] dhcpcd[746]: eth0: Router Advertisement from fe80::2
machine # [   14.878993] dhcpcd[746]: eth0: adding address fec0::5054:ff:fe12:3456/64
machine # [   14.885425] dhcpcd[746]: eth0: adding route to fec0::/64
machine # [   14.890561] dhcpcd[746]: eth0: adding default route via fe80::2
machine # [   15.917813] mediawiki-init-start[1025]: PHP 8.3.29 is installed.
machine # [   15.922345] mediawiki-init-start[1025]: ICU 73.2 is installed (supports Unicode 15.0.0).
machine # [   15.969916] mediawiki-init-start[1025]: Warning: Could not find APCu. Object caching is not enabled.
machine # [   15.996817] mediawiki-init-start[1025]: GNU diff3 text comparison utility not found. You can ignore this for now, but might run into edit conflicts more frequently.
machine # [   16.002783] mediawiki-init-start[1025]: Found GD graphics library built-in. Image thumbnailing will be enabled if you enable uploads.
machine # [   16.008206] mediawiki-init-start[1025]: Git version control software not found. You can ignore this for now. Note Special:Version will not display commit hashes.
machine # [   16.014867] mediawiki-init-start[1025]: Using server name "http://localhost".
machine # [   16.018216] mediawiki-init-start[1025]: Using server URL "http://localhost/".
machine # [   16.023744] mediawiki-init-start[1025]: Warning: Your default directory for uploads (/nix/store/li2dlfcxrszkdqnc2pvv2v4fr528ip2f-mediawiki-full-1.45.0/share/mediawiki/images/) is not checked for vulnerability to arbitrary script execution during the CLI install.
machine # [   16.143866] mediawiki-init-start[1025]: Warning: Because of a connection error, it was not possibly to verify that images in your uploads directory, respond with the HTTP header X-Content-Type-Options: nosniff to protect browsers from potentially unsafe files. It is highly recommended to configure appropriate response headers on your webserver before enabling uploads.
machine # [   16.156687] mediawiki-init-start[1025]: The environment has been checked. You can install MediaWiki.
machine # [   16.183323] mediawiki-init-start[1025]: Including extensions... done
machine # [   16.389207] mediawiki-init-start[1025]: Setting up database... done
machine # [   16.490387] mediawiki-init-start[1025]: Creating tables... done
machine # [   16.524873] mediawiki-init-start[1025]: Creating search index... done
machine # [   16.544633] mediawiki-init-start[1025]: Initializing statistics... done
machine # [   16.559316] mediawiki-init-start[1025]: Populating default interwiki table... done
machine # [   16.576375] mediawiki-init-start[1025]: Prevent running unneeded updates... done
machine # [   16.873325] mediawiki-init-start[1025]: Restoring MediaWiki services... done
machine # [   17.552423] mediawiki-init-start[1025]: Creating main page with default content... done
machine # [   17.711221] mediawiki-init-start[1025]: Creating administrator user account... done
machine # [   17.714677] mediawiki-init-start[1025]: Database was successfully set up
machine # [   17.721205] mediawiki-init-start[1025]: MediaWiki has been successfully installed. You can now visit <http://localhost/> to view your wiki. If you have questions, check out our frequently asked questions list: <https://www.mediawiki.org/wiki/Special:MyLanguage/Manual:FAQ> or use one of the support forums linked on that page.
machine # [   17.928892] dhcpcd[746]: eth0: leased 10.0.2.15 for 86400 seconds
machine # [   17.934307] dhcpcd[746]: eth0: adding route to 10.0.2.0/24
machine # [   17.940350] dhcpcd[746]: eth0: adding default route via 10.0.2.2
machine # [   18.126551] systemd[1]: Started DHCP Client.
machine # [   18.610396] mediawiki-init-start[1060]: MediaWiki 1.45.0 Updater
machine # [   18.614288] mediawiki-init-start[1060]: Skipping checking whether external dependencies are up to date, proceed at your own risk
machine # [   18.647667] mediawiki-init-start[1060]: Going to run database updates for mediawiki
machine # [   18.651510] mediawiki-init-start[1060]: Using SQLite file: '/var/lib/mediawiki/data/mediawiki.sqlite'
machine # [   18.656490] mediawiki-init-start[1060]: Depending on the size of your database this may take a while!
machine # [   18.660256] mediawiki-init-start[1060]: ...user_autocreate_serial table already exists.
machine # [   18.741420] mediawiki-init-start[1060]: Modifying ir_ipb_id field of table ipblocks_restrictions...done.
machine # [   18.755751] mediawiki-init-start[1060]: ...ipblocks table does not exist, skipping modify field patch.
machine # [   18.831561] mediawiki-init-start[1060]: Modifying user_editcount field of table user...done.
machine # [   18.844474] mediawiki-init-start[1060]: Running MigrateRevisionActorTemp...
machine # [   18.849307] mediawiki-init-start[1060]: revision_actor_temp does not exist, so nothing to do.
machine # [   18.867483] mediawiki-init-start[1060]: done.
machine # [   18.869654] mediawiki-init-start[1060]: ...revision_actor_temp doesn't exist.
machine # [   18.873468] mediawiki-init-start[1060]: Running UpdateRestrictions...
machine # [   18.876852] mediawiki-init-start[1060]: Migration is not needed.
machine # [   18.881194] mediawiki-init-start[1060]: done.
machine # [   18.883895] mediawiki-init-start[1060]: ...page table does not contain page_restrictions field.
machine # [   18.888383] mediawiki-init-start[1060]: Running migrateLinksTable.php on templatelinks...
machine # [   18.891470] mediawiki-init-start[1060]: Old fields don't exist. There is no need to run this script
machine # [   18.900196] mediawiki-init-start[1060]: done.
machine # [   18.902152] mediawiki-init-start[1060]: ...tl_namespace field does not exist in templatelinks table, skipping modify field patch.
machine # [   18.906511] mediawiki-init-start[1060]: ...templatelinks table does not contain tl_title field.
machine # [   18.910761] mediawiki-init-start[1060]: ...have el_to_path field in externallinks table.
machine # [   18.928669] mediawiki-init-start[1060]: Adding user_is_temp field to table user...done.
machine # [   18.931969] mediawiki-init-start[1060]: Running MigrateRevisionCommentTemp...
machine # [   18.935836] mediawiki-init-start[1060]: revision_comment_temp does not exist, so nothing to do.
machine # [   18.948609] mediawiki-init-start[1060]: done.
machine # [   18.950804] mediawiki-init-start[1060]: ...revision_comment_temp doesn't exist.
machine # [   18.954491] mediawiki-init-start[1060]: Running MigrateExternallinks...
machine # [   18.957453] mediawiki-init-start[1060]: Old fields don't exist. There is no need to run this script
machine # [   18.967250] mediawiki-init-start[1060]: done.
machine # [   18.969396] mediawiki-init-start[1060]: ...el_to field does not exist in externallinks table, skipping modify field patch.
machine # [   18.974394] mediawiki-init-start[1060]: ...have pl_target_id field in pagelinks table.
machine # [   18.977552] mediawiki-init-start[1060]: ...externallinks table does not contain el_to field.
machine # [   18.980602] mediawiki-init-start[1060]: Running FixInconsistentRedirects...
machine # [   18.983452] mediawiki-init-start[1060]: Fixing inconsistent redirects ...
machine # [   18.986015] mediawiki-init-start[1060]: Estimated redirect page count: 0
machine # [   18.988902] mediawiki-init-start[1060]: 0/0
machine # [   18.990699] mediawiki-init-start[1060]: Done, updated 0 of 0 rows.
machine # [   18.994211] mediawiki-init-start[1060]: done.
machine # [   19.090615] mediawiki-init-start[1060]: Modifying img_size field of table image...done.
machine # [   19.219628] mediawiki-init-start[1060]: Modifying fa_size field of table filearchive...done.
machine # [   19.330638] mediawiki-init-start[1060]: Modifying oi_size field of table oldimage...done.
machine # [   19.424195] mediawiki-init-start[1060]: Modifying us_size field of table uploadstash...done.
machine # [   19.437884] mediawiki-init-start[1060]: ...have uas_year field in user_autocreate_serial table.
machine # [   19.440961] mediawiki-init-start[1060]: ...block_target table already exists.
machine # [   19.444112] mediawiki-init-start[1060]: ...cl_collation_ext key doesn't exist.
machine # [   19.446465] mediawiki-init-start[1060]: Running PopulateUserIsTemp...
machine # [   19.464248] mediawiki-init-start[1060]: done.
machine # [   19.466814] mediawiki-init-start[1060]: ...site_type key doesn't exist.
machine # [   19.469685] mediawiki-init-start[1060]: ...iwl_prefix_from_title key doesn't exist.
machine # [   19.472674] mediawiki-init-start[1060]: Running migrateLinksTable.php on pagelinks...
machine # [   19.475562] mediawiki-init-start[1060]: Old fields don't exist. There is no need to run this script
machine # [   19.484277] mediawiki-init-start[1060]: done.
machine # [   19.580520] mediawiki-init-start[1060]: Modifying rev_id field of table revision...done.
machine # [   19.690205] mediawiki-init-start[1060]: Modifying ct_rc_id field of table change_tag...done.
machine # [   19.703680] mediawiki-init-start[1060]: Running MigrateBlocks...
machine # [   19.707912] mediawiki-init-start[1060]: No ipblocks table, skipping migration to block_target.
machine # [   19.721568] mediawiki-init-start[1060]: done.
machine # [   19.723908] mediawiki-init-start[1060]: ...ipblocks doesn't exist.
machine # [   19.726967] mediawiki-init-start[1060]: ...pagelinks table does not contain pl_title field.
machine # [   19.730685] mediawiki-init-start[1060]: ...file table already exists.
machine # [   19.733614] mediawiki-init-start[1060]: ...have cl_target_id field in categorylinks table.
machine # [   19.736810] mediawiki-init-start[1060]: ...collation table already exists.
machine # [   19.739816] mediawiki-init-start[1060]: ...module_deps doesn't exist.
machine # [   19.742685] mediawiki-init-start[1060]: ...existencelinks table already exists.
machine # [   19.746239] mediawiki-init-start[1060]: Running FixWrongPasswordPrefixes...
machine # [   19.749418] mediawiki-init-start[1060]: Wrongly prefixed user password hashes, if present, have been fixed.
machine # [   19.764126] mediawiki-init-start[1060]: done.
machine # [   19.766155] mediawiki-init-start[1060]: ...index cl_timestamp_id already set on categorylinks table.
machine # [   19.769777] mediawiki-init-start[1060]: Running migrateLinksTable.php on categorylinks...
machine # [   19.772719] mediawiki-init-start[1060]: Old fields don't exist. There is no need to run this script
machine # [   19.781385] mediawiki-init-start[1060]: done.
machine # [   19.784989] mediawiki-init-start[1060]: Running updateCollation.php --only-migrate-normalization...
machine # [   19.791219] mediawiki-init-start[1060]: The cl_collation column appears to already be normalized. Skipping.
machine # [   19.810206] mediawiki-init-start[1060]: done.
machine # [   19.812112] mediawiki-init-start[1060]: ...primary key already set on categorylinks table.
machine # [   19.816204] mediawiki-init-start[1060]: ...index rc_source_name_timestamp already set on recentchanges table.
machine # [   19.819803] mediawiki-init-start[1060]: ...index rc_name_source_patrolled_timestamp already set on recentchanges table.
machine # [   19.823908] mediawiki-init-start[1060]: ...recentchanges table does not contain rc_new field.
machine # [   19.827454] mediawiki-init-start[1060]: ...categorylinks table does not contain cl_to field.
machine # [   19.831510] mediawiki-init-start[1060]: Updating category collations...
machine # [   19.834428] mediawiki-init-start[1060]: Selecting next 100 pages from cl_from = 0... processing... 0 done.
machine # [   19.837867] mediawiki-init-start[1060]: 0 rows processed
machine # [   19.840369] mediawiki-init-start[1060]: ...done.
machine # [   19.845237] mediawiki-init-start[1060]: ...site_stats is populated...done.
machine # [   19.867636] mediawiki-init-start[1060]: Checking existence of old default messages...done.
machine # [   19.887743] mediawiki-init-start[1060]: Adding empty categories with description pages...
machine # [   19.891480] mediawiki-init-start[1060]: Removing empty categories without description pages...
machine # [   19.894966] mediawiki-init-start[1060]: Category cleanup complete.
machine # [   19.915673] mediawiki-init-start[1060]: Fixing log entries with log_title starting with 'User:#'
machine # [   19.919184] mediawiki-init-start[1060]: done.
machine # [   20.123872] mediawiki-init-start[1060]: Purging caches...
machine # [   20.126402] mediawiki-init-start[1060]: Done in 1.3 s.
machine # [   20.173339] systemd[1]: mediawiki-init.service: Deactivated successfully.
machine # [   20.178795] systemd[1]: Finished mediawiki-init.service.
machine # [   20.185296] systemd[1]: mediawiki-init.service: Consumed 1.640s CPU time, 105.3M memory peak, 7.3M written to disk, 1.5K incoming IP traffic, 559B outgoing IP traffic.
machine # [   20.193148] systemd[1]: Starting PHP FastCGI Process Manager service for pool mediawiki...
machine # [   20.376807] php-fpm[1129]: [17-Jan-2026 03:03:06] NOTICE: systemd watchdog configured to 7.5sec
machine # [   20.391222] php-fpm[1129]: [NOTICE] fpm is running, pid 1129
machine # [   20.402455] php-fpm[1129]: [NOTICE] ready to handle connections
machine # [   20.408352] systemd[1]: Started PHP FastCGI Process Manager service for pool mediawiki.
machine # [   20.411960] php-fpm[1129]: [NOTICE] systemd monitor interval set to 7500ms
machine # [   20.415294] systemd[1]: Reached target PHP FastCGI Process manager pools target.
machine # [   20.418240] systemd[1]: Reached target Multi-User System.
machine # [   20.420829] systemd[1]: Startup finished in 5.519s (kernel) + 14.879s (userspace) = 20.399s.
machine: (finished: waiting for unit phpfpm-mediawiki.service, in 22.78 seconds)
machine: must succeed: curl -fL http://localhost/
machine #   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
machine #                                  Dload  Upload   Total   Spent    Left  Speed
machine #   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:01 --:--:--     0  0     0   0     0   0     0     0     0  --:--:--  0:00:01 --:--:--     0
machine #   0     0   0     0   0     0     0     0  --:--:--  0:00:01 --:--:--     0
machine # curl: (22) The requested URL returned error: 500
machine: output: 
!!! Traceback (most recent call last):
!!!   File "<string>", line 5, in <module>
!!!     page = machine.succeed("curl -fL http://localhost/")
!!! 
!!! RequestedAssertionFailed: command `curl -fL http://localhost/` failed (exit code 22)
cleanup
kill machine (pid 9)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/qzc04a3npl70cyyy6flnnrb2ig3kayxm-python3-3.13.11/bin/python3.13)
vde_switch: EOF data port: Interrupted system call
kill vlan (pid 7)
vde_switch: Caught signal 15, cleaning up and exiting
(finished: cleanup, in 0.00 seconds)
```
