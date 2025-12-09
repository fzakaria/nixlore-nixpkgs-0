From: "tetov" <tetov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/karakeep: add nixosTest
Date: Tue, 09 Dec 2025 16:00:47 +0000
Message-ID: <469254.c3633027257@nixpkgs.nixlore.dev>
In-Reply-To: <469254@nixpkgs.nixlore.dev>
References: <469254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469254#issuecomment-3633027257
X-GitHub-Login: tetov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reduced to 1 host as @Aleksanaa suggested.

Here are the logs @HritwikSinghal:

test logs
```
-*- mode: compilation; default-directory: "~/src/nixpkgs/" -*-
Compilation started at Tue Dec  9 16:53:49

nix build .#nixosTests.karakeep -L --rebuild
warning: Git tree '/home/tetov/src/nixpkgs' is dirty
vm-test-run-karakeep> Machine state will be reset. To keep it, pass --keep-vm-state
vm-test-run-karakeep> start all VLans
vm-test-run-karakeep> start vlan
vm-test-run-karakeep> running vlan (pid 9; ctl /build/vde1.ctl)
vm-test-run-karakeep> (finished: start all VLans, in 0.01 seconds)
vm-test-run-karakeep> Test will time out and terminate in 3600 seconds
vm-test-run-karakeep> run the VM test script
vm-test-run-karakeep> additionally exposed symbols:
vm-test-run-karakeep>     karakeep_server,
vm-test-run-karakeep>     vlan1,
vm-test-run-karakeep>     start_all, test_script, machines, vlans, driver, log, os, create_machine, subtest, run_tests, join_all, retry, serial_stdout_off, serial_stdout_on, polling_condition, Machine, t
vm-test-run-karakeep> karakeep_server: waiting for unit karakeep-web
vm-test-run-karakeep> karakeep_server: waiting for the VM to finish booting
vm-test-run-karakeep> karakeep_server: starting vm
vm-test-run-karakeep> mke2fs 1.47.2 (1-Jan-2025)
vm-test-run-karakeep> karakeep_server # Disk image do not exist, creating the virtualisation disk image...
vm-test-run-karakeep> karakeep_server # Formatting '/build/vm-state-karakeep_server/tmp.mTi2Wruhvv', fmt=raw size=1073741824
vm-test-run-karakeep> karakeep_server: QEMU running (pid 11)
vm-test-run-karakeep> karakeep_server # Discarding device blocks: done
vm-test-run-karakeep> karakeep_server # Creating filesystem with 262144 4k blocks and 65536 inodes
vm-test-run-karakeep> karakeep_server # Filesystem UUID: ed57e857-69a2-4599-a080-fea77cb93b5b
vm-test-run-karakeep> karakeep_server # Superblock backups stored on blocks:
vm-test-run-karakeep> karakeep_server #         32768, 98304, 163840, 229376
vm-test-run-karakeep> karakeep_server # 
vm-test-run-karakeep> karakeep_server # Allocating group tables: done
vm-test-run-karakeep> karakeep_server # Writing inode tables: done
vm-test-run-karakeep> karakeep_server # Creating journal (8192 blocks): done
vm-test-run-karakeep> karakeep_server # Writing superblocks and filesystem accounting information: done
vm-test-run-karakeep> karakeep_server # 
vm-test-run-karakeep> karakeep_server # Virtualisation disk image created.
vm-test-run-karakeep> karakeep_server # cSeaBIOS (version rel-1.16.3-0-ga6ed6b701f0a-prebuilt.qemu.org)
vm-test-run-karakeep> karakeep_server # 
vm-test-run-karakeep> karakeep_server # 
vm-test-run-karakeep> karakeep_server # iPXE (http://ipxe.org) 00:03.0 CA00 PCI2.10 PnP PMM+3EFD0950+3EF30950 CA00
vm-test-run-karakeep> karakeep_server # Press Ctrl-B to configure iPXE (PCI 00:03.0)...
vm-test-run-karakeep> karakeep_server # 
vm-test-run-karakeep> karakeep_server # 
vm-test-run-karakeep> karakeep_server # 
vm-test-run-karakeep> karakeep_server # 
vm-test-run-karakeep> karakeep_server # iPXE (http://ipxe.org) 00:09.0 CB00 PCI2.10 PnP PMM 3EFD0950 3EF30950 CB00
vm-test-run-karakeep> karakeep_server # Press Ctrl-B to configure iPXE (PCI 00:09.0)...
vm-test-run-karakeep> karakeep_server # 
vm-test-run-karakeep> karakeep_server # 
vm-test-run-karakeep> karakeep_server # Booting from ROM...
vm-test-run-karakeep> karakeep_server # Probing EDD (edd=off to disable)... ok
vm-test-run-karakeep> karakeep_server # c[    0.000000] Linux version 6.12.35 (nixbld@localhost) (gcc (GCC) 14.3.0, GNU ld (GNU Binutils) 2.44) #1-NixOS SMP PREEMPT_DYNAMIC Fri Jun 27 10:11:46 UTC 2025
vm-test-run-karakeep> karakeep_server # [    0.000000] Command line: console=ttyS0 console=tty0 panic=1 boot.panic_on_fail clocksource=acpi_pm loglevel=7 net.ifnames=0 lsm=landlock,yama,bpf init=/nix/store/nw4ivvgx59aq73qgwp0da6man96dwjjn-nixos-system-karakeep_server-test/init regInfo=/nix/store/cnzrv91nw1bffw2n8mzamq22016qk62j-closure-info/registration console=ttyS0,115200n8 console=tty0
vm-test-run-karakeep> karakeep_server # [    0.000000] BIOS-provided physical RAM map:
vm-test-run-karakeep> karakeep_server # [    0.000000] BIOS-e820: [mem 0x0000000000000000-0x000000000009fbff] usable
vm-test-run-karakeep> karakeep_server # [    0.000000] BIOS-e820: [mem 0x000000000009fc00-0x000000000009ffff] reserved
vm-test-run-karakeep> karakeep_server # [    0.000000] BIOS-e820: [mem 0x00000000000f0000-0x00000000000fffff] reserved
vm-test-run-karakeep> karakeep_server # [    0.000000] BIOS-e820: [mem 0x0000000000100000-0x000000003ffdafff] usable
vm-test-run-karakeep> karakeep_server # [    0.000000] BIOS-e820: [mem 0x000000003ffdb000-0x000000003fffffff] reserved
vm-test-run-karakeep> karakeep_server # [    0.000000] BIOS-e820: [mem 0x00000000feffc000-0x00000000feffffff] reserved
vm-test-run-karakeep> karakeep_server # [    0.000000] BIOS-e820: [mem 0x00000000fffc0000-0x00000000ffffffff] reserved
vm-test-run-karakeep> karakeep_server # [    0.000000] NX (Execute Disable) protection: active
vm-test-run-karakeep> karakeep_server # [    0.000000] APIC: Static calls initialized
vm-test-run-karakeep> karakeep_server # [    0.000000] SMBIOS 2.8 present.
vm-test-run-karakeep> karakeep_server # [    0.000000] DMI: QEMU Standard PC (i440FX + PIIX, 1996), BIOS rel-1.16.3-0-ga6ed6b701f0a-prebuilt.qemu.org 04/01/2014
vm-test-run-karakeep> karakeep_server # [    0.000000] DMI: Memory slots populated: 1/1
vm-test-run-karakeep> karakeep_server # [    0.000000] Hypervisor detected: KVM
vm-test-run-karakeep> karakeep_server # [    0.000000] kvm-clock: Using msrs 4b564d01 and 4b564d00
vm-test-run-karakeep> karakeep_server # [    0.000001] kvm-clock: using sched offset of 736979887 cycles
vm-test-run-karakeep> karakeep_server # [    0.000004] clocksource: kvm-clock: mask: 0xffffffffffffffff max_cycles: 0x1cd42e4dffb, max_idle_ns: 881590591483 ns
vm-test-run-karakeep> karakeep_server # [    0.000010] tsc: Detected 1799.996 MHz processor
vm-test-run-karakeep> karakeep_server # [    0.002191] last_pfn = 0x3ffdb max_arch_pfn = 0x400000000
vm-test-run-karakeep> karakeep_server # [    0.002239] MTRR map: 4 entries (3 fixed + 1 variable; max 19), built from 8 variable MTRRs
vm-test-run-karakeep> karakeep_server # [    0.002244] x86/PAT: Configuration [0-7]: WB  WC  UC- UC  WB  WP  UC- WT
vm-test-run-karakeep> karakeep_server # [    0.016106] found SMP MP-table at [mem 0x000f5430-0x000f543f]
vm-test-run-karakeep> karakeep_server # [    0.016132] Using GB pages for direct mapping
vm-test-run-karakeep> karakeep_server # [    0.016329] RAMDISK: [mem 0x3f494000-0x3ffcffff]
vm-test-run-karakeep> karakeep_server # [    0.016340] ACPI: Early table checksum verification disabled
vm-test-run-karakeep> karakeep_server # [    0.016344] ACPI: RSDP 0x00000000000F5250 000014 (v00 BOCHS )
vm-test-run-karakeep> karakeep_server # [    0.016351] ACPI: RSDT 0x000000003FFE23D9 000034 (v01 BOCHS  BXPC     00000001 BXPC 00000001)
vm-test-run-karakeep> karakeep_server # [    0.016361] ACPI: FACP 0x000000003FFE228D 000074 (v01 BOCHS  BXPC     00000001 BXPC 00000001)
vm-test-run-karakeep> karakeep_server # [    0.016373] ACPI: DSDT 0x000000003FFE0040 00224D (v01 BOCHS  BXPC     00000001 BXPC 00000001)
vm-test-run-karakeep> karakeep_server # [    0.016380] ACPI: FACS 0x000000003FFE0000 000040
vm-test-run-karakeep> karakeep_server # [    0.016385] ACPI: APIC 0x000000003FFE2301 000078 (v03 BOCHS  BXPC     00000001 BXPC 00000001)
vm-test-run-karakeep> karakeep_server # [    0.016390] ACPI: HPET 0x000000003FFE2379 000038 (v01 BOCHS  BXPC     00000001 BXPC 00000001)
vm-test-run-karakeep> karakeep_server # [    0.016396] ACPI: WAET 0x000000003FFE23B1 000028 (v01 BOCHS  BXPC     00000001 BXPC 00000001)
vm-test-run-karakeep> karakeep_server # [    0.016400] ACPI: Reserving FACP table memory at [mem 0x3ffe228d-0x3ffe2300]
vm-test-run-karakeep> karakeep_server # [    0.016403] ACPI: Reserving DSDT table memory at [mem 0x3ffe0040-0x3ffe228c]
vm-test-run-karakeep> karakeep_server # [    0.016404] ACPI: Reserving FACS table memory at [mem 0x3ffe0000-0x3ffe003f]
vm-test-run-karakeep> karakeep_server # [    0.016405] ACPI: Reserving APIC table memory at [mem 0x3ffe2301-0x3ffe2378]
vm-test-run-karakeep> karakeep_server # [    0.016406] ACPI: Reserving HPET table memory at [mem 0x3ffe2379-0x3ffe23b0]
vm-test-run-karakeep> karakeep_server # [    0.016407] ACPI: Reserving WAET table memory at [mem 0x3ffe23b1-0x3ffe23d8]
vm-test-run-karakeep> karakeep_server # [    0.017031] No NUMA configuration found
vm-test-run-karakeep> karakeep_server # [    0.017033] Faking a node at [mem 0x0000000000000000-0x000000003ffdafff]
vm-test-run-karakeep> karakeep_server # [    0.017039] NODE_DATA(0) allocated [mem 0x3ffd58c0-0x3ffdadff]
vm-test-run-karakeep> karakeep_server # [    0.017130] Zone ranges:
vm-test-run-karakeep> karakeep_server # [    0.017131]   DMA      [mem 0x0000000000001000-0x0000000000ffffff]
vm-test-run-karakeep> karakeep_server # [    0.017134]   DMA32    [mem 0x0000000001000000-0x000000003ffdafff]
vm-test-run-karakeep> karakeep_server # [    0.017137]   Normal   empty
vm-test-run-karakeep> karakeep_server # [    0.017138]   Device   empty
vm-test-run-karakeep> karakeep_server # [    0.017139] Movable zone start for each node
vm-test-run-karakeep> karakeep_server # [    0.017140] Early memory node ranges
vm-test-run-karakeep> karakeep_server # [    0.017141]   node   0: [mem 0x0000000000001000-0x000000000009efff]
vm-test-run-karakeep> karakeep_server # [    0.017143]   node   0: [mem 0x0000000000100000-0x000000003ffdafff]
vm-test-run-karakeep> karakeep_server # [    0.017145] Initmem setup node 0 [mem 0x0000000000001000-0x000000003ffdafff]
vm-test-run-karakeep> karakeep_server # [    0.017426] On node 0, zone DMA: 1 pages in unavailable ranges
vm-test-run-karakeep> karakeep_server # [    0.017664] On node 0, zone DMA: 97 pages in unavailable ranges
vm-test-run-karakeep> karakeep_server # [    0.045852] On node 0, zone DMA32: 37 pages in unavailable ranges
vm-test-run-karakeep> karakeep_server # [    0.047283] ACPI: PM-Timer IO Port: 0x608
vm-test-run-karakeep> karakeep_server # [    0.047311] ACPI: LAPIC_NMI (acpi_id[0xff] dfl dfl lint[0x1])
vm-test-run-karakeep> karakeep_server # [    0.047359] IOAPIC[0]: apic_id 0, version 17, address 0xfec00000, GSI 0-23
vm-test-run-karakeep> karakeep_server # [    0.047365] ACPI: INT_SRC_OVR (bus 0 bus_irq 0 global_irq 2 dfl dfl)
vm-test-run-karakeep> karakeep_server # [    0.047368] ACPI: INT_SRC_OVR (bus 0 bus_irq 5 global_irq 5 high level)
vm-test-run-karakeep> karakeep_server # [    0.047371] ACPI: INT_SRC_OVR (bus 0 bus_irq 9 global_irq 9 high level)
vm-test-run-karakeep> karakeep_server # [    0.047372] ACPI: INT_SRC_OVR (bus 0 bus_irq 10 global_irq 10 high level)
vm-test-run-karakeep> karakeep_server # [    0.047374] ACPI: INT_SRC_OVR (bus 0 bus_irq 11 global_irq 11 high level)
vm-test-run-karakeep> karakeep_server # [    0.047383] ACPI: Using ACPI (MADT) for SMP configuration information
vm-test-run-karakeep> karakeep_server # [    0.047385] ACPI: HPET id: 0x8086a201 base: 0xfed00000
vm-test-run-karakeep> karakeep_server # [    0.047392] TSC deadline timer available
vm-test-run-karakeep> karakeep_server # [    0.047401] CPU topo: Max. logical packages:   1
vm-test-run-karakeep> karakeep_server # [    0.047402] CPU topo: Max. logical dies:       1
vm-test-run-karakeep> karakeep_server # [    0.047403] CPU topo: Max. dies per package:   1
vm-test-run-karakeep> karakeep_server # [    0.047410] CPU topo: Max. threads per core:   1
vm-test-run-karakeep> karakeep_server # [    0.047411] CPU topo: Num. cores per package:     1
vm-test-run-karakeep> karakeep_server # [    0.047412] CPU topo: Num. threads per package:   1
vm-test-run-karakeep> karakeep_server # [    0.047413] CPU topo: Allowing 1 present CPUs plus 0 hotplug CPUs
vm-test-run-karakeep> karakeep_server # [    0.047442] kvm-guest: APIC: eoi() replaced with kvm_guest_apic_eoi_write()
vm-test-run-karakeep> karakeep_server # [    0.047474] PM: hibernation: Registered nosave memory: [mem 0x00000000-0x00000fff]
vm-test-run-karakeep> karakeep_server # [    0.047477] PM: hibernation: Registered nosave memory: [mem 0x0009f000-0x000fffff]
vm-test-run-karakeep> karakeep_server # [    0.047480] [mem 0x40000000-0xfeffbfff] available for PCI devices
vm-test-run-karakeep> karakeep_server # [    0.047482] Booting paravirtualized kernel on KVM
vm-test-run-karakeep> karakeep_server # [    0.047486] clocksource: refined-jiffies: mask: 0xffffffff max_cycles: 0xffffffff, max_idle_ns: 1910969940391419 ns
vm-test-run-karakeep> karakeep_server # [    0.057146] setup_percpu: NR_CPUS:384 nr_cpumask_bits:1 nr_cpu_ids:1 nr_node_ids:1
vm-test-run-karakeep> karakeep_server # [    0.059817] percpu: Embedded 116 pages/cpu s294912 r65536 d114688 u2097152
vm-test-run-karakeep> karakeep_server # [    0.059898] kvm-guest: PV spinlocks disabled, single CPU
vm-test-run-karakeep> karakeep_server # [    0.059901] Kernel command line: console=ttyS0 console=tty0 panic=1 boot.panic_on_fail clocksource=acpi_pm loglevel=7 net.ifnames=0 lsm=landlock,yama,bpf init=/nix/store/nw4ivvgx59aq73qgwp0da6man96dwjjn-nixos-system-karakeep_server-test/init regInfo=/nix/store/cnzrv91nw1bffw2n8mzamq22016qk62j-closure-info/registration console=ttyS0,115200n8 console=tty0
vm-test-run-karakeep> karakeep_server # [    0.060091] Unknown kernel command line parameters "regInfo=/nix/store/cnzrv91nw1bffw2n8mzamq22016qk62j-closure-info/registration", will be passed to user space.
vm-test-run-karakeep> karakeep_server # [    0.060137] random: crng init done
vm-test-run-karakeep> karakeep_server # [    0.060231] Dentry cache hash table entries: 131072 (order: 8, 1048576 bytes, linear)
vm-test-run-karakeep> karakeep_server # [    0.060772] Inode-cache hash table entries: 65536 (order: 7, 524288 bytes, linear)
vm-test-run-karakeep> karakeep_server # [    0.060853] Fallback order for Node 0: 0
vm-test-run-karakeep> karakeep_server # [    0.060859] Built 1 zonelists, mobility grouping on.  Total pages: 262009
vm-test-run-karakeep> karakeep_server # [    0.060861] Policy zone: DMA32
vm-test-run-karakeep> karakeep_server # [    0.063426] mem auto-init: stack:all(zero), heap alloc:on, heap free:off
vm-test-run-karakeep> karakeep_server # [    0.069311] SLUB: HWalign=64, Order=0-3, MinObjects=0, CPUs=1, Nodes=1
vm-test-run-karakeep> karakeep_server # [    0.071905] allocated 2097152 bytes of page_ext
vm-test-run-karakeep> karakeep_server # [    0.072070] ftrace: allocating 46152 entries in 181 pages
vm-test-run-karakeep> karakeep_server # [    0.084137] ftrace: allocated 181 pages with 5 groups
vm-test-run-karakeep> karakeep_server # [    0.085634] Dynamic Preempt: voluntary
vm-test-run-karakeep> karakeep_server # [    0.086199] rcu: Preemptible hierarchical RCU implementation.
vm-test-run-karakeep> karakeep_server # [    0.086201] rcu:     RCU event tracing is enabled.
vm-test-run-karakeep> karakeep_server # [    0.086201] rcu:     RCU restricting CPUs from NR_CPUS=384 to nr_cpu_ids=1.
vm-test-run-karakeep> karakeep_server # [    0.086204]  Trampoline variant of Tasks RCU enabled.
vm-test-run-karakeep> karakeep_server # [    0.086205]  Rude variant of Tasks RCU enabled.
vm-test-run-karakeep> karakeep_server # [    0.086205]  Tracing variant of Tasks RCU enabled.
vm-test-run-karakeep> karakeep_server # [    0.086206] rcu: RCU calculated value of scheduler-enlistment delay is 100 jiffies.
vm-test-run-karakeep> karakeep_server # [    0.086208] rcu: Adjusting geometry for rcu_fanout_leaf=16, nr_cpu_ids=1
vm-test-run-karakeep> karakeep_server # [    0.086262] RCU Tasks: Setting shift to 0 and lim to 1 rcu_task_cb_adjust=1 rcu_task_cpu_ids=1.
vm-test-run-karakeep> karakeep_server # [    0.086265] RCU Tasks Rude: Setting shift to 0 and lim to 1 rcu_task_cb_adjust=1 rcu_task_cpu_ids=1.
vm-test-run-karakeep> karakeep_server # [    0.086267] RCU Tasks Trace: Setting shift to 0 and lim to 1 rcu_task_cb_adjust=1 rcu_task_cpu_ids=1.
vm-test-run-karakeep> karakeep_server # [    0.096088] NR_IRQS: 24832, nr_irqs: 256, preallocated irqs: 16
vm-test-run-karakeep> karakeep_server # [    0.096422] rcu: srcu_init: Setting srcu_struct sizes based on contention.
vm-test-run-karakeep> karakeep_server # [    0.096641] kfence: initialized - using 2097152 bytes for 255 objects at 0x(____ptrval____)-0x(____ptrval____)
vm-test-run-karakeep> karakeep_server # [    0.106844] Console: colour VGA+ 80x25
vm-test-run-karakeep> karakeep_server # [    0.106849] printk: legacy console [tty0] enabled
vm-test-run-karakeep> karakeep_server # [    0.159516] printk: legacy console [ttyS0] enabled
vm-test-run-karakeep> karakeep_server # [    0.417470] ACPI: Core revision 20240827
vm-test-run-karakeep> karakeep_server # [    0.420087] clocksource: hpet: mask: 0xffffffff max_cycles: 0xffffffff, max_idle_ns: 19112604467 ns
vm-test-run-karakeep> karakeep_server # [    0.424571] APIC: Switch to symmetric I/O mode setup
vm-test-run-karakeep> karakeep_server # [    0.427350] x2apic enabled
vm-test-run-karakeep> karakeep_server # [    0.429248] APIC: Switched APIC routing to: physical x2apic
vm-test-run-karakeep> karakeep_server # [    0.434305] ..TIMER: vector=0x30 apic1=0 pin1=2 apic2=-1 pin2=-1
vm-test-run-karakeep> karakeep_server # [    0.437375] clocksource: tsc-early: mask: 0xffffffffffffffff max_cycles: 0x19f225e0365, max_idle_ns: 440795255742 ns
vm-test-run-karakeep> karakeep_server # [    0.442927] Calibrating delay loop (skipped) preset value.. 3599.99 BogoMIPS (lpj=1799996)
vm-test-run-karakeep> karakeep_server # [    0.445179] x86/cpu: User Mode Instruction Prevention (UMIP) activated
vm-test-run-karakeep> karakeep_server # [    0.447206] Last level iTLB entries: 4KB 0, 2MB 0, 4MB 0
vm-test-run-karakeep> karakeep_server # [    0.448940] Last level dTLB entries: 4KB 0, 2MB 0, 4MB 0, 1GB 0
vm-test-run-karakeep> karakeep_server # [    0.450949] Spectre V1 : Mitigation: usercopy/swapgs barriers and __user pointer sanitization
vm-test-run-karakeep> karakeep_server # [    0.451931] Spectre V2 : Spectre BHI mitigation: SW BHB clearing on syscall and VM exit
vm-test-run-karakeep> karakeep_server # [    0.453933] Spectre V2 : Mitigation: Enhanced / Automatic IBRS
vm-test-run-karakeep> karakeep_server # [    0.455933] Spectre V2 : Spectre v2 / PBRSB-eIBRS: Retire a single CALL on VMEXIT
vm-test-run-karakeep> karakeep_server # [    0.457937] RETBleed: Mitigation: Enhanced IBRS
vm-test-run-karakeep> karakeep_server # [    0.458934] Spectre V2 : mitigation: Enabling conditional Indirect Branch Prediction Barrier
vm-test-run-karakeep> karakeep_server # [    0.460929] Speculative Store Bypass: Mitigation: Speculative Store Bypass disabled via prctl
vm-test-run-karakeep> karakeep_server # [    0.462942] MMIO Stale Data: Mitigation: Clear CPU buffers
vm-test-run-karakeep> karakeep_server # [    0.463929] SRBDS: Unknown: Dependent on hypervisor status
vm-test-run-karakeep> karakeep_server # [    0.465933] ITS: Mitigation: Aligned branch/return thunks
vm-test-run-karakeep> karakeep_server # [    0.467973] x86/fpu: Supporting XSAVE feature 0x001: 'x87 floating point registers'
vm-test-run-karakeep> karakeep_server # [    0.469927] x86/fpu: Supporting XSAVE feature 0x002: 'SSE registers'
vm-test-run-karakeep> karakeep_server # [    0.471927] x86/fpu: Supporting XSAVE feature 0x004: 'AVX registers'
vm-test-run-karakeep> karakeep_server # [    0.473930] x86/fpu: Supporting XSAVE feature 0x008: 'MPX bounds registers'
vm-test-run-karakeep> karakeep_server # [    0.475926] x86/fpu: Supporting XSAVE feature 0x010: 'MPX CSR'
vm-test-run-karakeep> karakeep_server # [    0.477925] x86/fpu: xstate_offset[2]:  576, xstate_sizes[2]:  256
vm-test-run-karakeep> karakeep_server # [    0.479931] x86/fpu: xstate_offset[3]:  832, xstate_sizes[3]:   64
vm-test-run-karakeep> karakeep_server # [    0.480930] x86/fpu: xstate_offset[4]:  896, xstate_sizes[4]:   64
vm-test-run-karakeep> karakeep_server # [    0.482936] x86/fpu: Enabled xstate features 0x1f, context size is 960 bytes, using 'compacted' format.
vm-test-run-karakeep> karakeep_server # [    0.552353] Freeing SMP alternatives memory: 40K
vm-test-run-karakeep> karakeep_server # [    0.552930] pid_max: default: 32768 minimum: 301
vm-test-run-karakeep> karakeep_server # [    0.554082] LSM: initializing lsm=capability,landlock,yama,bpf
vm-test-run-karakeep> karakeep_server # [    0.557045] landlock: Up and running.
vm-test-run-karakeep> karakeep_server # [    0.557926] Yama: becoming mindful.
vm-test-run-karakeep> karakeep_server # [    0.561073] LSM support for eBPF active
vm-test-run-karakeep> karakeep_server # [    0.562091] Mount-cache hash table entries: 2048 (order: 2, 16384 bytes, linear)
vm-test-run-karakeep> karakeep_server # [    0.563953] Mountpoint-cache hash table entries: 2048 (order: 2, 16384 bytes, linear)
vm-test-run-karakeep> karakeep_server # [    0.568198] smpboot: CPU0: Intel(R) Core(TM) i5-8265U CPU @ 1.60GHz (family: 0x6, model: 0x8e, stepping: 0xc)
vm-test-run-karakeep> karakeep_server # [    0.570904] Performance Events: Skylake events, full-width counters, Intel PMU driver.
vm-test-run-karakeep> karakeep_server # [    0.571935] ... version:                2
vm-test-run-karakeep> karakeep_server # [    0.572928] ... bit width:              48
vm-test-run-karakeep> karakeep_server # [    0.573963] ... generic registers:      4
vm-test-run-karakeep> karakeep_server # [    0.574933] ... value mask:             0000ffffffffffff
vm-test-run-karakeep> karakeep_server # [    0.575947] ... max period:             00007fffffffffff
vm-test-run-karakeep> karakeep_server # [    0.576944] ... fixed-purpose events:   3
vm-test-run-karakeep> karakeep_server # [    0.577937] ... event mask:             000000070000000f
vm-test-run-karakeep> karakeep_server # [    0.579214] signal: max sigframe size: 2032
vm-test-run-karakeep> karakeep_server # [    0.580068] rcu: Hierarchical SRCU implementation.
vm-test-run-karakeep> karakeep_server # [    0.580943] rcu:     Max phase no-delay instances is 400.
vm-test-run-karakeep> karakeep_server # [    0.586111] smp: Bringing up secondary CPUs ...
vm-test-run-karakeep> karakeep_server # [    0.586952] smp: Brought up 1 node, 1 CPU
vm-test-run-karakeep> karakeep_server # [    0.587932] smpboot: Total of 1 processors activated (3599.99 BogoMIPS)
vm-test-run-karakeep> karakeep_server # [    0.589483] Memory: 960868K/1048036K available (18432K kernel code, 2636K rwdata, 13020K rodata, 3432K init, 4612K bss, 80088K reserved, 0K cma-reserved)
vm-test-run-karakeep> karakeep_server # [    0.591644] devtmpfs: initialized
vm-test-run-karakeep> karakeep_server # [    0.593116] x86/mm: Memory block size: 128MB
vm-test-run-karakeep> karakeep_server # [    0.594836] clocksource: jiffies: mask: 0xffffffff max_cycles: 0xffffffff, max_idle_ns: 1911260446275000 ns
vm-test-run-karakeep> karakeep_server # [    0.596011] futex hash table entries: 256 (order: 2, 16384 bytes, linear)
vm-test-run-karakeep> karakeep_server # [    0.597230] pinctrl core: initialized pinctrl subsystem
vm-test-run-karakeep> karakeep_server # [    0.598643] PM: RTC time: 15:54:05, date: 2025-12-09
vm-test-run-karakeep> karakeep_server # [    0.603436] NET: Registered PF_NETLINK/PF_ROUTE protocol family
vm-test-run-karakeep> karakeep_server # [    0.605842] DMA: preallocated 128 KiB GFP_KERNEL pool for atomic allocations
vm-test-run-karakeep> karakeep_server # [    0.607038] DMA: preallocated 128 KiB GFP_KERNEL|GFP_DMA pool for atomic allocations
vm-test-run-karakeep> karakeep_server # [    0.608104] DMA: preallocated 128 KiB GFP_KERNEL|GFP_DMA32 pool for atomic allocations
vm-test-run-karakeep> karakeep_server # [    0.608962] audit: initializing netlink subsys (disabled)
vm-test-run-karakeep> karakeep_server # [    0.610202] audit: type=2000 audit(1765295645.436:1): state=initialized audit_enabled=0 res=1
vm-test-run-karakeep> karakeep_server # [    0.612424] thermal_sys: Registered thermal governor 'bang_bang'
vm-test-run-karakeep> karakeep_server # [    0.612431] thermal_sys: Registered thermal governor 'step_wise'
vm-test-run-karakeep> karakeep_server # [    0.613983] thermal_sys: Registered thermal governor 'user_space'
vm-test-run-karakeep> karakeep_server # [    0.615029] cpuidle: using governor menu
vm-test-run-karakeep> karakeep_server # [    0.617111] acpiphp: ACPI Hot Plug PCI Controller Driver version: 0.5
vm-test-run-karakeep> karakeep_server # [    0.618545] PCI: Using configuration type 1 for base access
vm-test-run-karakeep> karakeep_server # [    0.620437] kprobes: kprobe jump-optimization is enabled. All kprobes are optimized if possible.
vm-test-run-karakeep> karakeep_server # [    0.669979] HugeTLB: registered 1.00 GiB page size, pre-allocated 0 pages
vm-test-run-karakeep> karakeep_server # [    0.670927] HugeTLB: 16380 KiB vmemmap can be freed for a 1.00 GiB page
vm-test-run-karakeep> karakeep_server # [    0.671932] HugeTLB: registered 2.00 MiB page size, pre-allocated 0 pages
vm-test-run-karakeep> karakeep_server # [    0.672936] HugeTLB: 28 KiB vmemmap can be freed for a 2.00 MiB page
vm-test-run-karakeep> karakeep_server # [    0.680466] ACPI: Added _OSI(Module Device)
vm-test-run-karakeep> karakeep_server # [    0.681932] ACPI: Added _OSI(Processor Device)
vm-test-run-karakeep> karakeep_server # [    0.684679] ACPI: Added _OSI(Processor Aggregator Device)
vm-test-run-karakeep> karakeep_server # [    0.689569] ACPI: 1 ACPI AML tables successfully acquired and loaded
vm-test-run-karakeep> karakeep_server # [    0.698521] ACPI: Interpreter enabled
vm-test-run-karakeep> karakeep_server # [    0.700671] ACPI: PM: (supports S0 S3 S4 S5)
vm-test-run-karakeep> karakeep_server # [    0.701930] ACPI: Using IOAPIC for interrupt routing
vm-test-run-karakeep> karakeep_server # [    0.702979] PCI: Using host bridge windows from ACPI; if necessary, use "pci=nocrs" and report a bug
vm-test-run-karakeep> karakeep_server # [    0.704930] PCI: Using E820 reservations for host bridge windows
vm-test-run-karakeep> karakeep_server # [    0.706183] ACPI: Enabled 2 GPEs in block 00 to 0F
vm-test-run-karakeep> karakeep_server # [    0.712243] ACPI: PCI Root Bridge [PCI0] (domain 0000 [bus 00-ff])
vm-test-run-karakeep> karakeep_server # [    0.712946] acpi PNP0A03:00: _OSC: OS supports [ASPM ClockPM Segments MSI HPX-Type3]
vm-test-run-karakeep> karakeep_server # [    0.713951] acpi PNP0A03:00: _OSC: not requesting OS control; OS requires [ExtendedConfig ASPM ClockPM MSI]
vm-test-run-karakeep> karakeep_server # [    0.715008] acpi PNP0A03:00: fail to add MMCONFIG information, can't access extended configuration space under this bridge
vm-test-run-karakeep> karakeep_server # [    0.717459] acpiphp: Slot [3] registered
vm-test-run-karakeep> karakeep_server # [    0.717991] acpiphp: Slot [4] registered
vm-test-run-karakeep> karakeep_server # [    0.719028] acpiphp: Slot [5] registered
vm-test-run-karakeep> karakeep_server # [    0.720026] acpiphp: Slot [6] registered
vm-test-run-karakeep> karakeep_server # [    0.721068] acpiphp: Slot [7] registered
vm-test-run-karakeep> karakeep_server # [    0.722102] acpiphp: Slot [8] registered
vm-test-run-karakeep> karakeep_server # [    0.723054] acpiphp: Slot [9] registered
vm-test-run-karakeep> karakeep_server # [    0.723994] acpiphp: Slot [10] registered
vm-test-run-karakeep> karakeep_server # [    0.724997] acpiphp: Slot [11] registered
vm-test-run-karakeep> karakeep_server # [    0.725975] acpiphp: Slot [12] registered
vm-test-run-karakeep> karakeep_server # [    0.727001] acpiphp: Slot [13] registered
vm-test-run-karakeep> karakeep_server # [    0.728007] acpiphp: Slot [14] registered
vm-test-run-karakeep> karakeep_server # [    0.728996] acpiphp: Slot [15] registered
vm-test-run-karakeep> karakeep_server # [    0.730152] acpiphp: Slot [16] registered
vm-test-run-karakeep> karakeep_server # [    0.731222] acpiphp: Slot [17] registered
vm-test-run-karakeep> karakeep_server # [    0.732012] acpiphp: Slot [18] registered
vm-test-run-karakeep> karakeep_server # [    0.733008] acpiphp: Slot [19] registered
vm-test-run-karakeep> karakeep_server # [    0.734058] acpiphp: Slot [20] registered
vm-test-run-karakeep> karakeep_server # [    0.735022] acpiphp: Slot [21] registered
vm-test-run-karakeep> karakeep_server # [    0.736049] acpiphp: Slot [22] registered
vm-test-run-karakeep> karakeep_server # [    0.737051] acpiphp: Slot [23] registered
vm-test-run-karakeep> karakeep_server # [    0.738166] acpiphp: Slot [24] registered
vm-test-run-karakeep> karakeep_server # [    0.739034] acpiphp: Slot [25] registered
vm-test-run-karakeep> karakeep_server # [    0.739990] acpiphp: Slot [26] registered
vm-test-run-karakeep> karakeep_server # [    0.740976] acpiphp: Slot [27] registered
vm-test-run-karakeep> karakeep_server # [    0.742025] acpiphp: Slot [28] registered
vm-test-run-karakeep> karakeep_server # [    0.742999] acpiphp: Slot [29] registered
vm-test-run-karakeep> karakeep_server # [    0.744036] acpiphp: Slot [30] registered
vm-test-run-karakeep> karakeep_server # [    0.745035] acpiphp: Slot [31] registered
vm-test-run-karakeep> karakeep_server # [    0.746111] PCI host bridge to bus 0000:00
vm-test-run-karakeep> karakeep_server # [    0.746986] pci_bus 0000:00: root bus resource [io  0x0000-0x0cf7 window]
vm-test-run-karakeep> karakeep_server # [    0.747935] pci_bus 0000:00: root bus resource [io  0x0d00-0xffff window]
vm-test-run-karakeep> karakeep_server # [    0.748934] pci_bus 0000:00: root bus resource [mem 0x000a0000-0x000bffff window]
vm-test-run-karakeep> karakeep_server # [    0.749962] pci_bus 0000:00: root bus resource [mem 0x40000000-0xfebfffff window]
vm-test-run-karakeep> karakeep_server # [    0.751954] pci_bus 0000:00: root bus resource [mem 0x100000000-0x17fffffff window]
vm-test-run-karakeep> karakeep_server # [    0.753940] pci_bus 0000:00: root bus resource [bus 00-ff]
vm-test-run-karakeep> karakeep_server # [    0.755144] pci 0000:00:00.0: [8086:1237] type 00 class 0x060000 conventional PCI endpoint
vm-test-run-karakeep> karakeep_server # [    0.757177] pci 0000:00:01.0: [8086:7000] type 00 class 0x060100 conventional PCI endpoint
vm-test-run-karakeep> karakeep_server # [    0.759944] pci 0000:00:01.1: [8086:7010] type 00 class 0x010180 conventional PCI endpoint
vm-test-run-karakeep> karakeep_server # [    0.766871] pci 0000:00:01.1: BAR 4 [io  0xc1e0-0xc1ef]
vm-test-run-karakeep> karakeep_server # [    0.770032] pci 0000:00:01.1: BAR 0 [io  0x01f0-0x01f7]: legacy IDE quirk
vm-test-run-karakeep> karakeep_server # [    0.770929] pci 0000:00:01.1: BAR 1 [io  0x03f6]: legacy IDE quirk
vm-test-run-karakeep> karakeep_server # [    0.771930] pci 0000:00:01.1: BAR 2 [io  0x0170-0x0177]: legacy IDE quirk
vm-test-run-karakeep> karakeep_server # [    0.772938] pci 0000:00:01.1: BAR 3 [io  0x0376]: legacy IDE quirk
vm-test-run-karakeep> karakeep_server # [    0.774609] pci 0000:00:01.2: [8086:7020] type 00 class 0x0c0300 conventional PCI endpoint
vm-test-run-karakeep> karakeep_server # [    0.780941] pci 0000:00:01.2: BAR 4 [io  0xc100-0xc11f]
vm-test-run-karakeep> karakeep_server # [    0.787428] pci 0000:00:01.3: [8086:7113] type 00 class 0x068000 conventional PCI endpoint
vm-test-run-karakeep> karakeep_server # [    0.790111] pci 0000:00:01.3: quirk: [io  0x0600-0x063f] claimed by PIIX4 ACPI
vm-test-run-karakeep> karakeep_server # [    0.790951] pci 0000:00:01.3: quirk: [io  0x0700-0x070f] claimed by PIIX4 SMB
vm-test-run-karakeep> karakeep_server # [    0.793549] pci 0000:00:02.0: [1234:1111] type 00 class 0x030000 conventional PCI endpoint
vm-test-run-karakeep> karakeep_server # [    0.796997] pci 0000:00:02.0: BAR 0 [mem 0xfd000000-0xfdffffff pref]
vm-test-run-karakeep> karakeep_server # [    0.801997] pci 0000:00:02.0: BAR 2 [mem 0xfebd0000-0xfebd0fff]
vm-test-run-karakeep> karakeep_server # [    0.810997] pci 0000:00:02.0: ROM [mem 0xfebc0000-0xfebcffff pref]
vm-test-run-karakeep> karakeep_server # [    0.812340] pci 0000:00:02.0: Video device with shadowed ROM at [mem 0x000c0000-0x000dffff]
vm-test-run-karakeep> karakeep_server # [    0.815909] pci 0000:00:03.0: [1af4:1000] type 00 class 0x020000 conventional PCI endpoint
vm-test-run-karakeep> karakeep_server # [    0.818931] pci 0000:00:03.0: BAR 0 [io  0xc120-0xc13f]
vm-test-run-karakeep> karakeep_server # [    0.822947] pci 0000:00:03.0: BAR 1 [mem 0xfebd1000-0xfebd1fff]
vm-test-run-karakeep> karakeep_server # [    0.829941] pci 0000:00:03.0: BAR 4 [mem 0xfe000000-0xfe003fff 64bit pref]
vm-test-run-karakeep> karakeep_server # [    0.832931] pci 0000:00:03.0: ROM [mem 0xfeb40000-0xfeb7ffff pref]
vm-test-run-karakeep> karakeep_server # [    0.838149] pci 0000:00:04.0: [1af4:1005] type 00 class 0x00ff00 conventional PCI endpoint
vm-test-run-karakeep> karakeep_server # [    0.840937] pci 0000:00:04.0: BAR 0 [io  0xc140-0xc15f]
vm-test-run-karakeep> karakeep_server # [    0.843931] pci 0000:00:04.0: BAR 1 [mem 0xfebd2000-0xfebd2fff]
vm-test-run-karakeep> karakeep_server # [    0.851931] pci 0000:00:04.0: BAR 4 [mem 0xfe004000-0xfe007fff 64bit pref]
vm-test-run-karakeep> karakeep_server # [    0.858211] pci 0000:00:05.0: [1af4:1009] type 00 class 0x000200 conventional PCI endpoint
vm-test-run-karakeep> karakeep_server # [    0.861930] pci 0000:00:05.0: BAR 0 [io  0xc080-0xc0bf]
vm-test-run-karakeep> karakeep_server # [    0.864936] pci 0000:00:05.0: BAR 1 [mem 0xfebd3000-0xfebd3fff]
vm-test-run-karakeep> karakeep_server # [    0.871937] pci 0000:00:05.0: BAR 4 [mem 0xfe008000-0xfe00bfff 64bit pref]
vm-test-run-karakeep> karakeep_server # [    0.878004] pci 0000:00:06.0: [1af4:1009] type 00 class 0x000200 conventional PCI endpoint
vm-test-run-karakeep> karakeep_server # [    0.880937] pci 0000:00:06.0: BAR 0 [io  0xc160-0xc17f]
vm-test-run-karakeep> karakeep_server # [    0.883954] pci 0000:00:06.0: BAR 1 [mem 0xfebd4000-0xfebd4fff]
vm-test-run-karakeep> karakeep_server # [    0.892027] pci 0000:00:06.0: BAR 4 [mem 0xfe00c000-0xfe00ffff 64bit pref]
vm-test-run-karakeep> karakeep_server # [    0.899005] pci 0000:00:07.0: [1af4:1009] type 00 class 0x000200 conventional PCI endpoint
vm-test-run-karakeep> karakeep_server # [    0.901939] pci 0000:00:07.0: BAR 0 [io  0xc180-0xc19f]
vm-test-run-karakeep> karakeep_server # [    0.904931] pci 0000:00:07.0: BAR 1 [mem 0xfebd5000-0xfebd5fff]
vm-test-run-karakeep> karakeep_server # [    0.911947] pci 0000:00:07.0: BAR 4 [mem 0xfe010000-0xfe013fff 64bit pref]
vm-test-run-karakeep> karakeep_server # [    0.918901] pci 0000:00:08.0: [1af4:1001] type 00 class 0x010000 conventional PCI endpoint
vm-test-run-karakeep> karakeep_server # [    0.921945] pci 0000:00:08.0: BAR 0 [io  0xc000-0xc07f]
vm-test-run-karakeep> karakeep_server # [    0.925931] pci 0000:00:08.0: BAR 1 [mem 0xfebd6000-0xfebd6fff]
vm-test-run-karakeep> karakeep_server # [    0.932939] pci 0000:00:08.0: BAR 4 [mem 0xfe014000-0xfe017fff 64bit pref]
vm-test-run-karakeep> karakeep_server # [    0.938767] pci 0000:00:09.0: [1af4:1000] type 00 class 0x020000 conventional PCI endpoint
vm-test-run-karakeep> karakeep_server # [    0.941931] pci 0000:00:09.0: BAR 0 [io  0xc1a0-0xc1bf]
vm-test-run-karakeep> karakeep_server # [    0.945931] pci 0000:00:09.0: BAR 1 [mem 0xfebd7000-0xfebd7fff]
vm-test-run-karakeep> karakeep_server # [    0.952947] pci 0000:00:09.0: BAR 4 [mem 0xfe018000-0xfe01bfff 64bit pref]
vm-test-run-karakeep> karakeep_server # [    0.956931] pci 0000:00:09.0: ROM [mem 0xfeb80000-0xfebbffff pref]
vm-test-run-karakeep> karakeep_server # [    0.961211] pci 0000:00:0a.0: [1af4:1052] type 00 class 0x090000 conventional PCI endpoint
vm-test-run-karakeep> karakeep_server # [    0.965805] pci 0000:00:0a.0: BAR 1 [mem 0xfebd8000-0xfebd8fff]
vm-test-run-karakeep> karakeep_server # [    0.970947] pci 0000:00:0a.0: BAR 4 [mem 0xfe01c000-0xfe01ffff 64bit pref]
vm-test-run-karakeep> karakeep_server # [    0.976540] pci 0000:00:0b.0: [1af4:1003] type 00 class 0x078000 conventional PCI endpoint
vm-test-run-karakeep> karakeep_server # [    0.979948] pci 0000:00:0b.0: BAR 0 [io  0xc0c0-0xc0ff]
vm-test-run-karakeep> karakeep_server # [    0.982931] pci 0000:00:0b.0: BAR 1 [mem 0xfebd9000-0xfebd9fff]
vm-test-run-karakeep> karakeep_server # [    0.990944] pci 0000:00:0b.0: BAR 4 [mem 0xfe020000-0xfe023fff 64bit pref]
vm-test-run-karakeep> karakeep_server # [    0.996782] pci 0000:00:0c.0: [1af4:1005] type 00 class 0x00ff00 conventional PCI endpoint
vm-test-run-karakeep> karakeep_server # [    0.999939] pci 0000:00:0c.0: BAR 0 [io  0xc1c0-0xc1df]
vm-test-run-karakeep> karakeep_server # [    1.002936] pci 0000:00:0c.0: BAR 1 [mem 0xfebda000-0xfebdafff]
vm-test-run-karakeep> karakeep_server # [    1.010935] pci 0000:00:0c.0: BAR 4 [mem 0xfe024000-0xfe027fff 64bit pref]
vm-test-run-karakeep> karakeep_server # [    1.018334] ACPI: PCI: Interrupt link LNKA configured for IRQ 10
vm-test-run-karakeep> karakeep_server # [    1.020670] ACPI: PCI: Interrupt link LNKB configured for IRQ 10
vm-test-run-karakeep> karakeep_server # [    1.022282] ACPI: PCI: Interrupt link LNKC configured for IRQ 11
vm-test-run-karakeep> karakeep_server # [    1.023382] ACPI: PCI: Interrupt link LNKD configured for IRQ 11
vm-test-run-karakeep> karakeep_server # [    1.025265] ACPI: PCI: Interrupt link LNKS configured for IRQ 9
vm-test-run-karakeep> karakeep_server # [    1.029679] iommu: Default domain type: Translated
vm-test-run-karakeep> karakeep_server # [    1.030937] iommu: DMA domain TLB invalidation policy: lazy mode
vm-test-run-karakeep> karakeep_server # [    1.032323] ACPI: bus type USB registered
vm-test-run-karakeep> karakeep_server # [    1.034204] usbcore: registered new interface driver usbfs
vm-test-run-karakeep> karakeep_server # [    1.034999] usbcore: registered new interface driver hub
vm-test-run-karakeep> karakeep_server # [    1.035979] usbcore: registered new device driver usb
vm-test-run-karakeep> karakeep_server # [    1.039309] NetLabel: Initializing
vm-test-run-karakeep> karakeep_server # [    1.039937] NetLabel:  domain hash size = 128
vm-test-run-karakeep> karakeep_server # [    1.040933] NetLabel:  protocols = UNLABELED CIPSOv4 CALIPSO
vm-test-run-karakeep> karakeep_server # [    1.042014] NetLabel:  unlabeled traffic allowed by default
vm-test-run-karakeep> karakeep_server # [    1.042955] PCI: Using ACPI for IRQ routing
vm-test-run-karakeep> karakeep_server # [    1.045016] pci 0000:00:02.0: vgaarb: setting as boot VGA device
vm-test-run-karakeep> karakeep_server # [    1.045919] pci 0000:00:02.0: vgaarb: bridge control possible
vm-test-run-karakeep> karakeep_server # [    1.045919] pci 0000:00:02.0: vgaarb: VGA device added: decodes=io+mem,owns=io+mem,locks=none
vm-test-run-karakeep> karakeep_server # [    1.045940] vgaarb: loaded
vm-test-run-karakeep> karakeep_server # [    1.047255] hpet0: at MMIO 0xfed00000, IRQs 2, 8, 0
vm-test-run-karakeep> karakeep_server # [    1.047927] hpet0: 3 comparators, 64-bit 100.000000 MHz counter
vm-test-run-karakeep> karakeep_server # [    1.052117] clocksource: Switched to clocksource kvm-clock
vm-test-run-karakeep> karakeep_server # [    1.058069] VFS: Disk quotas dquot_6.6.0
vm-test-run-karakeep> karakeep_server # [    1.059909] VFS: Dquot-cache hash table entries: 512 (order 0, 4096 bytes)
vm-test-run-karakeep> karakeep_server # [    1.062823] pnp: PnP ACPI init
vm-test-run-karakeep> karakeep_server # [    1.065212] pnp: PnP ACPI: found 6 devices
vm-test-run-karakeep> karakeep_server # [    1.076174] clocksource: acpi_pm: mask: 0xffffff max_cycles: 0xffffff, max_idle_ns: 2085701024 ns
vm-test-run-karakeep> karakeep_server # [    1.079831] clocksource: Switched to clocksource acpi_pm
vm-test-run-karakeep> karakeep_server # [    1.082879] NET: Registered PF_INET protocol family
vm-test-run-karakeep> karakeep_server # [    1.087845] IP idents hash table entries: 16384 (order: 5, 131072 bytes, linear)
vm-test-run-karakeep> karakeep_server # [    1.120575] tcp_listen_portaddr_hash hash table entries: 512 (order: 1, 8192 bytes, linear)
vm-test-run-karakeep> karakeep_server # [    1.124726] Table-perturb hash table entries: 65536 (order: 6, 262144 bytes, linear)
vm-test-run-karakeep> karakeep_server # [    1.128585] TCP established hash table entries: 8192 (order: 4, 65536 bytes, linear)
vm-test-run-karakeep> karakeep_server # [    1.132427] TCP bind hash table entries: 8192 (order: 6, 262144 bytes, linear)
vm-test-run-karakeep> karakeep_server # [    1.136035] TCP: Hash tables configured (established 8192 bind 8192)
vm-test-run-karakeep> karakeep_server # [    1.139396] MPTCP token hash table entries: 1024 (order: 2, 24576 bytes, linear)
vm-test-run-karakeep> karakeep_server # [    1.143072] UDP hash table entries: 512 (order: 2, 16384 bytes, linear)
vm-test-run-karakeep> karakeep_server # [    1.146666] UDP-Lite hash table entries: 512 (order: 2, 16384 bytes, linear)
vm-test-run-karakeep> karakeep_server # [    1.149904] NET: Registered PF_UNIX/PF_LOCAL protocol family
vm-test-run-karakeep> karakeep_server # [    1.152732] NET: Registered PF_XDP protocol family
vm-test-run-karakeep> karakeep_server # [    1.155315] pci_bus 0000:00: resource 4 [io  0x0000-0x0cf7 window]
vm-test-run-karakeep> karakeep_server # [    1.158609] pci_bus 0000:00: resource 5 [io  0x0d00-0xffff window]
vm-test-run-karakeep> karakeep_server # [    1.162215] pci_bus 0000:00: resource 6 [mem 0x000a0000-0x000bffff window]
vm-test-run-karakeep> karakeep_server # [    1.165564] pci_bus 0000:00: resource 7 [mem 0x40000000-0xfebfffff window]
vm-test-run-karakeep> karakeep_server # [    1.168982] pci_bus 0000:00: resource 8 [mem 0x100000000-0x17fffffff window]
vm-test-run-karakeep> karakeep_server # [    1.172730] pci 0000:00:01.0: PIIX3: Enabling Passive Release
vm-test-run-karakeep> karakeep_server # [    1.176128] pci 0000:00:00.0: Limiting direct PCI/PCI transfers
vm-test-run-karakeep> karakeep_server # [    1.181349] ACPI: \_SB_.LNKD: Enabled at IRQ 11
vm-test-run-karakeep> karakeep_server # [    1.186579] PCI: CLS 0 bytes, default 64
vm-test-run-karakeep> karakeep_server # [    1.189189] Trying to unpack rootfs image as initramfs...
vm-test-run-karakeep> karakeep_server # [    1.192846] clocksource: tsc: mask: 0xffffffffffffffff max_cycles: 0x19f225e0365, max_idle_ns: 440795255742 ns
vm-test-run-karakeep> karakeep_server # [    1.204740] sgx: There are zero EPC sections.
vm-test-run-karakeep> karakeep_server # [    1.257924] Initialise system trusted keyrings
vm-test-run-karakeep> karakeep_server # [    1.263800] workingset: timestamp_bits=40 max_order=18 bucket_order=0
vm-test-run-karakeep> karakeep_server # [    1.312810] Key type asymmetric registered
vm-test-run-karakeep> karakeep_server # [    1.317733] Asymmetric key parser 'x509' registered
vm-test-run-karakeep> karakeep_server # [    1.323976] Block layer SCSI generic (bsg) driver version 0.4 loaded (major 251)
vm-test-run-karakeep> karakeep_server # [    1.331305] io scheduler mq-deadline registered
vm-test-run-karakeep> karakeep_server # [    1.333878] io scheduler kyber registered
vm-test-run-karakeep> karakeep_server # [    1.343873] Serial: 8250/16550 driver, 4 ports, IRQ sharing enabled
vm-test-run-karakeep> karakeep_server # [    1.353269] 00:04: ttyS0 at I/O 0x3f8 (irq = 4, base_baud = 115200) is a 16550A
vm-test-run-karakeep> karakeep_server # [    1.367992] Linux agpgart interface v0.103
vm-test-run-karakeep> karakeep_server # [    1.375086] ACPI: bus type drm_connector registered
vm-test-run-karakeep> karakeep_server # [    1.383210] usbcore: registered new interface driver usbserial_generic
vm-test-run-karakeep> karakeep_server # [    1.389609] usbserial: USB Serial support registered for generic
vm-test-run-karakeep> karakeep_server # [    1.392741] intel_pstate: CPU model not supported
vm-test-run-karakeep> karakeep_server # [    1.400761] drop_monitor: Initializing network drop monitor service
vm-test-run-karakeep> karakeep_server # [    1.407967] NET: Registered PF_INET6 protocol family
vm-test-run-karakeep> karakeep_server # [    1.490270] Freeing initrd memory: 11504K
vm-test-run-karakeep> karakeep_server # [    1.492783] Segment Routing with IPv6
vm-test-run-karakeep> karakeep_server # [    1.494305] In-situ OAM (IOAM) with IPv6
vm-test-run-karakeep> karakeep_server # [    1.496448] IPI shorthand broadcast: enabled
vm-test-run-karakeep> karakeep_server # [    1.501220] sched_clock: Marking stable (1161045229, 339488669)->(1991713818, -491179920)
vm-test-run-karakeep> karakeep_server # [    1.504775] registered taskstats version 1
vm-test-run-karakeep> karakeep_server # [    1.506839] Loading compiled-in X.509 certificates
vm-test-run-karakeep> karakeep_server # [    1.516037] Demotion targets for Node 0: null
vm-test-run-karakeep> karakeep_server # [    1.518131] Key type .fscrypt registered
vm-test-run-karakeep> karakeep_server # [    1.519833] Key type fscrypt-provisioning registered
vm-test-run-karakeep> karakeep_server # [    1.522163] PM:   Magic number: 5:196:942
vm-test-run-karakeep> karakeep_server # [    1.526265] RAS: Correctable Errors collector initialized.
vm-test-run-karakeep> karakeep_server # [    1.536953] clk: Disabling unused clocks
vm-test-run-karakeep> karakeep_server # [    1.538830] PM: genpd: Disabling unused power domains
vm-test-run-karakeep> karakeep_server # [    1.545061] Freeing unused decrypted memory: 2028K
vm-test-run-karakeep> karakeep_server # [    1.549952] Freeing unused kernel image (initmem) memory: 3432K
vm-test-run-karakeep> karakeep_server # [    1.552363] Write protecting the kernel read-only data: 32768k
vm-test-run-karakeep> karakeep_server # [    1.556349] Freeing unused kernel image (rodata/data gap) memory: 1316K
vm-test-run-karakeep> karakeep_server # [    1.584806] x86/mm: Checked W+X mappings: passed, no W+X pages found.
vm-test-run-karakeep> karakeep_server # [    1.587545] Run /init as init process
vm-test-run-karakeep> karakeep_server # [    1.661774] device-mapper: ioctl: 4.48.0-ioctl (2023-03-01) initialised: dm-devel@lists.linux.dev
vm-test-run-karakeep> karakeep_server # [    1.802613] i8042: PNP: PS/2 Controller [PNP0303:KBD,PNP0f13:MOU] at 0x60,0x64 irq 1,12
vm-test-run-karakeep> karakeep_server # [    1.812484] serio: i8042 KBD port at 0x60,0x64 irq 1
vm-test-run-karakeep> karakeep_server # [    1.819593] serio: i8042 AUX port at 0x60,0x64 irq 12
vm-test-run-karakeep> karakeep_server # [    1.882683] ACPI: \_SB_.LNKC: Enabled at IRQ 10
vm-test-run-karakeep> karakeep_server # [    1.905868] uhci_hcd 0000:00:01.2: UHCI Host Controller
vm-test-run-karakeep> karakeep_server # [    1.913969] uhci_hcd 0000:00:01.2: new USB bus registered, assigned bus number 1
vm-test-run-karakeep> karakeep_server # [    1.930647] uhci_hcd 0000:00:01.2: detected 2 ports
vm-test-run-karakeep> karakeep_server # [    1.935684] ACPI: \_SB_.LNKA: Enabled at IRQ 10
vm-test-run-karakeep> karakeep_server # [    1.937934] uhci_hcd 0000:00:01.2: irq 11, io port 0x0000c100
vm-test-run-karakeep> karakeep_server # [    1.946131] SCSI subsystem initialized
vm-test-run-karakeep> karakeep_server # [    1.950926] usb usb1: New USB device found, idVendor=1d6b, idProduct=0001, bcdDevice= 6.12
vm-test-run-karakeep> karakeep_server # [    1.954561] usb usb1: New USB device strings: Mfr=3, Product=2, SerialNumber=1
vm-test-run-karakeep> karakeep_server # [    1.958288] usb usb1: Product: UHCI Host Controller
vm-test-run-karakeep> karakeep_server # [    1.961182] usb usb1: Manufacturer: Linux 6.12.35 uhci_hcd
vm-test-run-karakeep> karakeep_server # [    1.964117] usb usb1: SerialNumber: 0000:00:01.2
vm-test-run-karakeep> karakeep_server # [    1.972472] ACPI: \_SB_.LNKB: Enabled at IRQ 11
vm-test-run-karakeep> karakeep_server # [    2.006195] hub 1-0:1.0: USB hub found
vm-test-run-karakeep> karakeep_server # [    2.014578] hub 1-0:1.0: 2 ports detected
vm-test-run-karakeep> karakeep_server # [    2.066026] scsi host0: ata_piix
vm-test-run-karakeep> karakeep_server # [    2.071653] scsi host1: ata_piix
vm-test-run-karakeep> karakeep_server # [    2.075125] ata1: PATA max MWDMA2 cmd 0x1f0 ctl 0x3f6 bmdma 0xc1e0 irq 14 lpm-pol 0
vm-test-run-karakeep> karakeep_server # [    2.078268] ata2: PATA max MWDMA2 cmd 0x170 ctl 0x376 bmdma 0xc1e8 irq 15 lpm-pol 0
vm-test-run-karakeep> karakeep_server # [    2.237600] ata2: found unknown device (class 0)
vm-test-run-karakeep> karakeep_server # [    2.242775] usb 1-1: new full-speed USB device number 2 using uhci_hcd
vm-test-run-karakeep> karakeep_server # [    2.249703] ata2.00: ATAPI: QEMU DVD-ROM, 2.5+, max UDMA/100
vm-test-run-karakeep> karakeep_server # [    2.260110] scsi 1:0:0:0: CD-ROM            QEMU     QEMU DVD-ROM     2.5+ PQ: 0 ANSI: 5
vm-test-run-karakeep> karakeep_server # [    2.418922] usb 1-1: New USB device found, idVendor=0627, idProduct=0001, bcdDevice= 0.00
vm-test-run-karakeep> karakeep_server # [    2.421830] usb 1-1: New USB device strings: Mfr=1, Product=3, SerialNumber=10
vm-test-run-karakeep> karakeep_server # [    2.424394] usb 1-1: Product: QEMU USB Tablet
vm-test-run-karakeep> karakeep_server # [    2.426149] usb 1-1: Manufacturer: QEMU
vm-test-run-karakeep> karakeep_server # [    2.427754] usb 1-1: SerialNumber: 28754-0000:00:01.2-1
vm-test-run-karakeep> karakeep_server # [    2.433877] virtio_blk virtio5: 1/0/0 default/read/poll queues
vm-test-run-karakeep> karakeep_server # [    2.442253] input: AT Translated Set 2 keyboard as /devices/platform/i8042/serio0/input/input0
vm-test-run-karakeep> karakeep_server # [    2.481106] virtio_blk virtio5: [vda] 2097152 512-byte logical blocks (1.07 GB/1.00 GiB)
vm-test-run-karakeep> karakeep_server # [    2.547131] sr 1:0:0:0: [sr0] scsi3-mmc drive: 4x/4x cd/rw xa/form2 tray
vm-test-run-karakeep> karakeep_server # [    2.549568] cdrom: Uniform CD-ROM driver Revision: 3.20
vm-test-run-karakeep> karakeep_server # [    2.573987] hid: raw HID events driver (C) Jiri Kosina
vm-test-run-karakeep> karakeep_server # [    2.576964] netfs: FS-Cache loaded
vm-test-run-karakeep> karakeep_server # [    2.614951] usbcore: registered new interface driver usbhid
vm-test-run-karakeep> karakeep_server # [    2.626631] usbhid: USB HID core driver
vm-test-run-karakeep> karakeep_server # [    2.629682] 9pnet: Installing 9P2000 support
vm-test-run-karakeep> karakeep_server # [    2.670002] input: QEMU QEMU USB Tablet as /devices/pci0000:00/0000:00:01.2/usb1/1-1/1-1:1.0/0003:0627:0001.0001/input/input2
vm-test-run-karakeep> karakeep_server # [    2.680851] hid-generic 0003:0627:0001.0001: input,hidraw0: USB HID v0.01 Mouse [QEMU QEMU USB Tablet] on usb-0000:00:01.2-1/input0
vm-test-run-karakeep> karakeep_server # [    3.003801] EXT4-fs (vda): mounted filesystem ed57e857-69a2-4599-a080-fea77cb93b5b r/w with ordered data mode. Quota mode: none.
vm-test-run-karakeep> karakeep_server # [    3.029338] 9p: Installing v9fs 9p2000 file system support
vm-test-run-karakeep> karakeep_server # [    3.343764] EXT4-fs (vda): re-mounted ed57e857-69a2-4599-a080-fea77cb93b5b.
vm-test-run-karakeep> karakeep_server # [    3.348371] booting system configuration /nix/store/nw4ivvgx59aq73qgwp0da6man96dwjjn-nixos-system-karakeep_server-test
vm-test-run-karakeep> karakeep_server # [    6.733474] systemd[1]: Inserted module 'autofs4'
vm-test-run-karakeep> karakeep_server # [    6.828988] systemd[1]: systemd 257.6 running in system mode (+PAM +AUDIT -SELINUX +APPARMOR +IMA +IPE +SMACK +SECCOMP +GCRYPT -GNUTLS +OPENSSL +ACL +BLKID +CURL +ELFUTILS +FIDO2 +IDN2 -IDN +IPTC +KMOD +LIBCRYPTSETUP +LIBCRYPTSETUP_PLUGINS +LIBFDISK +PCRE2 +PWQUALITY +P11KIT +QRENCODE +TPM2 +BZIP2 +LZ4 +XZ +ZLIB +ZSTD +BPF_FRAMEWORK -BTF -XKBCOMMON +UTMP -SYSVINIT +LIBARCHIVE)
vm-test-run-karakeep> karakeep_server # [    6.845560] systemd[1]: Detected virtualization kvm.
vm-test-run-karakeep> karakeep_server # [    6.848529] systemd[1]: Detected architecture x86-64.
vm-test-run-karakeep> karakeep_server # [    6.851466] systemd[1]: Detected first boot.
vm-test-run-karakeep> karakeep_server # [    6.859182] systemd[1]: Hostname set to <karakeepserver>.
vm-test-run-karakeep> karakeep_server # [    6.864505] systemd[1]: Initializing machine ID from random generator.
vm-test-run-karakeep> karakeep_server # [    7.060226] systemd[1]: bpf-restrict-fs: LSM BPF program attached
vm-test-run-karakeep> karakeep_server # [    7.956411] systemd[1]: Populated /etc with preset unit settings.
vm-test-run-karakeep> karakeep_server # [    9.125134] systemd[1]: Queued start job for default target Multi-User System.
vm-test-run-karakeep> karakeep_server # [    9.182787] systemd[1]: Created slice Slice /system/getty.
vm-test-run-karakeep> karakeep_server # [    9.187332] systemd[1]: Created slice Slice /system/modprobe.
vm-test-run-karakeep> karakeep_server # [    9.191325] systemd[1]: Created slice User and Session Slice.
vm-test-run-karakeep> karakeep_server # [    9.194141] systemd[1]: Started Dispatch Password Requests to Console Directory Watch.
vm-test-run-karakeep> karakeep_server # [    9.197617] systemd[1]: Started Forward Password Requests to Wall Directory Watch.
vm-test-run-karakeep> karakeep_server # [    9.201543] systemd[1]: Expecting device /dev/hvc0...
vm-test-run-karakeep> karakeep_server # [    9.203941] systemd[1]: Expecting device /dev/ttyS0...
vm-test-run-karakeep> karakeep_server # [    9.206891] systemd[1]: Expecting device /sys/subsystem/net/devices/eth1...
vm-test-run-karakeep> karakeep_server # [    9.209872] systemd[1]: Reached target Local Encrypted Volumes.
vm-test-run-karakeep> karakeep_server # [    9.212353] systemd[1]: Reached target Containers.
vm-test-run-karakeep> karakeep_server # [    9.214737] systemd[1]: Reached target Path Units.
vm-test-run-karakeep> karakeep_server # [    9.217033] systemd[1]: Reached target Remote File Systems.
vm-test-run-karakeep> karakeep_server # [    9.219932] systemd[1]: Reached target Slice Units.
vm-test-run-karakeep> karakeep_server # [    9.222437] systemd[1]: Reached target Swaps.
vm-test-run-karakeep> karakeep_server # [    9.235982] systemd[1]: Listening on Process Core Dump Socket.
vm-test-run-karakeep> karakeep_server # [    9.245275] systemd[1]: Listening on Credential Encryption/Decryption.
vm-test-run-karakeep> karakeep_server # [    9.250862] systemd[1]: Listening on Journal Audit Socket.
vm-test-run-karakeep> karakeep_server # [    9.253549] systemd[1]: Listening on Journal Socket (/dev/log).
vm-test-run-karakeep> karakeep_server # [    9.256247] systemd[1]: Listening on Journal Sockets.
vm-test-run-karakeep> karakeep_server # [    9.258931] systemd[1]: Listening on Userspace Out-Of-Memory (OOM) Killer Socket.
vm-test-run-karakeep> karakeep_server # [    9.262310] systemd[1]: Make TPM PCR Policy was skipped because of an unmet condition check (ConditionSecurity=measured-uki).
vm-test-run-karakeep> karakeep_server # [    9.267131] systemd[1]: Listening on udev Control Socket.
vm-test-run-karakeep> karakeep_server # [    9.269221] systemd[1]: Listening on udev Kernel Socket.
vm-test-run-karakeep> karakeep_server # [    9.280582] systemd[1]: Mounting Huge Pages File System...
vm-test-run-karakeep> karakeep_server # [    9.289956] systemd[1]: Mounting POSIX Message Queue File System...
vm-test-run-karakeep> karakeep_server # [    9.307054] systemd[1]: Mounting Kernel Debug File System...
vm-test-run-karakeep> karakeep_server # [    9.329050] systemd[1]: Mounting Kernel Trace File System...
vm-test-run-karakeep> karakeep_server # [    9.367809] systemd[1]: Starting Create List of Static Device Nodes...
vm-test-run-karakeep> karakeep_server # [    9.413510] systemd[1]: Starting Load Kernel Module 9pnet_virtio...
vm-test-run-karakeep> karakeep_server # [    9.440575] systemd[1]: Starting Load Kernel Module configfs...
vm-test-run-karakeep> karakeep_server # [    9.453618] systemd[1]: Starting Load Kernel Module drm...
vm-test-run-karakeep> karakeep_server # [    9.467581] systemd[1]: Starting Load Kernel Module efi_pstore...
vm-test-run-karakeep> karakeep_server # [    9.484271] systemd[1]: Starting Load Kernel Module fuse...
vm-test-run-karakeep> karakeep_server # [    9.494338] systemd[1]: Starting mount-pstore.service...
vm-test-run-karakeep> karakeep_server # [    9.499068] systemd[1]: File System Check on Root Device was skipped because of an unmet condition check (ConditionPathIsReadWrite=!/).
vm-test-run-karakeep> karakeep_server # [    9.509622] systemd[1]: Clear Stale Hibernate Storage Info was skipped because of an unmet condition check (ConditionPathExists=/sys/firmware/efi/efivars/HibernateLocation-8cf2644b-4b0b-428f-9387-6d876050dc67).
vm-test-run-karakeep> karakeep_server # [    9.538242] systemd[1]: Starting Journal Service...
vm-test-run-karakeep> karakeep_server # [    9.557967] systemd[1]: Starting Load Kernel Modules...
vm-test-run-karakeep> karakeep_server # [    9.579067] systemd[1]: Starting Userspace Out-Of-Memory (OOM) Killer...
vm-test-run-karakeep> karakeep_server # [    9.605244] systemd[1]: Starting Remount Root and Kernel File Systems...
vm-test-run-karakeep> karakeep_server # [    9.611635] systemd[1]: Early TPM SRK Setup was skipped because of an unmet condition check (ConditionSecurity=measured-uki).
vm-test-run-karakeep> karakeep_server # [    9.633257] systemd[1]: Starting Coldplug All udev Devices...
vm-test-run-karakeep> karakeep_server # [    9.657817] systemd[1]: Mounted Huge Pages File System.
vm-test-run-karakeep> karakeep_server # [    9.662260] systemd[1]: Mounted POSIX Message Queue File System.
vm-test-run-karakeep> karakeep_server # [    9.667523] systemd[1]: Mounted Kernel Debug File System.
vm-test-run-karakeep> karakeep_server # [    9.672963] systemd[1]: Mounted Kernel Trace File System.
vm-test-run-karakeep> karakeep_server # [    9.682872] systemd[1]: Finished Create List of Static Device Nodes.
vm-test-run-karakeep> karakeep_server # [    9.705393] systemd[1]: Starting Create Static Device Nodes in /dev gracefully...
vm-test-run-karakeep> karakeep_server # [    9.898180] EXT4-fs (vda): re-mounted ed57e857-69a2-4599-a080-fea77cb93b5b.
vm-test-run-karakeep> karakeep_server # [    9.965056] systemd[1]: Finished Remount Root and Kernel File Systems.
vm-test-run-karakeep> karakeep_server # [    9.983191] systemd[1]: Starting Load/Save OS Random Seed...
vm-test-run-karakeep> karakeep_server # [    9.988454] systemd[1]: TPM SRK Setup was skipped because of an unmet condition check (ConditionSecurity=measured-uki).
vm-test-run-karakeep> karakeep_server # [   10.035376] systemd[1]: modprobe@9pnet_virtio.service: Deactivated successfully.
vm-test-run-karakeep> karakeep_server # [   10.043200] systemd[1]: Finished Load Kernel Module 9pnet_virtio.
vm-test-run-karakeep> karakeep_server # [   10.089088] systemd[1]: modprobe@drm.service: Deactivated successfully.
vm-test-run-karakeep> karakeep_server # [   10.103629] systemd[1]: Finished Load Kernel Module drm.
vm-test-run-karakeep> karakeep_server # [   10.110126] systemd-journald[381]: Collecting audit messages is enabled.
vm-test-run-karakeep> karakeep_server # [   10.158180] systemd[1]: modprobe@configfs.service: Deactivated successfully.
vm-test-run-karakeep> karakeep_server # [   10.176286] systemd[1]: Finished Load Kernel Module configfs.
vm-test-run-karakeep> karakeep_server # [   10.290772] systemd[1]: modprobe@efi_pstore.service: Deactivated successfully.
vm-test-run-karakeep> karakeep_server # [   10.309344] systemd[1]: Finished Load Kernel Module efi_pstore.
vm-test-run-karakeep> karakeep_server # [   10.352357] bridge: filtering via arp/ip/ip6tables is no longer available by default. Update your scripts to load br_netfilter if you need this.
vm-test-run-karakeep> karakeep_server # [   10.399005] systemd[1]: Finished Create Static Device Nodes in /dev gracefully.
vm-test-run-karakeep> karakeep_server # [   10.438163] systemd[1]: Starting Create Static Device Nodes in /dev...
vm-test-run-karakeep> karakeep_server # [   10.480113] systemd[1]: Finished Load/Save OS Random Seed.
vm-test-run-karakeep> karakeep_server # [   10.493237] systemd[1]: Reached target First Boot Complete.
vm-test-run-karakeep> karakeep_server # [   10.578186] loop: module loaded
vm-test-run-karakeep> karakeep_server # [   10.671404] systemd[1]: Mounting Kernel Configuration File System...
vm-test-run-karakeep> karakeep_server # [   10.701098] fuse: init (API version 7.41)
vm-test-run-karakeep> karakeep_server # [   10.771139] systemd[1]: modprobe@fuse.service: Deactivated successfully.
vm-test-run-karakeep> karakeep_server # [   10.794542] systemd[1]: Finished Load Kernel Module fuse.
vm-test-run-karakeep> karakeep_server # [   10.821982] systemd[1]: Mounted Kernel Configuration File System.
vm-test-run-karakeep> karakeep_server # [   10.850580] systemd[1]: Mounting FUSE Control File System...
vm-test-run-karakeep> karakeep_server # [   10.910963] tun: Universal TUN/TAP device driver, 1.6
vm-test-run-karakeep> karakeep_server # [   10.964929] systemd[1]: Mounted FUSE Control File System.
vm-test-run-karakeep> karakeep_server # [   10.997094] systemd[1]: Finished Load Kernel Modules.
vm-test-run-karakeep> karakeep_server # [   11.035519] systemd[1]: Starting Firewall...
vm-test-run-karakeep> karakeep_server # [   11.080101] systemd[1]: Starting Apply Kernel Variables...
vm-test-run-karakeep> karakeep_server # [   11.234474] systemd[1]: Started Userspace Out-Of-Memory (OOM) Killer.
vm-test-run-karakeep> karakeep_server # [   11.282023] systemd[1]: Finished Create Static Device Nodes in /dev.
vm-test-run-karakeep> karakeep_server # [   11.301011] systemd[1]: Reached target Preparation for Local File Systems.
vm-test-run-karakeep> karakeep_server # [   11.334249] systemd[1]: Mounting /run/wrappers...
vm-test-run-karakeep> karakeep_server # [   11.359338] systemd[1]: Starting Rule-based Manager for Device Events and Files...
vm-test-run-karakeep> karakeep_server # [   11.565027] systemd[1]: Mounted /run/wrappers.
vm-test-run-karakeep> karakeep_server # [   11.572128] systemd[1]: Reached target Local File Systems.
vm-test-run-karakeep> karakeep_server # [   11.580181] systemd[1]: Listening on Boot Entries Service Socket.
vm-test-run-karakeep> karakeep_server # [   11.617558] systemd[1]: Starting Create SUID/SGID Wrappers...
vm-test-run-karakeep> karakeep_server # [   11.623779] systemd[1]: Update Boot Loader Random Seed was skipped because no trigger condition checks were met.
vm-test-run-karakeep> karakeep_server # [   11.641126] systemd[1]: Starting Save Transient machine-id to Disk...
vm-test-run-karakeep> karakeep_server # [   11.651160] systemd[1]: Finished Apply Kernel Variables.
vm-test-run-karakeep> karakeep_server # [   11.860387] systemd[1]: etc-machine\x2did.mount: Deactivated successfully.
vm-test-run-karakeep> karakeep_server # [   11.876989] systemd[1]: Finished Save Transient machine-id to Disk.
vm-test-run-karakeep> karakeep_server # [   12.007290] systemd[1]: Finished Coldplug All udev Devices.
vm-test-run-karakeep> karakeep_server # [   12.171046] systemd[1]: Started Rule-based Manager for Device Events and Files.
vm-test-run-karakeep> karakeep_server # [   12.198031] systemd[1]: Started Journal Service.
vm-test-run-karakeep> karakeep_server # [   11.862784] systemd-modules-load[382]: Inserted module 'bridge'
vm-test-run-karakeep> karakeep_server # [   11.875723] systemd-modules-load[382]: Inserted module 'loop'
vm-test-run-karakeep> karakeep_server # [   11.885443] systemd-modules-load[382]: Inserted module 'macvlan'
vm-test-run-karakeep> karakeep_server # [   11.899560] systemd-modules-load[382]: Inserted module 'tap'
vm-test-run-karakeep> karakeep_server # [   11.913127] systemd-modules-load[382]: Inserted module 'tun'
vm-test-run-karakeep> karakeep_server # [   11.926468] systemd-oomd[383]: No swap; memory pressure usage will be degraded
vm-test-run-karakeep> karakeep_server # [   11.947859] systemd-udevd[414]: Using default interface naming scheme 'v257'.
vm-test-run-karakeep> karakeep_server # [   11.965432] systemd[1]: Starting Flush Journal to Persistent Storage...
vm-test-run-karakeep> karakeep_server # [   12.430412] systemd-journald[381]: Received client request to flush runtime journal.
vm-test-run-karakeep> karakeep_server # [   12.446393] systemd[1]: Finished Flush Journal to Persistent Storage.
vm-test-run-karakeep> karakeep_server # [   12.457793] systemd[1]: Starting Create System Files and Directories...
vm-test-run-karakeep> karakeep_server # [   12.683378] msqb4m8psplwizawibxnjqhc6lbh9f20-mount-pstore.sh[388]: Persistent Storage backend was not registered in time.
vm-test-run-karakeep> karakeep_server # [   12.695705] systemd[1]: Finished mount-pstore.service.
vm-test-run-karakeep> karakeep_server # [   12.702911] systemd[1]: Platform Persistent Storage Archival was skipped because of an unmet condition check (ConditionDirectoryNotEmpty=/sys/fs/pstore).
vm-test-run-karakeep> karakeep_server # [   12.729321] systemd[1]: Finished Create System Files and Directories.
vm-test-run-karakeep> karakeep_server # [   12.745466] systemd[1]: Starting Rebuild Journal Catalog...
vm-test-run-karakeep> karakeep_server # [   12.755854] systemd[1]: Starting Record System Boot/Shutdown in UTMP...
vm-test-run-karakeep> karakeep_server # [   12.905798] systemd[1]: Finished Record System Boot/Shutdown in UTMP.
vm-test-run-karakeep> karakeep_server # [   12.966638] systemd[1]: suid-sgid-wrappers.service: Deactivated successfully.
vm-test-run-karakeep> karakeep_server # [   12.972679] systemd[1]: Finished Create SUID/SGID Wrappers.
vm-test-run-karakeep> karakeep_server # [   13.015915] systemd[1]: Finished Rebuild Journal Catalog.
vm-test-run-karakeep> karakeep_server # [   13.024158] systemd[1]: Starting Update is Completed...
vm-test-run-karakeep> karakeep_server # [   13.070725] systemd[1]: Found device /dev/hvc0.
vm-test-run-karakeep> karakeep_server # [   13.080364] systemd[1]: Found device /dev/ttyS0.
vm-test-run-karakeep> karakeep_server # [   13.096592] (udev-worker)[551]: Network interface NamePolicy= disabled on kernel command line.
vm-test-run-karakeep> karakeep_server # [   13.107180] (udev-worker)[475]: eth1: Config file /etc/systemd/network/40-eth1.link is applied to device based on potentially unpredictable interface name.
vm-test-run-karakeep> karakeep_server # [   13.122994] (udev-worker)[475]: Network interface NamePolicy= disabled on kernel command line.
vm-test-run-karakeep> karakeep_server # [   13.154211] systemd[1]: Finished Update is Completed.
vm-test-run-karakeep> karakeep_server # [   13.160128] systemd[1]: Reached target System Initialization.
vm-test-run-karakeep> karakeep_server # [   13.165581] systemd[1]: Started Discard unused filesystem blocks once a week.
vm-test-run-karakeep> karakeep_server # [   13.174508] systemd[1]: Started Daily Cleanup of Temporary Directories.
vm-test-run-karakeep> karakeep_server # [   13.180335] systemd[1]: Reached target Timer Units.
vm-test-run-karakeep> karakeep_server # [   13.184709] systemd[1]: Listening on D-Bus System Message Bus Socket.
vm-test-run-karakeep> karakeep_server # [   13.197193] systemd[1]: Listening on Nix Daemon Socket.
vm-test-run-karakeep> karakeep_server # [   13.207910] systemd[1]: Listening on Hostname Service Socket.
vm-test-run-karakeep> karakeep_server # [   13.216600] systemd[1]: Reached target Socket Units.
vm-test-run-karakeep> karakeep_server # [   13.245124] systemd[1]: Reached target Basic System.
vm-test-run-karakeep> karakeep_server # [   13.252887] systemd[1]: Starting Kernel Auditing...
vm-test-run-karakeep> karakeep_server # [   13.265766] systemd[1]: Started backdoor.service.
vm-test-run-karakeep> karakeep_server # [   13.276243] systemd[1]: Starting Name Service Cache Daemon (nsncd)...
vm-test-run-karakeep> karakeep_server # [   13.288655] systemd[1]: Started Reset console on configuration changes.
vm-test-run-karakeep> karakeep_server # [   13.295484] systemd[1]: Starting resolvconf update...
vm-test-run-karakeep> karakeep_server # [   13.307618] systemd[1]: Starting D-Bus System Message Bus...
vm-test-run-karakeep> karakeep_server # [   13.462850] 32miglnrpc1kagla7i6z9n7ddvg7lj89-audit-disable[628]: No rules
vm-test-run-karakeep> karakeep_server # [   13.507297] systemd[1]: Finished Kernel Auditing.
vm-test-run-karakeep> karakeep_server # connecting to host...
vm-test-run-karakeep> karakeep_server # [   13.573597] systemd[1]: Started Name Service Cache Daemon (nsncd).
vm-test-run-karakeep> karakeep_server # [   13.585864] systemd[1]: Reached target Host and Network Name Lookups.
vm-test-run-karakeep> karakeep_server # [   13.593911] nsncd[615]: Dec 09 15:54:18.733 INFO started, config: Config { ignored_request_types: {}, worker_count: 8, handoff_timeout: 10s }, path: "/var/run/nscd/socket"
vm-test-run-karakeep> karakeep_server # [   13.604712] systemd[1]: Reached target User and Group Name Lookups.
vm-test-run-karakeep> karakeep_server # [   13.612795] systemd[1]: Starting User Login Management...
vm-test-run-karakeep> karakeep_server: Guest shell says: b'Spawning backdoor root shell...\n'
vm-test-run-karakeep> karakeep_server: connected to guest root shell
vm-test-run-karakeep> karakeep_server: (connecting took 15.23 seconds)
vm-test-run-karakeep> karakeep_server: (finished: waiting for the VM to finish booting, in 15.87 seconds)
vm-test-run-karakeep> karakeep_server # [   13.714733] dbus-daemon[619]: dbus[619]: Unknown username "systemd-timesync" in message bus configuration file
vm-test-run-karakeep> karakeep_server # [   13.801238] systemd[1]: Started D-Bus System Message Bus.
vm-test-run-karakeep> karakeep_server # [   14.058785] systemd[1]: Stopped target Host and Network Name Lookups.
vm-test-run-karakeep> karakeep_server # [   14.076788] systemd[1]: Stopping Host and Network Name Lookups...
vm-test-run-karakeep> karakeep_server # [   14.092644] systemd[1]: Stopped target User and Group Name Lookups.
vm-test-run-karakeep> karakeep_server # [   14.104834] systemd[1]: Stopping User and Group Name Lookups...
vm-test-run-karakeep> karakeep_server # [   14.112530] systemd[1]: Stopping Name Service Cache Daemon (nsncd)...
vm-test-run-karakeep> karakeep_server # [   14.123975] systemd[1]: nscd.service: Deactivated successfully.
vm-test-run-karakeep> karakeep_server # [   14.132842] systemd[1]: Stopped Name Service Cache Daemon (nsncd).
vm-test-run-karakeep> karakeep_server # [   14.141424] systemd[1]: Starting Name Service Cache Daemon (nsncd)...
vm-test-run-karakeep> karakeep_server # [   14.208633] systemd-logind[650]: New seat seat0.
vm-test-run-karakeep> karakeep_server # [   14.224611] systemd[1]: Started User Login Management.
vm-test-run-karakeep> karakeep_server # [   14.243657] systemd[1]: Found device Virtio network device.
vm-test-run-karakeep> karakeep_server # [   14.332536] systemd[1]: Started Name Service Cache Daemon (nsncd).
vm-test-run-karakeep> karakeep_server # [   14.343536] systemd[1]: Finished resolvconf update.
vm-test-run-karakeep> karakeep_server # [   14.350844] nsncd[712]: Dec 09 15:54:19.503 INFO started, config: Config { ignored_request_types: {}, worker_count: 8, handoff_timeout: 10s }, path: "/var/run/nscd/socket"
vm-test-run-karakeep> karakeep_server # [   14.362903] systemd[1]: Reached target Host and Network Name Lookups.
vm-test-run-karakeep> karakeep_server # [   14.364993] systemd[1]: Reached target User and Group Name Lookups.
vm-test-run-karakeep> karakeep_server # [   14.372764] systemd[1]: Starting DHCP Client...
vm-test-run-karakeep> karakeep_server # [   14.920149] mousedev: PS/2 mouse device common for all mice
vm-test-run-karakeep> karakeep_server # [   14.654400] systemd[1]: Finished Firewall.
vm-test-run-karakeep> karakeep_server # [   14.656567] systemd[1]: Reached target Preparation for Network.
vm-test-run-karakeep> karakeep_server # [   14.668629] systemd[1]: Starting Address configuration of eth1...
vm-test-run-karakeep> karakeep_server # [   15.137331] input: Power Button as /devices/LNXSYSTM:00/LNXPWRBN:00/input/input3
vm-test-run-karakeep> karakeep_server # [   14.829592] dhcpcd[753]: dhcpcd-10.1.0 starting
vm-test-run-karakeep> karakeep_server # [   15.199054] ACPI: button: Power Button [PWRF]
vm-test-run-karakeep> karakeep_server # [   14.881603] dhcpcd[768]: dev: loaded udev
vm-test-run-karakeep> karakeep_server # [   14.887495] network-addresses-eth1-start[763]: adding address 192.168.1.1/24... done
vm-test-run-karakeep> karakeep_server # [   14.920664] network-addresses-eth1-start[763]: adding address 2001:db8:1::1/64... done
vm-test-run-karakeep> karakeep_server # [   15.279874] 8021q: 802.1Q VLAN Support v1.8
vm-test-run-karakeep> karakeep_server # [   15.283925] 8021q: adding VLAN 0 to HW filter on device eth1
vm-test-run-karakeep> karakeep_server # [   14.985184] systemd[1]: Finished Address configuration of eth1.
vm-test-run-karakeep> karakeep_server # [   15.002412] systemd[1]: Starting Networking Setup...
vm-test-run-karakeep> karakeep_server # [   15.363678] rtc_cmos 00:05: RTC can wake from S4
vm-test-run-karakeep> karakeep_server # [   15.468656] rtc_cmos 00:05: registered as rtc0
vm-test-run-karakeep> karakeep_server # [   15.503076] parport_pc 00:03: reported by Plug and Play ACPI
vm-test-run-karakeep> karakeep_server # [   15.514457] rtc_cmos 00:05: setting system clock to 2025-12-09T15:54:20 UTC (1765295660)
vm-test-run-karakeep> karakeep_server # [   15.543633] Floppy drive(s): fd0 is 2.88M AMI BIOS
vm-test-run-karakeep> karakeep_server # [   15.552022] parport0: PC-style at 0x378, irq 7 [PCSPP(,...)]
vm-test-run-karakeep> karakeep_server # [   15.632144] rtc_cmos 00:05: alarms up to one day, y3k, 242 bytes nvram, hpet irqs
vm-test-run-karakeep> karakeep_server # [   15.664005] FDC 0 is a S82078B
vm-test-run-karakeep> karakeep_server # [   15.686392] cfg80211: Loading compiled-in X.509 certificates for regulatory database
vm-test-run-karakeep> karakeep_server # [   15.738410] Loaded X.509 cert 'sforshee: 00b28ddf47aef9cea7'
vm-test-run-karakeep> karakeep_server # [   15.742160] Loaded X.509 cert 'wens: 61c038651aabdcf94bd0ac7ff06c7248db18c600'
vm-test-run-karakeep> karakeep_server # [   15.750324] platform regulatory.0: Direct firmware load for regulatory.db failed with error -2
vm-test-run-karakeep> karakeep_server # [   15.771948] cfg80211: failed to load regulatory.db
vm-test-run-karakeep> karakeep_server # [   15.954964] piix4_smbus 0000:00:01.3: SMBus Host Controller at 0x700, revision 0
vm-test-run-karakeep> karakeep_server # [   15.630878] dhcpcd[814]: /nix/store/rzqs9hvc2vgnsgvwgjl73kjf1ygy5mjb-openresolv-3.13.2/sbin/.resolvconf-wrapped: line 888: kill: (779) - Operation not permitted
vm-test-run-karakeep> karakeep_server # [   15.640133] dhcpcd[814]: clearing stale lock pid 779
vm-test-run-karakeep> karakeep_server # [   15.666364] systemd[1]: Finished Networking Setup.
vm-test-run-karakeep> karakeep_server # [   15.674973] systemd[1]: Reached target Network.
vm-test-run-karakeep> karakeep_server # [   15.684193] systemd[1]: Started karakeep-browser.service.
vm-test-run-karakeep> karakeep_server # [   15.697533] systemd[1]: Starting Initialize Karakeep Data...
vm-test-run-karakeep> karakeep_server # [   15.710223] systemd[1]: Started MeiliSearch daemon.
vm-test-run-karakeep> karakeep_server # [   15.728535] systemd[1]: Starting Permit User Sessions...
vm-test-run-karakeep> karakeep_server # [   16.117425] i2c i2c-0: Memory type 0x07 not supported yet, not instantiating SPD
vm-test-run-karakeep> karakeep_server # [   16.144377] 8021q: adding VLAN 0 to HW filter on device eth0
vm-test-run-karakeep> karakeep_server # [   15.816363] dhcpcd[768]: eth0: waiting for carrier
vm-test-run-karakeep> karakeep_server # [   15.820721] dhcpcd[768]: eth0: carrier acquired
vm-test-run-karakeep> karakeep_server # [   15.926526] dhcpcd[768]: DUID 00:01:00:01:30:cb:02:ad:52:54:00:12:34:56
vm-test-run-karakeep> karakeep_server # [   15.941570] dhcpcd[768]: eth0: IAID 00:12:34:56
vm-test-run-karakeep> karakeep_server # [   16.291384] input: QEMU Virtio Keyboard as /devices/pci0000:00/0000:00:0a.0/virtio7/input/input4
vm-test-run-karakeep> karakeep_server # [   15.964325] systemd[1]: Finished Permit User Sessions.
vm-test-run-karakeep> karakeep_server # [   15.967320] dhcpcd[768]: eth0: adding address fe80::5054:ff:fe12:3456
vm-test-run-karakeep> karakeep_server # [   15.985918] systemd[1]: Started Getty on tty1.
vm-test-run-karakeep> karakeep_server # [   15.989108] systemd[1]: Reached target Login Prompts.
vm-test-run-karakeep> karakeep_server # [   16.692467] bochs-drm 0000:00:02.0: vgaarb: deactivate vga console
vm-test-run-karakeep> karakeep_server # [   16.876446] input: VirtualPS/2 VMware VMMouse as /devices/platform/i8042/serio1/input/input6
vm-test-run-karakeep> karakeep_server # [   16.877749] input: VirtualPS/2 VMware VMMouse as /devices/platform/i8042/serio1/input/input5
vm-test-run-karakeep> karakeep_server # [   16.978149] Console: switching to colour dummy device 80x25
vm-test-run-karakeep> karakeep_server # [   17.153490] [drm] Found bochs VGA, ID 0xb0c5.
vm-test-run-karakeep> karakeep_server # [   17.155437] [drm] Framebuffer size 16384 kB @ 0xfd000000, mmio @ 0xfebd0000.
vm-test-run-karakeep> karakeep_server # [   16.859958] meilisearch[840]: 888b     d888          d8b 888 d8b                                            888
vm-test-run-karakeep> karakeep_server # [   16.871478] meilisearch[840]: 8888b   d8888          Y8P 888 Y8P                                            888
vm-test-run-karakeep> karakeep_server # [   16.879814] meilisearch[840]: 88888b.d88888              888                                                888
vm-test-run-karakeep> karakeep_server # [   16.885654] meilisearch[840]: 888Y88888P888  .d88b.  888 888 888 .d8888b   .d88b.   8888b.  888d888 .d8888b 88888b.
vm-test-run-karakeep> karakeep_server # [   16.892428] meilisearch[840]: 888 Y888P 888 d8P  Y8b 888 888 888 88K      d8P  Y8b     "88b 888P"  d88P"    888 "88b
vm-test-run-karakeep> karakeep_server # [   16.900242] meilisearch[840]: 888  Y8P  888 88888888 888 888 888 "Y8888b. 88888888 .d888888 888    888      888  888
vm-test-run-karakeep> karakeep_server # [   16.908311] meilisearch[840]: 888   "   888 Y8b.     888 888 888      X88 Y8b.     888  888 888    Y88b.    888  888
vm-test-run-karakeep> karakeep_server # [   16.912745] meilisearch[840]: 888       888  "Y8888  888 888 888  88888P'  "Y8888  "Y888888 888     "Y8888P 888  888
vm-test-run-karakeep> karakeep_server # [   16.916335] meilisearch[840]: Config file path:      "none"
vm-test-run-karakeep> karakeep_server # [   16.926216] meilisearch[840]: Database path:         "/var/lib/meilisearch"
vm-test-run-karakeep> karakeep_server # [   16.931659] meilisearch[840]: Server listening on:   "http://127.0.0.1:7700"
vm-test-run-karakeep> karakeep_server # [   16.942742] meilisearch[840]: Environment:           "development"
vm-test-run-karakeep> karakeep_server # [   16.952885] meilisearch[840]: Commit SHA:            "unknown"
vm-test-run-karakeep> karakeep_server # [   16.962680] meilisearch[840]: Commit date:           "unknown"
vm-test-run-karakeep> karakeep_server # [   16.975384] meilisearch[840]: Package version:       "1.15.2"
vm-test-run-karakeep> karakeep_server # [   16.984349] meilisearch[840]: Anonymous telemetry:   "Disabled"
vm-test-run-karakeep> karakeep_server # [   16.990893] meilisearch[840]:  No master key was found. The server will accept unidentified requests.
vm-test-run-karakeep> karakeep_server # [   16.996714] meilisearch[840]:  A master key of at least 16 bytes will be required when switching to a production environment.
vm-test-run-karakeep> karakeep_server # [   17.005954] meilisearch[840]: We generated a new secure master key for you (you can safely use this token):
vm-test-run-karakeep> karakeep_server # [   17.017743] meilisearch[840]: >> --master-key 0DGizhl70Hkp3u1gcdVhqDCpqQUKmrAkjVuAcXmANBw <<
vm-test-run-karakeep> karakeep_server # [   17.026458] meilisearch[840]: Restart Meilisearch with the argument above to use this new and secure master key.
vm-test-run-karakeep> karakeep_server # [   17.032214] meilisearch[840]: Check out Meilisearch Cloud!   https://www.meilisearch.com/cloud?utm_campaign=oss&utm_source=engine&utm_medium=cli
vm-test-run-karakeep> karakeep_server # [   17.041160] meilisearch[840]: Documentation:                 https://www.meilisearch.com/docs
vm-test-run-karakeep> karakeep_server # [   17.051717] meilisearch[840]: Source code:                   https://github.com/meilisearch/meilisearch
vm-test-run-karakeep> karakeep_server # [   17.063920] meilisearch[840]: Discord:                       https://discord.meilisearch.com
vm-test-run-karakeep> karakeep_server # [   17.069619] meilisearch[840]: 2025-12-09T15:54:22.248993Z  INFO actix_server::builder: starting 1 workers
vm-test-run-karakeep> karakeep_server # [   17.083241] meilisearch[840]: 2025-12-09T15:54:22.273014Z  INFO actix_server::server: Actix runtime found; starting in Actix runtime
vm-test-run-karakeep> karakeep_server # [   17.091570] meilisearch[840]: 2025-12-09T15:54:22.273080Z  INFO actix_server::server: starting service: "actix-web-service-127.0.0.1:7700", workers: 1, listening on: 127.0.0.1:7700
vm-test-run-karakeep> karakeep_server # [   17.440548] RAPL PMU: API unit is 2^-32 Joules, 0 fixed counters, 10737418240 ms ovfl timer
vm-test-run-karakeep> karakeep_server # [   17.610134] [drm] Found EDID data blob.
vm-test-run-karakeep> karakeep_server # [   17.640122] [drm] Initialized bochs-drm 1.0.0 for 0000:00:02.0 on minor 0
vm-test-run-karakeep> karakeep_server # [   17.645704] cryptd: max_cpu_qlen set to 1000
vm-test-run-karakeep> karakeep_server # [   17.421987] systemd[1]: Starting Virtual Console Setup...
vm-test-run-karakeep> karakeep_server # [   17.546000] dhcpcd[768]: eth0: soliciting a DHCP lease
vm-test-run-karakeep> karakeep_server # [   17.627436] dhcpcd[768]: eth0: offered 10.0.2.15 from 10.0.2.2
vm-test-run-karakeep> karakeep_server # [   17.643678] dhcpcd[768]: eth0: probing address 10.0.2.15/24
vm-test-run-karakeep> karakeep_server # [   17.927357] fbcon: bochs-drmdrmfb (fb0) is primary device
vm-test-run-karakeep> karakeep_server # [   17.956297] NET: Registered PF_PACKET protocol family
vm-test-run-karakeep> karakeep_server # [   18.024730] AES CTR mode by8 optimization enabled
vm-test-run-karakeep> karakeep_server # [   18.040582] Console: switching to colour frame buffer device 160x50
vm-test-run-karakeep> karakeep_server # [   18.172354] bochs-drm 0000:00:02.0: [drm] fb0: bochs-drmdrmfb frame buffer device
vm-test-run-karakeep> karakeep_server # [   17.675662] systemd-logind[650]: Watching system buttons on /dev/input/event0 (AT Translated Set 2 keyboard)
vm-test-run-karakeep> karakeep_server # [   17.917532] systemd[1]: Listening on Load/Save RF Kill Switch Status /dev/rfkill Watch.
vm-test-run-karakeep> karakeep_server # [   17.936622] systemd-logind[650]: Watching system buttons on /dev/input/event2 (Power Button)
vm-test-run-karakeep> karakeep_server # [   18.287490] dhcpcd[768]: eth0: soliciting an IPv6 router
vm-test-run-karakeep> karakeep_server # [   18.292946] dhcpcd[768]: eth0: Router Advertisement from fe80::2
vm-test-run-karakeep> karakeep_server # [   18.300332] dhcpcd[768]: eth0: adding address fec0::5054:ff:fe12:3456/64
vm-test-run-karakeep> karakeep_server # [   18.310490] dhcpcd[768]: eth0: adding route to fec0::/64
vm-test-run-karakeep> karakeep_server # [   18.314724] dhcpcd[768]: eth0: adding default route via fe80::2
vm-test-run-karakeep> karakeep_server # [   18.776051] ppdev: user-space parallel port driver
vm-test-run-karakeep> karakeep_server # [   18.749814] systemd-logind[650]: Watching system buttons on /dev/input/event3 (QEMU Virtio Keyboard)
vm-test-run-karakeep> karakeep_server # [   19.417409] systemd[1]: systemd-vconsole-setup.service: Deactivated successfully.
vm-test-run-karakeep> karakeep_server # [   19.426873] systemd[1]: Stopped Virtual Console Setup.
vm-test-run-karakeep> karakeep_server # [   19.445090] systemd[1]: Starting Virtual Console Setup...
vm-test-run-karakeep> karakeep_server # [   19.506387] systemd[1]: systemd-vconsole-setup.service: Deactivated successfully.
vm-test-run-karakeep> karakeep_server # [   19.509782] systemd[1]: Stopped Virtual Console Setup.
vm-test-run-karakeep> karakeep_server # [   19.521713] systemd[1]: Starting Virtual Console Setup...
vm-test-run-karakeep> karakeep_server # [   20.509851] systemd[1]: Finished Virtual Console Setup.
vm-test-run-karakeep> karakeep_server # [   22.498412] karakeep-browser-start[838]: [838:964:1209/155427.822667:ERROR:dbus/bus.cc:408] Failed to connect to the bus: Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.
vm-test-run-karakeep> karakeep_server # [   22.562487] karakeep-browser-start[838]: [838:967:1209/155427.888003:ERROR:dbus/bus.cc:408] Failed to connect to the bus: Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.
vm-test-run-karakeep> karakeep_server # [   22.572369] karakeep-browser-start[838]: [838:967:1209/155427.898413:ERROR:dbus/bus.cc:408] Failed to connect to the bus: Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.
vm-test-run-karakeep> karakeep_server # [   22.592829] dhcpcd[768]: eth0: leased 10.0.2.15 for 86400 seconds
vm-test-run-karakeep> karakeep_server # [   22.598617] dhcpcd[768]: eth0: adding route to 10.0.2.0/24
vm-test-run-karakeep> karakeep_server # [   22.605291] dhcpcd[768]: eth0: adding default route via 10.0.2.2
vm-test-run-karakeep> karakeep_server # [   22.878725] karakeep-browser-start[838]: [838:964:1209/155428.204668:ERROR:dbus/bus.cc:408] Failed to connect to the bus: Could not parse server address: Unknown address type (examples of valid types are "tcp" and on UNIX "unix")
vm-test-run-karakeep> karakeep_server # [   22.887728] karakeep-browser-start[838]: [838:964:1209/155428.213743:ERROR:dbus/bus.cc:408] Failed to connect to the bus: Could not parse server address: Unknown address type (examples of valid types are "tcp" and on UNIX "unix")
vm-test-run-karakeep> karakeep_server # [   22.903888] karakeep-browser-start[838]: [838:964:1209/155428.229938:ERROR:dbus/bus.cc:408] Failed to connect to the bus: Could not parse server address: Unknown address type (examples of valid types are "tcp" and on UNIX "unix")
vm-test-run-karakeep> karakeep_server # [   22.914761] karakeep-browser-start[838]: [838:964:1209/155428.240136:ERROR:dbus/bus.cc:408] Failed to connect to the bus: Could not parse server address: Unknown address type (examples of valid types are "tcp" and on UNIX "unix")
vm-test-run-karakeep> karakeep_server # [   23.278743] systemd[1]: Started DHCP Client.
vm-test-run-karakeep> karakeep_server # [   23.615633] karakeep-browser-start[838]: [838:964:1209/155428.938213:ERROR:dbus/bus.cc:408] Failed to connect to the bus: Could not parse server address: Unknown address type (examples of valid types are "tcp" and on UNIX "unix")
vm-test-run-karakeep> karakeep_server # [   24.604249] karakeep-browser-start[838]: [838:964:1209/155429.929476:ERROR:dbus/bus.cc:408] Failed to connect to the bus: Could not parse server address: Unknown address type (examples of valid types are "tcp" and on UNIX "unix")
vm-test-run-karakeep> karakeep_server # [   25.385873] karakeep-browser-start[838]: DevTools listening on ws://127.0.0.1:9222/devtools/browser/283b8cea-248d-4f2e-8b5b-015dc520f57e
vm-test-run-karakeep> karakeep_server # [   26.782078] karakeep-browser-start[838]: [838:838:1209/155432.107663:ERROR:dbus/object_proxy.cc:590] Failed to call method: org.freedesktop.DBus.NameHasOwner: object_path= /org/freedesktop/DBus: unknown error type:
vm-test-run-karakeep> karakeep_server # [   26.910128] karakeep-browser-start[838]: [838:838:1209/155432.236038:ERROR:dbus/object_proxy.cc:590] Failed to call method: org.freedesktop.DBus.NameHasOwner: object_path= /org/freedesktop/DBus: unknown error type:
vm-test-run-karakeep> karakeep_server # [   26.920500] karakeep-browser-start[838]: [838:964:1209/155432.246413:ERROR:dbus/bus.cc:408] Failed to connect to the bus: Could not parse server address: Unknown address type (examples of valid types are "tcp" and on UNIX "unix")
vm-test-run-karakeep> karakeep_server # [   26.925843] karakeep-browser-start[838]: [838:964:1209/155432.246538:ERROR:dbus/bus.cc:408] Failed to connect to the bus: Could not parse server address: Unknown address type (examples of valid types are "tcp" and on UNIX "unix")
vm-test-run-karakeep> karakeep_server # [   26.985914] karakeep-browser-start[838]: [838:838:1209/155432.311623:ERROR:dbus/object_proxy.cc:590] Failed to call method: org.freedesktop.DBus.NameHasOwner: object_path= /org/freedesktop/DBus: unknown error type:
vm-test-run-karakeep> karakeep_server # [   27.668251] karakeep-browser-start[838]: [838:1106:1209/155432.993692:ERROR:dbus/bus.cc:408] Failed to connect to the bus: Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.
vm-test-run-karakeep> karakeep_server # [   27.680434] karakeep-browser-start[838]: [838:1106:1209/155433.006527:ERROR:dbus/bus.cc:408] Failed to connect to the bus: Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.
vm-test-run-karakeep> karakeep_server # [   27.693095] karakeep-browser-start[838]: [838:1106:1209/155433.017995:ERROR:dbus/bus.cc:408] Failed to connect to the bus: Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.
vm-test-run-karakeep> karakeep_server # [   27.703370] karakeep-browser-start[838]: [838:1106:1209/155433.028739:ERROR:dbus/bus.cc:408] Failed to connect to the bus: Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.
vm-test-run-karakeep> karakeep_server # [   27.716154] karakeep-browser-start[838]: [838:1106:1209/155433.040103:ERROR:dbus/bus.cc:408] Failed to connect to the bus: Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.
vm-test-run-karakeep> karakeep_server # [   27.731512] karakeep-browser-start[838]: [838:838:1209/155433.057602:ERROR:dbus/object_proxy.cc:590] Failed to call method: org.freedesktop.DBus.NameHasOwner: object_path= /org/freedesktop/DBus: unknown error type:
vm-test-run-karakeep> karakeep_server # [   27.748842] karakeep-browser-start[838]: [838:838:1209/155433.074918:ERROR:dbus/object_proxy.cc:590] Failed to call method: org.freedesktop.DBus.NameHasOwner: object_path= /org/freedesktop/DBus: unknown error type:
vm-test-run-karakeep> karakeep_server # [   28.034856] systemd[1]: Finished Initialize Karakeep Data.
vm-test-run-karakeep> karakeep_server # [   28.047906] systemd[1]: Started Karakeep Workers.
vm-test-run-karakeep> karakeep_server # [   28.055318] systemd[1]: Started Karakeep Web.
vm-test-run-karakeep> karakeep_server # [   28.058801] systemd[1]: Reached target Multi-User System.
vm-test-run-karakeep> karakeep_server # [   28.066953] systemd[1]: Startup finished in 6.198s (kernel) + 21.859s (userspace) = 28.057s.
vm-test-run-karakeep> karakeep_server: (finished: waiting for unit karakeep-web, in 30.67 seconds)
vm-test-run-karakeep> karakeep_server: waiting for success: curl -sS -f http://karakeep_server:3001/api/health
vm-test-run-karakeep> karakeep_server # curl: (7) Failed to connect to karakeep_server port 3001 after 18 ms: Could not connect to server
vm-test-run-karakeep> karakeep_server # curl: (7) Failed to connect to karakeep_server port 3001 after 13 ms: Could not connect to server
vm-test-run-karakeep> karakeep_server # curl: (7) Failed to connect to karakeep_server port 3001 after 17 ms: Could not connect to server
vm-test-run-karakeep> karakeep_server # [   31.431653] start-web[1111]:   ▲ Next.js 14.2.25
vm-test-run-karakeep> karakeep_server # [   31.437218] start-web[1111]:   - Local:        http://localhost:3001
vm-test-run-karakeep> karakeep_server # [   31.440973] start-web[1111]:   - Network:      http://0.0.0.0:3001
vm-test-run-karakeep> karakeep_server # [   31.448364] start-web[1111]:  ✓ Starting...
vm-test-run-karakeep> karakeep_server # [   33.873738] start-web[1111]:  ✓ Ready in 5.4s
vm-test-run-karakeep> karakeep_server: (finished: waiting for success: curl -sS -f http://karakeep_server:3001/api/health, in 6.37 seconds)
vm-test-run-karakeep> (finished: run the VM test script, in 37.04 seconds)
vm-test-run-karakeep> test script finished in 37.18s
vm-test-run-karakeep> cleanup
vm-test-run-karakeep> kill machine (pid 11)
vm-test-run-karakeep> qemu-system-x86_64: terminating on signal 15 from pid 8 (/nix/store/sd81bvmch7njdpwx3lkjslixcbj5mivz-python3-3.13.4/bin/python3.13)
vm-test-run-karakeep> kill vlan (pid 9)
vm-test-run-karakeep> (finished: cleanup, in 0.01 seconds)

Compilation finished at Tue Dec  9 16:54:41, duration 51.9 s
```
:)
