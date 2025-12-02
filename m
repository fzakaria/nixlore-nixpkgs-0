From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cockpit: add plugin system; cockpit-zfs: init at 1.2.12-2
Date: Tue, 02 Dec 2025 21:17:30 +0000
Message-ID: <465963.c3604010663@nixpkgs.nixlore.dev>
In-Reply-To: <465963@nixpkgs.nixlore.dev>
References: <465963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465963#issuecomment-3604010663
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixos test :

Logs
```bash
./result/bin/nixos-test-driver
Machine state will be reset. To keep it, pass --keep-vm-state
start all VLans
start vlan
running vlan (pid 1054392; ctl /run/user/1000/vde1.ctl)
(finished: start all VLans, in 0.00 seconds)
Test will time out and terminate in 3600 seconds
run the VM test script
additionally exposed symbols:
    client, server,
    vlan1,
    start_all, test_script, machines, vlans, driver, log, os, create_machine, subtest, run_tests, join_all, retry, serial_stdout_off, serial_stdout_on, polling_condition, Machine, t, debug
start all VMs
client: starting vm
mke2fs 1.47.3 (8-Jul-2025)
VNC server running on ::1:5900
client # Disk image does not exist, creating the virtualisation disk image...
client: QEMU running (pid 1054394)
client # Formatting '/run/user/1000/vm-state-client/tmp.7XyPbfobYt', fmt=raw size=1073741824
server: starting vm
client # Rejet des blocs de périphérique : complété     
client # En train de créer un système de fichiers avec 262144 4k blocs et 65536 i-noeuds.
client # UUID de système de fichiers=d3d72fd7-2dbf-45e7-a303-358a30b41b7c
client # Superblocs de secours stockés sur les blocs :
client #        32768, 98304, 163840, 229376
client # 
client # Allocation des tables de groupe : complété
client # Écriture des tables d'i-noeuds : complété
client # Création du journal (8192 blocs) : complété
client # Écriture des superblocs et de l'information de comptabilité du système de
client # fichiers : complété
client # 
client # Virtualisation disk image created.
mke2fs 1.47.3 (8-Jul-2025)
VNC server running on ::1:5901
server # Disk image does not exist, creating the virtualisation disk image...
server: QEMU running (pid 1054418)
server # Formatting '/run/user/1000/vm-state-server/tmp.0EnwPnppjT', fmt=raw size=1073741824
server # Rejet des blocs de périphérique : complété     
server # En train de créer un système de fichiers avec 262144 4k blocs et 65536 i-noeuds.
server # UUID de système de fichiers=9c9cba35-7b5e-4704-8a66-6d32dcb54490
server # Superblocs de secours stockés sur les blocs :
server #        32768, 98304, 163840, 229376
server # 
server # Allocation des tables de groupe : complété
server # Écriture des tables d'i-noeuds : complété
server # Création du journal (8192 blocs) : complété
server # Écriture des superblocs et de l'information de comptabilité du système de
server # fichiers : complété
server # 
server # Virtualisation disk image created.
(finished: start all VMs, in 0.29 seconds)
server: waiting for unit sockets.target
server: waiting for the VM to finish booting
client # [    0.000000] Linux version 6.12.60 (nixbld@localhost) (gcc (GCC) 14.3.0, GNU ld (GNU Binutils) 2.44) #1-NixOS SMP PREEMPT_DYNAMIC Mon Dec  1 10:43:41 UTC 2025
client # [    0.000000] Command line: console=ttyS0 console=tty0 panic=1 boot.panic_on_fail clocksource=acpi_pm loglevel=7 net.ifnames=0 lsm=landlock,yama,bpf init=/nix/store/58f5fxx7aw07wvxlfgiw6w8s0z7r49qv-nixos-system-client-test/init regInfo=/nix/store/4bl1drrj5pd2jjq3d4i0s5y6qypdkfb0-closure-info/registration console=ttyS0,115200n8 console=tty0
client # [    0.000000] BIOS-provided physical RAM map:
client # [    0.000000] BIOS-e820: [mem 0x0000000000000000-0x000000000009fbff] usable
client # [    0.000000] BIOS-e820: [mem 0x000000000009fc00-0x000000000009ffff] reserved
client # [    0.000000] BIOS-e820: [mem 0x00000000000f0000-0x00000000000fffff] reserved
client # [    0.000000] BIOS-e820: [mem 0x0000000000100000-0x000000003ffdafff] usable
client # [    0.000000] BIOS-e820: [mem 0x000000003ffdb000-0x000000003fffffff] reserved
client # [    0.000000] BIOS-e820: [mem 0x00000000feffc000-0x00000000feffffff] reserved
client # [    0.000000] BIOS-e820: [mem 0x00000000fffc0000-0x00000000ffffffff] reserved
client # [    0.000000] BIOS-e820: [mem 0x000000fd00000000-0x000000ffffffffff] reserved
client # [    0.000000] NX (Execute Disable) protection: active
client # [    0.000000] APIC: Static calls initialized
client # [    0.000000] SMBIOS 2.8 present.
client # [    0.000000] DMI: QEMU Standard PC (i440FX + PIIX, 1996), BIOS rel-1.17.0-0-gb52ca86e094d-prebuilt.qemu.org 04/01/2014
client # [    0.000000] DMI: Memory slots populated: 1/1
client # [    0.000000] Hypervisor detected: KVM
client # [    0.000000] last_pfn = 0x3ffdb max_arch_pfn = 0x400000000
client # [    0.000000] kvm-clock: Using msrs 4b564d01 and 4b564d00
client # [    0.000000] kvm-clock: using sched offset of 351591777 cycles
client # [    0.000002] clocksource: kvm-clock: mask: 0xffffffffffffffff max_cycles: 0x1cd42e4dffb, max_idle_ns: 881590591483 ns
client # [    0.000006] tsc: Detected 3293.812 MHz processor
client # [    0.000768] last_pfn = 0x3ffdb max_arch_pfn = 0x400000000
client # [    0.000802] MTRR map: 4 entries (3 fixed + 1 variable; max 19), built from 8 variable MTRRs
client # [    0.000805] x86/PAT: Configuration [0-7]: WB  WC  UC- UC  WB  WP  UC- WT
client # [    0.002507] found SMP MP-table at [mem 0x000f5470-0x000f547f]
client # [    0.002526] Using GB pages for direct mapping
client # [    0.002662] RAMDISK: [mem 0x3f3ce000-0x3ffcffff]
client # [    0.002671] ACPI: Early table checksum verification disabled
client # [    0.002675] ACPI: RSDP 0x00000000000F5290 000014 (v00 BOCHS )
client # [    0.002679] ACPI: RSDT 0x000000003FFE23D9 000034 (v01 BOCHS  BXPC     00000001 BXPC 00000001)
client # [    0.002683] ACPI: FACP 0x000000003FFE228D 000074 (v01 BOCHS  BXPC     00000001 BXPC 00000001)
client # [    0.002688] ACPI: DSDT 0x000000003FFE0040 00224D (v01 BOCHS  BXPC     00000001 BXPC 00000001)
client # [    0.002691] ACPI: FACS 0x000000003FFE0000 000040
client # [    0.002692] ACPI: APIC 0x000000003FFE2301 000078 (v03 BOCHS  BXPC     00000001 BXPC 00000001)
client # [    0.002694] ACPI: HPET 0x000000003FFE2379 000038 (v01 BOCHS  BXPC     00000001 BXPC 00000001)
client # [    0.002696] ACPI: WAET 0x000000003FFE23B1 000028 (v01 BOCHS  BXPC     00000001 BXPC 00000001)
client # [    0.002698] ACPI: Reserving FACP table memory at [mem 0x3ffe228d-0x3ffe2300]
client # [    0.002699] ACPI: Reserving DSDT table memory at [mem 0x3ffe0040-0x3ffe228c]
client # [    0.002699] ACPI: Reserving FACS table memory at [mem 0x3ffe0000-0x3ffe003f]
client # [    0.002700] ACPI: Reserving APIC table memory at [mem 0x3ffe2301-0x3ffe2378]
client # [    0.002701] ACPI: Reserving HPET table memory at [mem 0x3ffe2379-0x3ffe23b0]
client # [    0.002701] ACPI: Reserving WAET table memory at [mem 0x3ffe23b1-0x3ffe23d8]
client # [    0.003190] No NUMA configuration found
client # [    0.003193] Faking a node at [mem 0x0000000000000000-0x000000003ffdafff]
client # [    0.003196] NODE_DATA(0) allocated [mem 0x3ffd58c0-0x3ffdadff]
client # [    0.003222] Zone ranges:
client # [    0.003223]   DMA      [mem 0x0000000000001000-0x0000000000ffffff]
client # [    0.003224]   DMA32    [mem 0x0000000001000000-0x000000003ffdafff]
client # [    0.003226]   Normal   empty
client # [    0.003227]   Device   empty
client # [    0.003228] Movable zone start for each node
client # [    0.003228] Early memory node ranges
client # [    0.003229]   node   0: [mem 0x0000000000001000-0x000000000009efff]
client # [    0.003230]   node   0: [mem 0x0000000000100000-0x000000003ffdafff]
client # [    0.003231] Initmem setup node 0 [mem 0x0000000000001000-0x000000003ffdafff]
client # [    0.003431] On node 0, zone DMA: 1 pages in unavailable ranges
client # [    0.003457] On node 0, zone DMA: 97 pages in unavailable ranges
client # [    0.005745] On node 0, zone DMA32: 37 pages in unavailable ranges
client # [    0.006619] ACPI: PM-Timer IO Port: 0x608
client # [    0.006637] ACPI: LAPIC_NMI (acpi_id[0xff] dfl dfl lint[0x1])
client # [    0.006666] IOAPIC[0]: apic_id 0, version 17, address 0xfec00000, GSI 0-23
client # [    0.006669] ACPI: INT_SRC_OVR (bus 0 bus_irq 0 global_irq 2 dfl dfl)
client # [    0.006671] ACPI: INT_SRC_OVR (bus 0 bus_irq 5 global_irq 5 high level)
client # [    0.006672] ACPI: INT_SRC_OVR (bus 0 bus_irq 9 global_irq 9 high level)
client # [    0.006673] ACPI: INT_SRC_OVR (bus 0 bus_irq 10 global_irq 10 high level)
client # [    0.006675] ACPI: INT_SRC_OVR (bus 0 bus_irq 11 global_irq 11 high level)
client # [    0.006678] ACPI: Using ACPI (MADT) for SMP configuration information
client # [    0.006679] ACPI: HPET id: 0x8086a201 base: 0xfed00000
client # [    0.006686] TSC deadline timer available
client # [    0.006703] CPU topo: Max. logical packages:   1
client # [    0.006704] CPU topo: Max. logical dies:       1
client # [    0.006705] CPU topo: Max. dies per package:   1
client # [    0.006720] CPU topo: Max. threads per core:   1
client # [    0.006721] CPU topo: Num. cores per package:     1
client # [    0.006722] CPU topo: Num. threads per package:   1
client # [    0.006723] CPU topo: Allowing 1 present CPUs plus 0 hotplug CPUs
client # [    0.006749] kvm-guest: APIC: eoi() replaced with kvm_guest_apic_eoi_write()
client # [    0.006784] PM: hibernation: Registered nosave memory: [mem 0x00000000-0x00000fff]
client # [    0.006785] PM: hibernation: Registered nosave memory: [mem 0x0009f000-0x000fffff]
client # [    0.006788] [mem 0x40000000-0xfeffbfff] available for PCI devices
client # [    0.006789] Booting paravirtualized kernel on KVM
client # [    0.006792] clocksource: refined-jiffies: mask: 0xffffffff max_cycles: 0xffffffff, max_idle_ns: 1910969940391419 ns
client # [    0.010609] setup_percpu: NR_CPUS:384 nr_cpumask_bits:1 nr_cpu_ids:1 nr_node_ids:1
client # [    0.010817] percpu: Embedded 116 pages/cpu s294912 r65536 d114688 u2097152
client # [    0.010848] kvm-guest: PV spinlocks disabled, single CPU
client # [    0.010850] Kernel command line: console=ttyS0 console=tty0 panic=1 boot.panic_on_fail clocksource=acpi_pm loglevel=7 net.ifnames=0 lsm=landlock,yama,bpf init=/nix/store/58f5fxx7aw07wvxlfgiw6w8s0z7r49qv-nixos-system-client-test/init regInfo=/nix/store/4bl1drrj5pd2jjq3d4i0s5y6qypdkfb0-closure-info/registration console=ttyS0,115200n8 console=tty0
client # [    0.010927] Unknown kernel command line parameters "regInfo=/nix/store/4bl1drrj5pd2jjq3d4i0s5y6qypdkfb0-closure-info/registration", will be passed to user space.
client # [    0.010946] random: crng init done
client # [    0.011033] Dentry cache hash table entries: 131072 (order: 8, 1048576 bytes, linear)
client # [    0.011082] Inode-cache hash table entries: 65536 (order: 7, 524288 bytes, linear)
client # [    0.011105] Fallback order for Node 0: 0
client # [    0.011108] Built 1 zonelists, mobility grouping on.  Total pages: 262009
client # [    0.011109] Policy zone: DMA32
server # [    0.000000] Linux version 6.12.60 (nixbld@localhost) (gcc (GCC) 14.3.0, GNU ld (GNU Binutils) 2.44) #1-NixOS SMP PREEMPT_DYNAMIC Mon Dec  1 10:43:41 UTC 2025
client # [    0.011314] mem auto-init: stack:all(zero), heap alloc:on, heap free:off
client # [    0.014065] SLUB: HWalign=64, Order=0-3, MinObjects=0, CPUs=1, Nodes=1
client # [    0.014313] allocated 2097152 bytes of page_ext
client # [    0.014327] ftrace: allocating 46208 entries in 181 pages
server # [    0.000000] Command line: console=ttyS0 console=tty0 panic=1 boot.panic_on_fail clocksource=acpi_pm loglevel=7 net.ifnames=0 lsm=landlock,yama,bpf init=/nix/store/6axdwq874b9hn8iz6v14hhvk5nx4mq9l-nixos-system-server-test/init regInfo=/nix/store/lgcndr26y274sal6ynkab7id8q5icbr6-closure-info/registration console=ttyS0,115200n8 console=tty0
client # [    0.023441] ftrace: allocated 181 pages with 5 groups
server # [    0.000000] BIOS-provided physical RAM map:
client # [    0.024221] Dynamic Preempt: voluntary
server # [    0.000000] BIOS-e820: [mem 0x0000000000000000-0x000000000009fbff] usable
client # [    0.024566] rcu: Preemptible hierarchical RCU implementation.
client # [    0.024567] rcu:    RCU event tracing is enabled.
server # [    0.000000] BIOS-e820: [mem 0x000000000009fc00-0x000000000009ffff] reserved
client # [    0.024568] rcu:    RCU restricting CPUs from NR_CPUS=384 to nr_cpu_ids=1.
server # [    0.000000] BIOS-e820: [mem 0x00000000000f0000-0x00000000000fffff] reserved
client # [    0.024569]         Trampoline variant of Tasks RCU enabled.
server # [    0.000000] BIOS-e820: [mem 0x0000000000100000-0x000000003ffdafff] usable
client # [    0.024570]         Rude variant of Tasks RCU enabled.
server # [    0.000000] BIOS-e820: [mem 0x000000003ffdb000-0x000000003fffffff] reserved
client # [    0.024570]         Tracing variant of Tasks RCU enabled.
server # [    0.000000] BIOS-e820: [mem 0x00000000feffc000-0x00000000feffffff] reserved
client # [    0.024571] rcu: RCU calculated value of scheduler-enlistment delay is 100 jiffies.
server # [    0.000000] BIOS-e820: [mem 0x00000000fffc0000-0x00000000ffffffff] reserved
client # [    0.024572] rcu: Adjusting geometry for rcu_fanout_leaf=16, nr_cpu_ids=1
server # [    0.000000] BIOS-e820: [mem 0x000000fd00000000-0x000000ffffffffff] reserved
client # [    0.024582] RCU Tasks: Setting shift to 0 and lim to 1 rcu_task_cb_adjust=1 rcu_task_cpu_ids=1.
server # [    0.000000] NX (Execute Disable) protection: active
server # [    0.000000] APIC: Static calls initialized
server # [    0.000000] SMBIOS 2.8 present.
client # [    0.024583] RCU Tasks Rude: Setting shift to 0 and lim to 1 rcu_task_cb_adjust=1 rcu_task_cpu_ids=1.
server # [    0.000000] DMI: QEMU Standard PC (i440FX + PIIX, 1996), BIOS rel-1.17.0-0-gb52ca86e094d-prebuilt.qemu.org 04/01/2014
client # [    0.024584] RCU Tasks Trace: Setting shift to 0 and lim to 1 rcu_task_cb_adjust=1 rcu_task_cpu_ids=1.
server # [    0.000000] DMI: Memory slots populated: 1/1
server # [    0.000000] Hypervisor detected: KVM
client # [    0.028636] NR_IRQS: 24832, nr_irqs: 256, preallocated irqs: 16
server # [    0.000000] last_pfn = 0x3ffdb max_arch_pfn = 0x400000000
client # [    0.028839] rcu: srcu_init: Setting srcu_struct sizes based on contention.
server # [    0.000000] kvm-clock: Using msrs 4b564d01 and 4b564d00
server # [    0.000000] kvm-clock: using sched offset of 352797498 cycles
client # [    0.028929] kfence: initialized - using 2097152 bytes for 255 objects at 0x(____ptrval____)-0x(____ptrval____)
client # [    0.035317] Console: colour VGA+ 80x25
client # [    0.035322] printk: legacy console [tty0] enabled
server # [    0.000002] clocksource: kvm-clock: mask: 0xffffffffffffffff max_cycles: 0x1cd42e4dffb, max_idle_ns: 881590591483 ns
server # [    0.000005] tsc: Detected 3293.812 MHz processor
client # [    0.071729] printk: legacy console [ttyS0] enabled
server # [    0.000763] last_pfn = 0x3ffdb max_arch_pfn = 0x400000000
client # [    0.233376] ACPI: Core revision 20240827
server # [    0.000796] MTRR map: 4 entries (3 fixed + 1 variable; max 19), built from 8 variable MTRRs
server # [    0.000799] x86/PAT: Configuration [0-7]: WB  WC  UC- UC  WB  WP  UC- WT
client # [    0.234835] clocksource: hpet: mask: 0xffffffff max_cycles: 0xffffffff, max_idle_ns: 19112604467 ns
server # [    0.002564] found SMP MP-table at [mem 0x000f5470-0x000f547f]
client # [    0.237592] APIC: Switch to symmetric I/O mode setup
server # [    0.002578] Using GB pages for direct mapping
client # [    0.239318] x2apic enabled
server # [    0.002680] RAMDISK: [mem 0x3f3cd000-0x3ffcffff]
server # [    0.002688] ACPI: Early table checksum verification disabled
client # [    0.240613] APIC: Switched APIC routing to: physical x2apic
server # [    0.002690] ACPI: RSDP 0x00000000000F5290 000014 (v00 BOCHS )
server # [    0.002694] ACPI: RSDT 0x000000003FFE23D9 000034 (v01 BOCHS  BXPC     00000001 BXPC 00000001)
client # [    0.243434] ..TIMER: vector=0x30 apic1=0 pin1=2 apic2=-1 pin2=-1
server # [    0.002698] ACPI: FACP 0x000000003FFE228D 000074 (v01 BOCHS  BXPC     00000001 BXPC 00000001)
server # [    0.002702] ACPI: DSDT 0x000000003FFE0040 00224D (v01 BOCHS  BXPC     00000001 BXPC 00000001)
client # [    0.245209] clocksource: tsc-early: mask: 0xffffffffffffffff max_cycles: 0x2f7a76a4ebd, max_idle_ns: 440795230158 ns
server # [    0.002705] ACPI: FACS 0x000000003FFE0000 000040
client # [    0.248169] Calibrating delay loop (skipped) preset value.. 6587.62 BogoMIPS (lpj=3293812)
server # [    0.002707] ACPI: APIC 0x000000003FFE2301 000078 (v03 BOCHS  BXPC     00000001 BXPC 00000001)
server # [    0.002709] ACPI: HPET 0x000000003FFE2379 000038 (v01 BOCHS  BXPC     00000001 BXPC 00000001)
client # [    0.250299] x86/cpu: User Mode Instruction Prevention (UMIP) activated
server # [    0.002710] ACPI: WAET 0x000000003FFE23B1 000028 (v01 BOCHS  BXPC     00000001 BXPC 00000001)
client # [    0.251286] Last level iTLB entries: 4KB 512, 2MB 255, 4MB 127
server # [    0.002712] ACPI: Reserving FACP table memory at [mem 0x3ffe228d-0x3ffe2300]
client # [    0.252166] Last level dTLB entries: 4KB 512, 2MB 255, 4MB 127, 1GB 0
server # [    0.002713] ACPI: Reserving DSDT table memory at [mem 0x3ffe0040-0x3ffe228c]
client # [    0.253171] Spectre V1 : Mitigation: usercopy/swapgs barriers and __user pointer sanitization
server # [    0.002713] ACPI: Reserving FACS table memory at [mem 0x3ffe0000-0x3ffe003f]
client # [    0.254167] Spectre V2 : Mitigation: Retpolines
server # [    0.002714] ACPI: Reserving APIC table memory at [mem 0x3ffe2301-0x3ffe2378]
server # [    0.002714] ACPI: Reserving HPET table memory at [mem 0x3ffe2379-0x3ffe23b0]
client # [    0.255165] Spectre V2 : Spectre v2 / SpectreRSB: Filling RSB on context switch and VMEXIT
server # [    0.002715] ACPI: Reserving WAET table memory at [mem 0x3ffe23b1-0x3ffe23d8]
server # [    0.003200] No NUMA configuration found
client # [    0.257165] Spectre V2 : Enabling Restricted Speculation for firmware calls
server # [    0.003202] Faking a node at [mem 0x0000000000000000-0x000000003ffdafff]
server # [    0.003206] NODE_DATA(0) allocated [mem 0x3ffd58c0-0x3ffdadff]
client # [    0.258169] Spectre V2 : mitigation: Enabling conditional Indirect Branch Prediction Barrier
server # [    0.003231] Zone ranges:
server # [    0.003232]   DMA      [mem 0x0000000000001000-0x0000000000ffffff]
client # [    0.259167] Speculative Store Bypass: Mitigation: Speculative Store Bypass disabled via prctl
server # [    0.003234]   DMA32    [mem 0x0000000001000000-0x000000003ffdafff]
server # [    0.003235]   Normal   empty
client # [    0.261166] active return thunk: srso_alias_return_thunk
server # [    0.003236]   Device   empty
server # [    0.003237] Movable zone start for each node
client # [    0.263166] Speculative Return Stack Overflow: Mitigation: Safe RET
server # [    0.003237] Early memory node ranges
server # [    0.003238]   node   0: [mem 0x0000000000001000-0x000000000009efff]
client # [    0.264165] Transient Scheduler Attacks: Forcing mitigation on in a VM
server # [    0.003239]   node   0: [mem 0x0000000000100000-0x000000003ffdafff]
client # [    0.265164] Transient Scheduler Attacks: Vulnerable: Clear CPU buffers attempted, no microcode
server # [    0.003240] Initmem setup node 0 [mem 0x0000000000001000-0x000000003ffdafff]
server # [    0.003450] On node 0, zone DMA: 1 pages in unavailable ranges
client # [    0.267184] x86/fpu: Supporting XSAVE feature 0x001: 'x87 floating point registers'
server # [    0.003475] On node 0, zone DMA: 97 pages in unavailable ranges
server # [    0.005489] On node 0, zone DMA32: 37 pages in unavailable ranges
server # [    0.006471] ACPI: PM-Timer IO Port: 0x608
server # [    0.006486] ACPI: LAPIC_NMI (acpi_id[0xff] dfl dfl lint[0x1])
server # [    0.006521] IOAPIC[0]: apic_id 0, version 17, address 0xfec00000, GSI 0-23
client # [    0.269164] x86/fpu: Supporting XSAVE feature 0x002: 'SSE registers'
server # [    0.006524] ACPI: INT_SRC_OVR (bus 0 bus_irq 0 global_irq 2 dfl dfl)
client # [    0.271166] x86/fpu: Supporting XSAVE feature 0x004: 'AVX registers'
server # [    0.006526] ACPI: INT_SRC_OVR (bus 0 bus_irq 5 global_irq 5 high level)
server # [    0.006527] ACPI: INT_SRC_OVR (bus 0 bus_irq 9 global_irq 9 high level)
client # [    0.272165] x86/fpu: Supporting XSAVE feature 0x200: 'Protection Keys User registers'
server # [    0.006528] ACPI: INT_SRC_OVR (bus 0 bus_irq 10 global_irq 10 high level)
client # [    0.274165] x86/fpu: xstate_offset[2]:  576, xstate_sizes[2]:  256
server # [    0.006529] ACPI: INT_SRC_OVR (bus 0 bus_irq 11 global_irq 11 high level)
client # [    0.275164] x86/fpu: xstate_offset[9]:  832, xstate_sizes[9]:    8
server # [    0.006532] ACPI: Using ACPI (MADT) for SMP configuration information
server # [    0.006533] ACPI: HPET id: 0x8086a201 base: 0xfed00000
server # [    0.006539] TSC deadline timer available
client # [    0.276165] x86/fpu: Enabled xstate features 0x207, context size is 840 bytes, using 'compacted' format.
server # [    0.006545] CPU topo: Max. logical packages:   1
server # [    0.006545] CPU topo: Max. logical dies:       1
server # [    0.006546] CPU topo: Max. dies per package:   1
server # [    0.006550] CPU topo: Max. threads per core:   1
server # [    0.006551] CPU topo: Num. cores per package:     1
server # [    0.006552] CPU topo: Num. threads per package:   1
server # [    0.006552] CPU topo: Allowing 1 present CPUs plus 0 hotplug CPUs
server # [    0.006571] kvm-guest: APIC: eoi() replaced with kvm_guest_apic_eoi_write()
server # [    0.006596] PM: hibernation: Registered nosave memory: [mem 0x00000000-0x00000fff]
server # [    0.006598] PM: hibernation: Registered nosave memory: [mem 0x0009f000-0x000fffff]
server # [    0.006600] [mem 0x40000000-0xfeffbfff] available for PCI devices
server # [    0.006601] Booting paravirtualized kernel on KVM
server # [    0.006604] clocksource: refined-jiffies: mask: 0xffffffff max_cycles: 0xffffffff, max_idle_ns: 1910969940391419 ns
server # [    0.010662] setup_percpu: NR_CPUS:384 nr_cpumask_bits:1 nr_cpu_ids:1 nr_node_ids:1
server # [    0.011087] percpu: Embedded 116 pages/cpu s294912 r65536 d114688 u2097152
server # [    0.011139] kvm-guest: PV spinlocks disabled, single CPU
server # [    0.011142] Kernel command line: console=ttyS0 console=tty0 panic=1 boot.panic_on_fail clocksource=acpi_pm loglevel=7 net.ifnames=0 lsm=landlock,yama,bpf init=/nix/store/6axdwq874b9hn8iz6v14hhvk5nx4mq9l-nixos-system-server-test/init regInfo=/nix/store/lgcndr26y274sal6ynkab7id8q5icbr6-closure-info/registration console=ttyS0,115200n8 console=tty0
server # [    0.011238] Unknown kernel command line parameters "regInfo=/nix/store/lgcndr26y274sal6ynkab7id8q5icbr6-closure-info/registration", will be passed to user space.
client # [    0.308026] Freeing SMP alternatives memory: 40K
server # [    0.011260] random: crng init done
client # [    0.309168] pid_max: default: 32768 minimum: 301
server # [    0.011403] Dentry cache hash table entries: 131072 (order: 8, 1048576 bytes, linear)
client # [    0.310243] LSM: initializing lsm=capability,landlock,yama,bpf
client # [    0.312209] landlock: Up and running.
server # [    0.011467] Inode-cache hash table entries: 65536 (order: 7, 524288 bytes, linear)
server # [    0.011494] Fallback order for Node 0: 0
client # [    0.313165] Yama: becoming mindful.
client # [    0.314388] LSM support for eBPF active
server # [    0.011497] Built 1 zonelists, mobility grouping on.  Total pages: 262009
server # [    0.011498] Policy zone: DMA32
server # [    0.011808] mem auto-init: stack:all(zero), heap alloc:on, heap free:off
client # [    0.315211] Mount-cache hash table entries: 2048 (order: 2, 16384 bytes, linear)
server # [    0.014730] SLUB: HWalign=64, Order=0-3, MinObjects=0, CPUs=1, Nodes=1
client # [    0.316169] Mountpoint-cache hash table entries: 2048 (order: 2, 16384 bytes, linear)
server # [    0.015005] allocated 2097152 bytes of page_ext
server # [    0.015024] ftrace: allocating 46208 entries in 181 pages
server # [    0.026256] ftrace: allocated 181 pages with 5 groups
client # [    0.317544] smpboot: CPU0: AMD Ryzen 5 5600H with Radeon Graphics (family: 0x19, model: 0x50, stepping: 0x0)
server # [    0.027079] Dynamic Preempt: voluntary
server # [    0.027298] rcu: Preemptible hierarchical RCU implementation.
client # [    0.318442] Performance Events: Fam17h+ core perfctr, AMD PMU driver.
server # [    0.027299] rcu:    RCU event tracing is enabled.
client # [    0.319170] ... version:                0
server # [    0.027299] rcu:    RCU restricting CPUs from NR_CPUS=384 to nr_cpu_ids=1.
client # [    0.320168] ... bit width:              48
server # [    0.027301]         Trampoline variant of Tasks RCU enabled.
client # [    0.321168] ... generic registers:      6
server # [    0.027302]         Rude variant of Tasks RCU enabled.
client # [    0.322168] ... value mask:             0000ffffffffffff
server # [    0.027302]         Tracing variant of Tasks RCU enabled.
client # [    0.323168] ... max period:             00007fffffffffff
server # [    0.027303] rcu: RCU calculated value of scheduler-enlistment delay is 100 jiffies.
client # [    0.324167] ... fixed-purpose events:   0
server # [    0.027303] rcu: Adjusting geometry for rcu_fanout_leaf=16, nr_cpu_ids=1
client # [    0.325169] ... event mask:             000000000000003f
server # [    0.027314] RCU Tasks: Setting shift to 0 and lim to 1 rcu_task_cb_adjust=1 rcu_task_cpu_ids=1.
client # [    0.326290] signal: max sigframe size: 3376
client # [    0.327258] rcu: Hierarchical SRCU implementation.
server # [    0.027317] RCU Tasks Rude: Setting shift to 0 and lim to 1 rcu_task_cb_adjust=1 rcu_task_cpu_ids=1.
client # [    0.328168] rcu:    Max phase no-delay instances is 400.
server # [    0.027318] RCU Tasks Trace: Setting shift to 0 and lim to 1 rcu_task_cb_adjust=1 rcu_task_cpu_ids=1.
server # [    0.031009] NR_IRQS: 24832, nr_irqs: 256, preallocated irqs: 16
server # [    0.031202] rcu: srcu_init: Setting srcu_struct sizes based on contention.
client # [    0.333375] smp: Bringing up secondary CPUs ...
server # [    0.031292] kfence: initialized - using 2097152 bytes for 255 objects at 0x(____ptrval____)-0x(____ptrval____)
client # [    0.334183] smp: Brought up 1 node, 1 CPU
server # [    0.037651] Console: colour VGA+ 80x25
server # [    0.037655] printk: legacy console [tty0] enabled
client # [    0.335170] smpboot: Total of 1 processors activated (6587.62 BogoMIPS)
server # [    0.076569] printk: legacy console [ttyS0] enabled
server # [    0.238892] ACPI: Core revision 20240827
client # [    0.336426] Memory: 962144K/1048036K available (16384K kernel code, 2645K rwdata, 12580K rodata, 3408K init, 3360K bss, 78832K reserved, 0K cma-reserved)
server # [    0.240291] clocksource: hpet: mask: 0xffffffff max_cycles: 0xffffffff, max_idle_ns: 19112604467 ns
client # [    0.337317] devtmpfs: initialized
server # [    0.242680] APIC: Switch to symmetric I/O mode setup
client # [    0.338250] x86/mm: Memory block size: 128MB
server # [    0.244187] x2apic enabled
server # [    0.245240] APIC: Switched APIC routing to: physical x2apic
client # [    0.339695] clocksource: jiffies: mask: 0xffffffff max_cycles: 0xffffffff, max_idle_ns: 1911260446275000 ns
client # [    0.340174] futex hash table entries: 256 (order: 2, 16384 bytes, linear)
server # [    0.247737] ..TIMER: vector=0x30 apic1=0 pin1=2 apic2=-1 pin2=-1
client # [    0.341312] pinctrl core: initialized pinctrl subsystem
server # [    0.249388] clocksource: tsc-early: mask: 0xffffffffffffffff max_cycles: 0x2f7a76a4ebd, max_idle_ns: 440795230158 ns
client # [    0.342443] PM: RTC time: 21:14:26, date: 2025-12-02
server # [    0.251969] Calibrating delay loop (skipped) preset value.. 6587.62 BogoMIPS (lpj=3293812)
client # [    0.344698] NET: Registered PF_NETLINK/PF_ROUTE protocol family
server # [    0.253187] x86/cpu: User Mode Instruction Prevention (UMIP) activated
client # [    0.345370] DMA: preallocated 128 KiB GFP_KERNEL pool for atomic allocations
server # [    0.255166] Last level iTLB entries: 4KB 512, 2MB 255, 4MB 127
client # [    0.346186] DMA: preallocated 128 KiB GFP_KERNEL|GFP_DMA pool for atomic allocations
server # [    0.255969] Last level dTLB entries: 4KB 512, 2MB 255, 4MB 127, 1GB 0
client # [    0.347188] DMA: preallocated 128 KiB GFP_KERNEL|GFP_DMA32 pool for atomic allocations
server # [    0.256975] Spectre V1 : Mitigation: usercopy/swapgs barriers and __user pointer sanitization
client # [    0.348190] audit: initializing netlink subsys (disabled)
server # [    0.257967] Spectre V2 : Mitigation: Retpolines
client # [    0.349247] audit: type=2000 audit(1764710066.843:1): state=initialized audit_enabled=0 res=1
server # [    0.258965] Spectre V2 : Spectre v2 / SpectreRSB: Filling RSB on context switch and VMEXIT
client # [    0.350311] thermal_sys: Registered thermal governor 'bang_bang'
server # [    0.259966] Spectre V2 : Enabling Restricted Speculation for firmware calls
client # [    0.350313] thermal_sys: Registered thermal governor 'step_wise'
client # [    0.351175] thermal_sys: Registered thermal governor 'user_space'
server # [    0.260969] Spectre V2 : mitigation: Enabling conditional Indirect Branch Prediction Barrier
client # [    0.352186] cpuidle: using governor menu
server # [    0.261966] Speculative Store Bypass: Mitigation: Speculative Store Bypass disabled via prctl
client # [    0.355156] acpiphp: ACPI Hot Plug PCI Controller Driver version: 0.5
server # [    0.262966] active return thunk: srso_alias_return_thunk
client # [    0.356407] PCI: Using configuration type 1 for base access
server # [    0.263968] Speculative Return Stack Overflow: Mitigation: Safe RET
client # [    0.357170] PCI: Using configuration type 1 for extended access
server # [    0.264971] Transient Scheduler Attacks: Forcing mitigation on in a VM
client # [    0.358476] kprobes: kprobe jump-optimization is enabled. All kprobes are optimized if possible.
server # [    0.266965] Transient Scheduler Attacks: Vulnerable: Clear CPU buffers attempted, no microcode
server # [    0.267988] x86/fpu: Supporting XSAVE feature 0x001: 'x87 floating point registers'
server # [    0.269964] x86/fpu: Supporting XSAVE feature 0x002: 'SSE registers'
server # [    0.271965] x86/fpu: Supporting XSAVE feature 0x004: 'AVX registers'
server # [    0.273965] x86/fpu: Supporting XSAVE feature 0x200: 'Protection Keys User registers'
server # [    0.274965] x86/fpu: xstate_offset[2]:  576, xstate_sizes[2]:  256
server # [    0.275965] x86/fpu: xstate_offset[9]:  832, xstate_sizes[9]:    8
server # [    0.276964] x86/fpu: Enabled xstate features 0x207, context size is 840 bytes, using 'compacted' format.
client # [    0.380201] HugeTLB: registered 1.00 GiB page size, pre-allocated 0 pages
client # [    0.381168] HugeTLB: 16380 KiB vmemmap can be freed for a 1.00 GiB page
client # [    0.382169] HugeTLB: registered 2.00 MiB page size, pre-allocated 0 pages
client # [    0.383168] HugeTLB: 28 KiB vmemmap can be freed for a 2.00 MiB page
client # [    0.389763] ACPI: Added _OSI(Module Device)
client # [    0.390714] ACPI: Added _OSI(Processor Device)
client # [    0.391169] ACPI: Added _OSI(Processor Aggregator Device)
client # [    0.393983] ACPI: 1 ACPI AML tables successfully acquired and loaded
client # [    0.396424] ACPI: Interpreter enabled
client # [    0.397189] ACPI: PM: (supports S0 S3 S4 S5)
client # [    0.398170] ACPI: Using IOAPIC for interrupt routing
server # [    0.308525] Freeing SMP alternatives memory: 40K
server # [    0.308967] pid_max: default: 32768 minimum: 301
client # [    0.399228] PCI: Using host bridge windows from ACPI; if necessary, use "pci=nocrs" and report a bug
server # [    0.311034] LSM: initializing lsm=capability,landlock,yama,bpf
client # [    0.400168] PCI: Using E820 reservations for host bridge windows
server # [    0.312074] landlock: Up and running.
client # [    0.401340] ACPI: Enabled 2 GPEs in block 00 to 0F
server # [    0.312965] Yama: becoming mindful.
server # [    0.315099] LSM support for eBPF active
server # [    0.316044] Mount-cache hash table entries: 2048 (order: 2, 16384 bytes, linear)
server # [    0.316974] Mountpoint-cache hash table entries: 2048 (order: 2, 16384 bytes, linear)
client # [    0.407462] ACPI: PCI Root Bridge [PCI0] (domain 0000 [bus 00-ff])
server # [    0.320362] smpboot: CPU0: AMD Ryzen 5 5600H with Radeon Graphics (family: 0x19, model: 0x50, stepping: 0x0)
client # [    0.408194] acpi PNP0A03:00: _OSC: OS supports [ExtendedConfig ASPM ClockPM Segments MSI HPX-Type3]
client # [    0.409784] acpiphp: Slot [3] registered
server # [    0.321587] Performance Events: Fam17h+ core perfctr, AMD PMU driver.
client # [    0.410223] acpiphp: Slot [4] registered
server # [    0.321977] ... version:                0
server # [    0.322973] ... bit width:              48
client # [    0.411229] acpiphp: Slot [5] registered
server # [    0.323969] ... generic registers:      6
client # [    0.412212] acpiphp: Slot [6] registered
client # [    0.413207] acpiphp: Slot [7] registered
server # [    0.324969] ... value mask:             0000ffffffffffff
client # [    0.414207] acpiphp: Slot [8] registered
server # [    0.325970] ... max period:             00007fffffffffff
client # [    0.415207] acpiphp: Slot [9] registered
server # [    0.326968] ... fixed-purpose events:   0
client # [    0.416200] acpiphp: Slot [10] registered
server # [    0.327968] ... event mask:             000000000000003f
client # [    0.417208] acpiphp: Slot [11] registered
server # [    0.329077] signal: max sigframe size: 3376
client # [    0.418201] acpiphp: Slot [12] registered
server # [    0.330044] rcu: Hierarchical SRCU implementation.
client # [    0.419202] acpiphp: Slot [13] registered
server # [    0.330969] rcu:    Max phase no-delay instances is 400.
client # [    0.420201] acpiphp: Slot [14] registered
client # [    0.421200] acpiphp: Slot [15] registered
client # [    0.422203] acpiphp: Slot [16] registered
client # [    0.423207] acpiphp: Slot [17] registered
client # [    0.424209] acpiphp: Slot [18] registered
server # [    0.335927] smp: Bringing up secondary CPUs ...
client # [    0.425212] acpiphp: Slot [19] registered
server # [    0.336936] smp: Brought up 1 node, 1 CPU
client # [    0.426244] acpiphp: Slot [20] registered
server # [    0.337820] smpboot: Total of 1 processors activated (6587.62 BogoMIPS)
client # [    0.427203] acpiphp: Slot [21] registered
client # [    0.428205] acpiphp: Slot [22] registered
client # [    0.429205] acpiphp: Slot [23] registered
server # [    0.339095] Memory: 962108K/1048036K available (16384K kernel code, 2645K rwdata, 12580K rodata, 3408K init, 3360K bss, 78836K reserved, 0K cma-reserved)
server # [    0.340148] devtmpfs: initialized
client # [    0.430210] acpiphp: Slot [24] registered
server # [    0.341048] x86/mm: Memory block size: 128MB
client # [    0.431203] acpiphp: Slot [25] registered
client # [    0.432225] acpiphp: Slot [26] registered
client # [    0.433206] acpiphp: Slot [27] registered
server # [    0.342535] clocksource: jiffies: mask: 0xffffffff max_cycles: 0xffffffff, max_idle_ns: 1911260446275000 ns
client # [    0.434206] acpiphp: Slot [28] registered
server # [    0.343974] futex hash table entries: 256 (order: 2, 16384 bytes, linear)
client # [    0.435205] acpiphp: Slot [29] registered
client # [    0.436207] acpiphp: Slot [30] registered
server # [    0.345101] pinctrl core: initialized pinctrl subsystem
client # [    0.437206] acpiphp: Slot [31] registered
server # [    0.346218] PM: RTC time: 21:14:26, date: 2025-12-02
client # [    0.438197] PCI host bridge to bus 0000:00
server # [    0.347618] NET: Registered PF_NETLINK/PF_ROUTE protocol family
client # [    0.439181] pci_bus 0000:00: root bus resource [io  0x0000-0x0cf7 window]
client # [    0.440168] pci_bus 0000:00: root bus resource [io  0x0d00-0xffff window]
server # [    0.348135] DMA: preallocated 128 KiB GFP_KERNEL pool for atomic allocations
client # [    0.441169] pci_bus 0000:00: root bus resource [mem 0x000a0000-0x000bffff window]
server # [    0.348978] DMA: preallocated 128 KiB GFP_KERNEL|GFP_DMA pool for atomic allocations
client # [    0.442170] pci_bus 0000:00: root bus resource [mem 0x40000000-0xfebfffff window]
server # [    0.349977] DMA: preallocated 128 KiB GFP_KERNEL|GFP_DMA32 pool for atomic allocations
server # [    0.350981] audit: initializing netlink subsys (disabled)
client # [    0.443170] pci_bus 0000:00: root bus resource [mem 0x100000000-0x17fffffff window]
server # [    0.352149] thermal_sys: Registered thermal governor 'bang_bang'
client # [    0.444169] pci_bus 0000:00: root bus resource [bus 00-ff]
server # [    0.352151] thermal_sys: Registered thermal governor 'step_wise'
client # [    0.445451] pci 0000:00:00.0: [8086:1237] type 00 class 0x060000 conventional PCI endpoint
server # [    0.352971] audit: type=2000 audit(1764710066.966:1): state=initialized audit_enabled=0 res=1
server # [    0.354975] thermal_sys: Registered thermal governor 'user_space'
client # [    0.447114] pci 0000:00:01.0: [8086:7000] type 00 class 0x060100 conventional PCI endpoint
server # [    0.355007] cpuidle: using governor menu
client # [    0.449249] pci 0000:00:01.1: [8086:7010] type 00 class 0x010180 conventional PCI endpoint
server # [    0.358371] acpiphp: ACPI Hot Plug PCI Controller Driver version: 0.5
server # [    0.359431] PCI: Using configuration type 1 for base access
server # [    0.359977] PCI: Using configuration type 1 for extended access
server # [    0.361338] kprobes: kprobe jump-optimization is enabled. All kprobes are optimized if possible.
client # [    0.454952] pci 0000:00:01.1: BAR 4 [io  0xc1e0-0xc1ef]
client # [    0.458697] pci 0000:00:01.1: BAR 0 [io  0x01f0-0x01f7]: legacy IDE quirk
client # [    0.459173] pci 0000:00:01.1: BAR 1 [io  0x03f6]: legacy IDE quirk
client # [    0.460171] pci 0000:00:01.1: BAR 2 [io  0x0170-0x0177]: legacy IDE quirk
client # [    0.461170] pci 0000:00:01.1: BAR 3 [io  0x0376]: legacy IDE quirk
client # [    0.462529] pci 0000:00:01.2: [8086:7020] type 00 class 0x0c0300 conventional PCI endpoint
server # [    0.383014] HugeTLB: registered 1.00 GiB page size, pre-allocated 0 pages
client # [    0.466172] pci 0000:00:01.2: BAR 4 [io  0xc100-0xc11f]
server # [    0.383968] HugeTLB: 16380 KiB vmemmap can be freed for a 1.00 GiB page
server # [    0.384978] HugeTLB: registered 2.00 MiB page size, pre-allocated 0 pages
server # [    0.385970] HugeTLB: 28 KiB vmemmap can be freed for a 2.00 MiB page
client # [    0.470252] pci 0000:00:01.3: [8086:7113] type 00 class 0x068000 conventional PCI endpoint
client # [    0.471899] pci 0000:00:01.3: quirk: [io  0x0600-0x063f] claimed by PIIX4 ACPI
client # [    0.473185] pci 0000:00:01.3: quirk: [io  0x0700-0x070f] claimed by PIIX4 SMB
server # [    0.391613] ACPI: Added _OSI(Module Device)
server # [    0.392969] ACPI: Added _OSI(Processor Device)
client # [    0.474567] pci 0000:00:02.0: [1234:1111] type 00 class 0x030000 conventional PCI endpoint
server # [    0.395339] ACPI: Added _OSI(Processor Aggregator Device)
client # [    0.476719] pci 0000:00:02.0: BAR 0 [mem 0xfd000000-0xfdffffff pref]
server # [    0.398491] ACPI: 1 ACPI AML tables successfully acquired and loaded
client # [    0.480173] pci 0000:00:02.0: BAR 2 [mem 0xfebd0000-0xfebd0fff]
server # [    0.400270] ACPI: Interpreter enabled
server # [    0.401002] ACPI: PM: (supports S0 S3 S4 S5)
server # [    0.401975] ACPI: Using IOAPIC for interrupt routing
server # [    0.403044] PCI: Using host bridge windows from ACPI; if necessary, use "pci=nocrs" and report a bug
server # [    0.403978] PCI: Using E820 reservations for host bridge windows
client # [    0.487831] pci 0000:00:02.0: ROM [mem 0xfebc0000-0xfebcffff pref]
client # [    0.488314] pci 0000:00:02.0: Video device with shadowed ROM at [mem 0x000c0000-0x000dffff]
server # [    0.405270] ACPI: Enabled 2 GPEs in block 00 to 0F
client # [    0.490059] pci 0000:00:03.0: [1af4:1000] type 00 class 0x020000 conventional PCI endpoint
server # [    0.413131] ACPI: PCI Root Bridge [PCI0] (domain 0000 [bus 00-ff])
client # [    0.493174] pci 0000:00:03.0: BAR 0 [io  0xc120-0xc13f]
server # [    0.413979] acpi PNP0A03:00: _OSC: OS supports [ExtendedConfig ASPM ClockPM Segments MSI HPX-Type3]
server # [    0.415462] acpiphp: Slot [3] registered
client # [    0.496172] pci 0000:00:03.0: BAR 1 [mem 0xfebd1000-0xfebd1fff]
server # [    0.416026] acpiphp: Slot [4] registered
server # [    0.417028] acpiphp: Slot [5] registered
server # [    0.418033] acpiphp: Slot [6] registered
server # [    0.419016] acpiphp: Slot [7] registered
server # [    0.420019] acpiphp: Slot [8] registered
server # [    0.421025] acpiphp: Slot [9] registered
server # [    0.422072] acpiphp: Slot [10] registered
client # [    0.501950] pci 0000:00:03.0: BAR 4 [mem 0xfe000000-0xfe003fff 64bit pref]
server # [    0.423010] acpiphp: Slot [11] registered
server # [    0.424029] acpiphp: Slot [12] registered
server # [    0.425010] acpiphp: Slot [13] registered
server # [    0.426008] acpiphp: Slot [14] registered
server # [    0.427028] acpiphp: Slot [15] registered
client # [    0.505168] pci 0000:00:03.0: ROM [mem 0xfeb40000-0xfeb7ffff pref]
server # [    0.428029] acpiphp: Slot [16] registered
server # [    0.429006] acpiphp: Slot [17] registered
server # [    0.430004] acpiphp: Slot [18] registered
client # [    0.508063] pci 0000:00:04.0: [1af4:1005] type 00 class 0x00ff00 conventional PCI endpoint
server # [    0.431009] acpiphp: Slot [19] registered
server # [    0.432026] acpiphp: Slot [20] registered
server # [    0.433012] acpiphp: Slot [21] registered
client # [    0.510907] pci 0000:00:04.0: BAR 0 [io  0xc140-0xc15f]
server # [    0.434015] acpiphp: Slot [22] registered
server # [    0.435006] acpiphp: Slot [23] registered
server # [    0.436008] acpiphp: Slot [24] registered
server # [    0.437008] acpiphp: Slot [25] registered
client # [    0.513169] pci 0000:00:04.0: BAR 1 [mem 0xfebd2000-0xfebd2fff]
server # [    0.438011] acpiphp: Slot [26] registered
server # [    0.439013] acpiphp: Slot [27] registered
server # [    0.440026] acpiphp: Slot [28] registered
server # [    0.441010] acpiphp: Slot [29] registered
server # [    0.442014] acpiphp: Slot [30] registered
client # [    0.517169] pci 0000:00:04.0: BAR 4 [mem 0xfe004000-0xfe007fff 64bit pref]
server # [    0.443014] acpiphp: Slot [31] registered
server # [    0.444002] PCI host bridge to bus 0000:00
server # [    0.444992] pci_bus 0000:00: root bus resource [io  0x0000-0x0cf7 window]
server # [    0.445972] pci_bus 0000:00: root bus resource [io  0x0d00-0xffff window]
server # [    0.446969] pci_bus 0000:00: root bus resource [mem 0x000a0000-0x000bffff window]
client # [    0.522162] pci 0000:00:05.0: [1af4:1009] type 00 class 0x000200 conventional PCI endpoint
server # [    0.447969] pci_bus 0000:00: root bus resource [mem 0x40000000-0xfebfffff window]
client # [    0.524170] pci 0000:00:05.0: BAR 0 [io  0xc080-0xc0bf]
server # [    0.448971] pci_bus 0000:00: root bus resource [mem 0x100000000-0x17fffffff window]
server # [    0.449972] pci_bus 0000:00: root bus resource [bus 00-ff]
client # [    0.526168] pci 0000:00:05.0: BAR 1 [mem 0xfebd3000-0xfebd3fff]
server # [    0.451243] pci 0000:00:00.0: [8086:1237] type 00 class 0x060000 conventional PCI endpoint
server # [    0.452681] pci 0000:00:01.0: [8086:7000] type 00 class 0x060100 conventional PCI endpoint
client # [    0.531174] pci 0000:00:05.0: BAR 4 [mem 0xfe008000-0xfe00bfff 64bit pref]
server # [    0.455024] pci 0000:00:01.1: [8086:7010] type 00 class 0x010180 conventional PCI endpoint
server # [    0.460528] pci 0000:00:01.1: BAR 4 [io  0xc1e0-0xc1ef]
client # [    0.535984] pci 0000:00:06.0: [1af4:1009] type 00 class 0x000200 conventional PCI endpoint
server # [    0.463022] pci 0000:00:01.1: BAR 0 [io  0x01f0-0x01f7]: legacy IDE quirk
client # [    0.539175] pci 0000:00:06.0: BAR 0 [io  0xc160-0xc17f]
server # [    0.463969] pci 0000:00:01.1: BAR 1 [io  0x03f6]: legacy IDE quirk
server # [    0.464973] pci 0000:00:01.1: BAR 2 [io  0x0170-0x0177]: legacy IDE quirk
client # [    0.541169] pci 0000:00:06.0: BAR 1 [mem 0xfebd4000-0xfebd4fff]
server # [    0.465970] pci 0000:00:01.1: BAR 3 [io  0x0376]: legacy IDE quirk
server # [    0.467268] pci 0000:00:01.2: [8086:7020] type 00 class 0x0c0300 conventional PCI endpoint
client # [    0.547171] pci 0000:00:06.0: BAR 4 [mem 0xfe00c000-0xfe00ffff 64bit pref]
server # [    0.470974] pci 0000:00:01.2: BAR 4 [io  0xc100-0xc11f]
server # [    0.475233] pci 0000:00:01.3: [8086:7113] type 00 class 0x068000 conventional PCI endpoint
client # [    0.552247] pci 0000:00:07.0: [1af4:1009] type 00 class 0x000200 conventional PCI endpoint
server # [    0.476689] pci 0000:00:01.3: quirk: [io  0x0600-0x063f] claimed by PIIX4 ACPI
client # [    0.555169] pci 0000:00:07.0: BAR 0 [io  0xc180-0xc19f]
server # [    0.477981] pci 0000:00:01.3: quirk: [io  0x0700-0x070f] claimed by PIIX4 SMB
server # [    0.479478] pci 0000:00:02.0: [1234:1111] type 00 class 0x030000 conventional PCI endpoint
client # [    0.557910] pci 0000:00:07.0: BAR 1 [mem 0xfebd5000-0xfebd5fff]
server # [    0.481477] pci 0000:00:02.0: BAR 0 [mem 0xfd000000-0xfdffffff pref]
client # [    0.562720] pci 0000:00:07.0: BAR 4 [mem 0xfe010000-0xfe013fff 64bit pref]
server # [    0.483971] pci 0000:00:02.0: BAR 2 [mem 0xfebd0000-0xfebd0fff]
client # [    0.565944] pci 0000:00:08.0: [1af4:1001] type 00 class 0x010000 conventional PCI endpoint
client # [    0.568168] pci 0000:00:08.0: BAR 0 [io  0xc000-0xc07f]
server # [    0.488977] pci 0000:00:02.0: ROM [mem 0xfebc0000-0xfebcffff pref]
client # [    0.570168] pci 0000:00:08.0: BAR 1 [mem 0xfebd6000-0xfebd6fff]
server # [    0.490073] pci 0000:00:02.0: Video device with shadowed ROM at [mem 0x000c0000-0x000dffff]
server # [    0.491511] pci 0000:00:03.0: [1af4:1000] type 00 class 0x020000 conventional PCI endpoint
server # [    0.492970] pci 0000:00:03.0: BAR 0 [io  0xc120-0xc13f]
client # [    0.574171] pci 0000:00:08.0: BAR 4 [mem 0xfe014000-0xfe017fff 64bit pref]
server # [    0.494972] pci 0000:00:03.0: BAR 1 [mem 0xfebd1000-0xfebd1fff]
client # [    0.579264] pci 0000:00:09.0: [1af4:1000] type 00 class 0x020000 conventional PCI endpoint
server # [    0.499646] pci 0000:00:03.0: BAR 4 [mem 0xfe000000-0xfe003fff 64bit pref]
client # [    0.581169] pci 0000:00:09.0: BAR 0 [io  0xc1a0-0xc1bf]
server # [    0.502969] pci 0000:00:03.0: ROM [mem 0xfeb40000-0xfeb7ffff pref]
client # [    0.583720] pci 0000:00:09.0: BAR 1 [mem 0xfebd7000-0xfebd7fff]
server # [    0.507004] pci 0000:00:04.0: [1af4:1005] type 00 class 0x00ff00 conventional PCI endpoint
client # [    0.587170] pci 0000:00:09.0: BAR 4 [mem 0xfe018000-0xfe01bfff 64bit pref]
server # [    0.508969] pci 0000:00:04.0: BAR 0 [io  0xc140-0xc15f]
server # [    0.510969] pci 0000:00:04.0: BAR 1 [mem 0xfebd2000-0xfebd2fff]
server # [    0.516751] pci 0000:00:04.0: BAR 4 [mem 0xfe004000-0xfe007fff 64bit pref]
client # [    0.589168] pci 0000:00:09.0: ROM [mem 0xfeb80000-0xfebbffff pref]
client # [    0.593102] pci 0000:00:0a.0: [1af4:1052] type 00 class 0x090000 conventional PCI endpoint
server # [    0.520910] pci 0000:00:05.0: [1af4:1009] type 00 class 0x000200 conventional PCI endpoint
server # [    0.522974] pci 0000:00:05.0: BAR 0 [io  0xc080-0xc0bf]
client # [    0.595958] pci 0000:00:0a.0: BAR 1 [mem 0xfebd8000-0xfebd8fff]
server # [    0.524968] pci 0000:00:05.0: BAR 1 [mem 0xfebd3000-0xfebd3fff]
client # [    0.600170] pci 0000:00:0a.0: BAR 4 [mem 0xfe01c000-0xfe01ffff 64bit pref]
client # [    0.603975] pci 0000:00:0b.0: [1af4:1003] type 00 class 0x078000 conventional PCI endpoint
server # [    0.531419] pci 0000:00:05.0: BAR 4 [mem 0xfe008000-0xfe00bfff 64bit pref]
client # [    0.607172] pci 0000:00:0b.0: BAR 0 [io  0xc0c0-0xc0ff]
server # [    0.535945] pci 0000:00:06.0: [1af4:1009] type 00 class 0x000200 conventional PCI endpoint
client # [    0.610168] pci 0000:00:0b.0: BAR 1 [mem 0xfebd9000-0xfebd9fff]
server # [    0.537968] pci 0000:00:06.0: BAR 0 [io  0xc160-0xc17f]
client # [    0.613905] pci 0000:00:0b.0: BAR 4 [mem 0xfe020000-0xfe023fff 64bit pref]
server # [    0.540907] pci 0000:00:06.0: BAR 1 [mem 0xfebd4000-0xfebd4fff]
server # [    0.544969] pci 0000:00:06.0: BAR 4 [mem 0xfe00c000-0xfe00ffff 64bit pref]
client # [    0.619346] pci 0000:00:0c.0: [1af4:1005] type 00 class 0x00ff00 conventional PCI endpoint
client # [    0.621168] pci 0000:00:0c.0: BAR 0 [io  0xc1c0-0xc1df]
client # [    0.623168] pci 0000:00:0c.0: BAR 1 [mem 0xfebda000-0xfebdafff]
server # [    0.550583] pci 0000:00:07.0: [1af4:1009] type 00 class 0x000200 conventional PCI endpoint
server # [    0.552969] pci 0000:00:07.0: BAR 0 [io  0xc180-0xc19f]
client # [    0.627631] pci 0000:00:0c.0: BAR 4 [mem 0xfe024000-0xfe027fff 64bit pref]
server # [    0.554968] pci 0000:00:07.0: BAR 1 [mem 0xfebd5000-0xfebd5fff]
client # [    0.631433] ACPI: PCI: Interrupt link LNKA configured for IRQ 10
server # [    0.558969] pci 0000:00:07.0: BAR 4 [mem 0xfe010000-0xfe013fff 64bit pref]
client # [    0.632342] ACPI: PCI: Interrupt link LNKB configured for IRQ 10
client # [    0.633354] ACPI: PCI: Interrupt link LNKC configured for IRQ 11
client # [    0.634343] ACPI: PCI: Interrupt link LNKD configured for IRQ 11
server # [    0.562902] pci 0000:00:08.0: [1af4:1001] type 00 class 0x010000 conventional PCI endpoint
client # [    0.635261] ACPI: PCI: Interrupt link LNKS configured for IRQ 9
client # [    0.636620] iommu: Default domain type: Translated
server # [    0.564970] pci 0000:00:08.0: BAR 0 [io  0xc000-0xc07f]
client # [    0.637168] iommu: DMA domain TLB invalidation policy: lazy mode
client # [    0.638216] ACPI: bus type USB registered
client # [    0.639204] usbcore: registered new interface driver usbfs
server # [    0.566969] pci 0000:00:08.0: BAR 1 [mem 0xfebd6000-0xfebd6fff]
client # [    0.640191] usbcore: registered new interface driver hub
client # [    0.641224] usbcore: registered new device driver usb
client # [    0.642566] NetLabel: Initializing
client # [    0.643167] NetLabel:  domain hash size = 128
client # [    0.644167] NetLabel:  protocols = UNLABELED CIPSOv4 CALIPSO
client # [    0.645190] NetLabel:  unlabeled traffic allowed by default
server # [    0.572557] pci 0000:00:08.0: BAR 4 [mem 0xfe014000-0xfe017fff 64bit pref]
client # [    0.646173] PCI: Using ACPI for IRQ routing
client # [    0.647731] pci 0000:00:02.0: vgaarb: setting as boot VGA device
client # [    0.648162] pci 0000:00:02.0: vgaarb: bridge control possible
server # [    0.576051] pci 0000:00:09.0: [1af4:1000] type 00 class 0x020000 conventional PCI endpoint
client # [    0.648162] pci 0000:00:02.0: vgaarb: VGA device added: decodes=io+mem,owns=io+mem,locks=none
client # [    0.648175] vgaarb: loaded
client # [    0.649099] hpet0: at MMIO 0xfed00000, IRQs 2, 8, 0
server # [    0.577971] pci 0000:00:09.0: BAR 0 [io  0xc1a0-0xc1bf]
client # [    0.650169] hpet0: 3 comparators, 64-bit 100.000000 MHz counter
server # [    0.579970] pci 0000:00:09.0: BAR 1 [mem 0xfebd7000-0xfebd7fff]
server # [    0.583971] pci 0000:00:09.0: BAR 4 [mem 0xfe018000-0xfe01bfff 64bit pref]
client # [    0.656244] clocksource: Switched to clocksource kvm-clock
client # [    0.659410] VFS: Disk quotas dquot_6.6.0
client # [    0.660747] VFS: Dquot-cache hash table entries: 512 (order 0, 4096 bytes)
client # [    0.662874] pnp: PnP ACPI init
client # [    0.664300] pnp: PnP ACPI: found 6 devices
client # [    0.671405] clocksource: acpi_pm: mask: 0xffffff max_cycles: 0xffffff, max_idle_ns: 2085701024 ns
server # [    0.586970] pci 0000:00:09.0: ROM [mem 0xfeb80000-0xfebbffff pref]
client # [    0.673996] clocksource: Switched to clocksource acpi_pm
client # [    0.675869] NET: Registered PF_INET protocol family
server # [    0.591386] pci 0000:00:0a.0: [1af4:1052] type 00 class 0x090000 conventional PCI endpoint
client # [    0.677460] IP idents hash table entries: 16384 (order: 5, 131072 bytes, linear)
server # [    0.593756] pci 0000:00:0a.0: BAR 1 [mem 0xfebd8000-0xfebd8fff]
server # [    0.596970] pci 0000:00:0a.0: BAR 4 [mem 0xfe01c000-0xfe01ffff 64bit pref]
server # [    0.600693] pci 0000:00:0b.0: [1af4:1003] type 00 class 0x078000 conventional PCI endpoint
client # [    0.691090] tcp_listen_portaddr_hash hash table entries: 512 (order: 1, 8192 bytes, linear)
client # [    0.693384] Table-perturb hash table entries: 65536 (order: 6, 262144 bytes, linear)
server # [    0.603696] pci 0000:00:0b.0: BAR 0 [io  0xc0c0-0xc0ff]
client # [    0.695762] TCP established hash table entries: 8192 (order: 4, 65536 bytes, linear)
server # [    0.605970] pci 0000:00:0b.0: BAR 1 [mem 0xfebd9000-0xfebd9fff]
client # [    0.698141] TCP bind hash table entries: 8192 (order: 6, 262144 bytes, linear)
client # [    0.700516] TCP: Hash tables configured (established 8192 bind 8192)
client # [    0.702614] MPTCP token hash table entries: 1024 (order: 3, 24576 bytes, linear)
client # [    0.704955] UDP hash table entries: 512 (order: 2, 16384 bytes, linear)
client # [    0.707140] UDP-Lite hash table entries: 512 (order: 2, 16384 bytes, linear)
server # [    0.611974] pci 0000:00:0b.0: BAR 4 [mem 0xfe020000-0xfe023fff 64bit pref]
client # [    0.709502] NET: Registered PF_UNIX/PF_LOCAL protocol family
client # [    0.711197] NET: Registered PF_XDP protocol family
client # [    0.712779] pci_bus 0000:00: resource 4 [io  0x0000-0x0cf7 window]
client # [    0.714610] pci_bus 0000:00: resource 5 [io  0x0d00-0xffff window]
client # [    0.716368] pci_bus 0000:00: resource 6 [mem 0x000a0000-0x000bffff window]
server # [    0.617553] pci 0000:00:0c.0: [1af4:1005] type 00 class 0x00ff00 conventional PCI endpoint
server # [    0.620846] pci 0000:00:0c.0: BAR 0 [io  0xc1c0-0xc1df]
client # [    0.718566] pci_bus 0000:00: resource 7 [mem 0x40000000-0xfebfffff window]
server # [    0.622972] pci 0000:00:0c.0: BAR 1 [mem 0xfebda000-0xfebdafff]
client # [    0.720620] pci_bus 0000:00: resource 8 [mem 0x100000000-0x17fffffff window]
client # [    0.722705] pci 0000:00:01.0: PIIX3: Enabling Passive Release
client # [    0.724251] pci 0000:00:00.0: Limiting direct PCI/PCI transfers
client # [    0.727810] ACPI: \_SB_.LNKD: Enabled at IRQ 11
client # [    0.732250] PCI: CLS 0 bytes, default 64
client # [    0.733667] Trying to unpack rootfs image as initramfs...
server # [    0.628979] pci 0000:00:0c.0: BAR 4 [mem 0xfe024000-0xfe027fff 64bit pref]
client # [    0.737515] clocksource: tsc: mask: 0xffffffffffffffff max_cycles: 0x2f7a76a4ebd, max_idle_ns: 440795230158 ns
server # [    0.635108] ACPI: PCI: Interrupt link LNKA configured for IRQ 10
server # [    0.636177] ACPI: PCI: Interrupt link LNKB configured for IRQ 10
server # [    0.637152] ACPI: PCI: Interrupt link LNKC configured for IRQ 11
server # [    0.638195] ACPI: PCI: Interrupt link LNKD configured for IRQ 11
server # [    0.639062] ACPI: PCI: Interrupt link LNKS configured for IRQ 9
server # [    0.640879] iommu: Default domain type: Translated
server # [    0.641968] iommu: DMA domain TLB invalidation policy: lazy mode
server # [    0.643000] ACPI: bus type USB registered
server # [    0.643999] usbcore: registered new interface driver usbfs
server # [    0.644980] usbcore: registered new interface driver hub
server # [    0.645982] usbcore: registered new device driver usb
server # [    0.647390] NetLabel: Initializing
server # [    0.647969] NetLabel:  domain hash size = 128
server # [    0.648968] NetLabel:  protocols = UNLABELED CIPSOv4 CALIPSO
server # [    0.649993] NetLabel:  unlabeled traffic allowed by default
server # [    0.650970] PCI: Using ACPI for IRQ routing
server # [    0.652466] pci 0000:00:02.0: vgaarb: setting as boot VGA device
server # [    0.652962] pci 0000:00:02.0: vgaarb: bridge control possible
server # [    0.652962] pci 0000:00:02.0: vgaarb: VGA device added: decodes=io+mem,owns=io+mem,locks=none
server # [    0.652974] vgaarb: loaded
client # [    0.770728] Initialise system trusted keyrings
server # [    0.653840] hpet0: at MMIO 0xfed00000, IRQs 2, 8, 0
server # [    0.654967] hpet0: 3 comparators, 64-bit 100.000000 MHz counter
client # [    0.774611] workingset: timestamp_bits=40 max_order=18 bucket_order=0
server # [    0.661016] clocksource: Switched to clocksource kvm-clock
server # [    0.663826] VFS: Disk quotas dquot_6.6.0
server # [    0.665026] VFS: Dquot-cache hash table entries: 512 (order 0, 4096 bytes)
server # [    0.666927] pnp: PnP ACPI init
server # [    0.668397] pnp: PnP ACPI: found 6 devices
server # [    0.676275] clocksource: acpi_pm: mask: 0xffffff max_cycles: 0xffffff, max_idle_ns: 2085701024 ns
server # [    0.678535] clocksource: Switched to clocksource acpi_pm
server # [    0.680055] NET: Registered PF_INET protocol family
client # [    0.799402] Key type asymmetric registered
server # [    0.681450] IP idents hash table entries: 16384 (order: 5, 131072 bytes, linear)
client # [    0.802766] Asymmetric key parser 'x509' registered
client # [    0.806398] Block layer SCSI generic (bsg) driver version 0.4 loaded (major 251)
client # [    0.811248] io scheduler mq-deadline registered
client # [    0.812537] io scheduler kyber registered
server # [    0.694417] tcp_listen_portaddr_hash hash table entries: 512 (order: 1, 8192 bytes, linear)
server # [    0.696665] Table-perturb hash table entries: 65536 (order: 6, 262144 bytes, linear)
client # [    0.817084] Serial: 8250/16550 driver, 4 ports, IRQ sharing enabled
server # [    0.698801] TCP established hash table entries: 8192 (order: 4, 65536 bytes, linear)
server # [    0.700807] TCP bind hash table entries: 8192 (order: 6, 262144 bytes, linear)
client # [    0.820684] 00:04: ttyS0 at I/O 0x3f8 (irq = 4, base_baud = 115200) is a 16550A
server # [    0.702718] TCP: Hash tables configured (established 8192 bind 8192)
server # [    0.704478] MPTCP token hash table entries: 1024 (order: 3, 24576 bytes, linear)
server # [    0.706462] UDP hash table entries: 512 (order: 2, 16384 bytes, linear)
server # [    0.708212] UDP-Lite hash table entries: 512 (order: 2, 16384 bytes, linear)
client # [    0.828453] Linux agpgart interface v0.103
server # [    0.710028] NET: Registered PF_UNIX/PF_LOCAL protocol family
server # [    0.711536] NET: Registered PF_XDP protocol family
client # [    0.830674] ACPI: bus type drm_connector registered
server # [    0.712872] pci_bus 0000:00: resource 4 [io  0x0000-0x0cf7 window]
server # [    0.714491] pci_bus 0000:00: resource 5 [io  0x0d00-0xffff window]
client # [    0.834953] usbcore: registered new interface driver usbserial_generic
server # [    0.716162] pci_bus 0000:00: resource 6 [mem 0x000a0000-0x000bffff window]
server # [    0.717916] pci_bus 0000:00: resource 7 [mem 0x40000000-0xfebfffff window]
server # [    0.719681] pci_bus 0000:00: resource 8 [mem 0x100000000-0x17fffffff window]
client # [    0.840441] usbserial: USB Serial support registered for generic
server # [    0.721651] pci 0000:00:01.0: PIIX3: Enabling Passive Release
server # [    0.723251] pci 0000:00:00.0: Limiting direct PCI/PCI transfers
client # [    0.842033] amd_pstate: The CPPC feature is supported but currently disabled by the BIOS.
client # [    0.842033] Please enable it if your BIOS has the CPPC option.
server # [    0.726342] ACPI: \_SB_.LNKD: Enabled at IRQ 11
client # [    0.845528] amd_pstate: the _CPC object is not present in SBIOS or ACPI disabled
server # [    0.729876] PCI: CLS 0 bytes, default 64
server # [    0.731175] Trying to unpack rootfs image as initramfs...
client # [    0.853502] drop_monitor: Initializing network drop monitor service
server # [    0.734923] clocksource: tsc: mask: 0xffffffffffffffff max_cycles: 0x2f7a76a4ebd, max_idle_ns: 440795230158 ns
client # [    0.857738] NET: Registered PF_INET6 protocol family
client # [    0.876160] Freeing initrd memory: 12296K
client # [    0.878082] Segment Routing with IPv6
client # [    0.879226] In-situ OAM (IOAM) with IPv6
client # [    0.880722] IPI shorthand broadcast: enabled
client # [    0.884188] sched_clock: Marking stable (671033939, 212315069)->(1073518740, -190169732)
client # [    0.886713] registered taskstats version 1
server # [    0.768904] Initialise system trusted keyrings
client # [    0.888057] Loading compiled-in X.509 certificates
server # [    0.772962] workingset: timestamp_bits=40 max_order=18 bucket_order=0
client # [    0.894588] Demotion targets for Node 0: null
client # [    0.895911] Key type .fscrypt registered
client # [    0.896995] Key type fscrypt-provisioning registered
client # [    0.898490] PM:   Magic number: 5:583:246
client # [    0.900285] RAS: Correctable Errors collector initialized.
client # [    0.905161] clk: Disabling unused clocks
client # [    0.906240] PM: genpd: Disabling unused power domains
client # [    0.908660] Freeing unused decrypted memory: 2028K
client # [    0.910265] Freeing unused kernel image (initmem) memory: 3408K
client # [    0.911800] Write protecting the kernel read-only data: 30720k
client # [    0.913659] Freeing unused kernel image (rodata/data gap) memory: 1756K
server # [    0.796862] Key type asymmetric registered
server # [    0.800225] Asymmetric key parser 'x509' registered
server # [    0.801598] Block layer SCSI generic (bsg) driver version 0.4 loaded (major 251)
server # [    0.806066] io scheduler mq-deadline registered
server # [    0.807298] io scheduler kyber registered
server # [    0.811983] Serial: 8250/16550 driver, 4 ports, IRQ sharing enabled
server # [    0.816457] 00:04: ttyS0 at I/O 0x3f8 (irq = 4, base_baud = 115200) is a 16550A
server # [    0.824015] Linux agpgart interface v0.103
server # [    0.828050] ACPI: bus type drm_connector registered
server # [    0.832295] usbcore: registered new interface driver usbserial_generic
server # [    0.839001] usbserial: USB Serial support registered for generic
server # [    0.840639] amd_pstate: The CPPC feature is supported but currently disabled by the BIOS.
client # [    0.960436] x86/mm: Checked W+X mappings: passed, no W+X pages found.
server # [    0.840639] Please enable it if your BIOS has the CPPC option.
client # [    0.962071] Run /init as init process
server # [    0.844071] amd_pstate: the _CPC object is not present in SBIOS or ACPI disabled
server # [    0.850874] drop_monitor: Initializing network drop monitor service
server # [    0.854990] NET: Registered PF_INET6 protocol family
server # [    0.870749] Freeing initrd memory: 12300K
server # [    0.872259] Segment Routing with IPv6
server # [    0.873323] In-situ OAM (IOAM) with IPv6
server # [    0.874681] IPI shorthand broadcast: enabled
server # [    0.878158] sched_clock: Marking stable (663027891, 214753375)->(1064332224, -186550958)
server # [    0.881180] registered taskstats version 1
client # [    0.999500] device-mapper: ioctl: 4.48.0-ioctl (2023-03-01) initialised: dm-devel@lists.linux.dev
server # [    0.882661] Loading compiled-in X.509 certificates
server # [    0.889330] Demotion targets for Node 0: null
server # [    0.890790] Key type .fscrypt registered
server # [    0.891895] Key type fscrypt-provisioning registered
server # [    0.893375] PM:   Magic number: 5:583:246
server # [    0.895484] RAS: Correctable Errors collector initialized.
server # [    0.900238] clk: Disabling unused clocks
server # [    0.901508] PM: genpd: Disabling unused power domains
server # [    0.904051] Freeing unused decrypted memory: 2028K
server # [    0.905810] Freeing unused kernel image (initmem) memory: 3408K
server # [    0.907532] Write protecting the kernel read-only data: 30720k
server # [    0.909662] Freeing unused kernel image (rodata/data gap) memory: 1756K
server # [    0.959659] x86/mm: Checked W+X mappings: passed, no W+X pages found.
server # [    0.961486] Run /init as init process
server # [    1.000433] device-mapper: ioctl: 4.48.0-ioctl (2023-03-01) initialised: dm-devel@lists.linux.dev
client # [    1.178110] i8042: PNP: PS/2 Controller [PNP0303:KBD,PNP0f13:MOU] at 0x60,0x64 irq 1,12
client # [    1.182207] uhci_hcd 0000:00:01.2: UHCI Host Controller
client # [    1.186234] ACPI: \_SB_.LNKC: Enabled at IRQ 10
client # [    1.194633] serio: i8042 KBD port at 0x60,0x64 irq 1
client # [    1.197192] uhci_hcd 0000:00:01.2: new USB bus registered, assigned bus number 1
client # [    1.202481] SCSI subsystem initialized
client # [    1.205227] serio: i8042 AUX port at 0x60,0x64 irq 12
client # [    1.208473] uhci_hcd 0000:00:01.2: detected 2 ports
client # [    1.218505] uhci_hcd 0000:00:01.2: irq 11, io port 0x0000c100
client # [    1.225481] usb usb1: New USB device found, idVendor=1d6b, idProduct=0001, bcdDevice= 6.12
client # [    1.227775] usb usb1: New USB device strings: Mfr=3, Product=2, SerialNumber=1
client # [    1.229848] usb usb1: Product: UHCI Host Controller
client # [    1.231209] usb usb1: Manufacturer: Linux 6.12.60 uhci_hcd
client # [    1.232706] usb usb1: SerialNumber: 0000:00:01.2
client # [    1.234463] ACPI: \_SB_.LNKA: Enabled at IRQ 10
client # [    1.244107] ACPI: \_SB_.LNKB: Enabled at IRQ 11
client # [    1.253189] hub 1-0:1.0: USB hub found
client # [    1.257356] hub 1-0:1.0: 2 ports detected
client # [    1.267755] scsi host0: ata_piix
client # [    1.274115] scsi host1: ata_piix
client # [    1.278279] ata1: PATA max MWDMA2 cmd 0x1f0 ctl 0x3f6 bmdma 0xc1e0 irq 14 lpm-pol 0
client # [    1.280501] ata2: PATA max MWDMA2 cmd 0x170 ctl 0x376 bmdma 0xc1e8 irq 15 lpm-pol 0
server # [    1.170113] i8042: PNP: PS/2 Controller [PNP0303:KBD,PNP0f13:MOU] at 0x60,0x64 irq 1,12
server # [    1.186662] serio: i8042 KBD port at 0x60,0x64 irq 1
server # [    1.200820] serio: i8042 AUX port at 0x60,0x64 irq 12
server # [    1.204576] SCSI subsystem initialized
server # [    1.208275] ACPI: \_SB_.LNKC: Enabled at IRQ 10
server # [    1.219784] uhci_hcd 0000:00:01.2: UHCI Host Controller
server # [    1.223785] uhci_hcd 0000:00:01.2: new USB bus registered, assigned bus number 1
server # [    1.229810] uhci_hcd 0000:00:01.2: detected 2 ports
server # [    1.234184] uhci_hcd 0000:00:01.2: irq 11, io port 0x0000c100
server # [    1.237006] ACPI: \_SB_.LNKA: Enabled at IRQ 10
server # [    1.241247] usb usb1: New USB device found, idVendor=1d6b, idProduct=0001, bcdDevice= 6.12
server # [    1.243359] usb usb1: New USB device strings: Mfr=3, Product=2, SerialNumber=1
server # [    1.245302] usb usb1: Product: UHCI Host Controller
server # [    1.246654] usb usb1: Manufacturer: Linux 6.12.60 uhci_hcd
server # [    1.248150] usb usb1: SerialNumber: 0000:00:01.2
server # [    1.253379] ACPI: \_SB_.LNKB: Enabled at IRQ 11
server # [    1.265882] scsi host0: ata_piix
server # [    1.267263] hub 1-0:1.0: USB hub found
server # [    1.271449] hub 1-0:1.0: 2 ports detected
server # [    1.272983] scsi host1: ata_piix
server # [    1.277872] ata1: PATA max MWDMA2 cmd 0x1f0 ctl 0x3f6 bmdma 0xc1e0 irq 14 lpm-pol 0
server # [    1.279846] ata2: PATA max MWDMA2 cmd 0x170 ctl 0x376 bmdma 0xc1e8 irq 15 lpm-pol 0
client # [    1.441874] ata2: found unknown device (class 0)
client # [    1.443898] ata2.00: ATAPI: QEMU DVD-ROM, 2.5+, max UDMA/100
client # [    1.446771] scsi 1:0:0:0: CD-ROM            QEMU     QEMU DVD-ROM     2.5+ PQ: 0 ANSI: 5
client # [    1.481357] usb 1-1: new full-speed USB device number 2 using uhci_hcd
client # [    1.529067] input: AT Translated Set 2 keyboard as /devices/platform/i8042/serio0/input/input0
client # [    1.551977] virtio_blk virtio5: 1/0/0 default/read/poll queues
server # [    1.439412] ata2: found unknown device (class 0)
server # [    1.441452] ata2.00: ATAPI: QEMU DVD-ROM, 2.5+, max UDMA/100
server # [    1.444460] scsi 1:0:0:0: CD-ROM            QEMU     QEMU DVD-ROM     2.5+ PQ: 0 ANSI: 5
client # [    1.570685] virtio_blk virtio5: [vda] 2097152 512-byte logical blocks (1.07 GB/1.00 GiB)
client # [    1.591707] netfs: FS-Cache loaded
client # [    1.595387] sr 1:0:0:0: [sr0] scsi3-mmc drive: 4x/4x cd/rw xa/form2 tray
client # [    1.597124] cdrom: Uniform CD-ROM driver Revision: 3.20
client # [    1.611937] 9pnet: Installing 9P2000 support
server # [    1.494798] usb 1-1: new full-speed USB device number 2 using uhci_hcd
server # [    1.527816] input: AT Translated Set 2 keyboard as /devices/platform/i8042/serio0/input/input0
client # [    1.651238] usb 1-1: New USB device found, idVendor=0627, idProduct=0001, bcdDevice= 0.00
client # [    1.653544] usb 1-1: New USB device strings: Mfr=1, Product=3, SerialNumber=10
client # [    1.655577] usb 1-1: Product: QEMU USB Tablet
client # [    1.656812] usb 1-1: Manufacturer: QEMU
client # [    1.657899] usb 1-1: SerialNumber: 28754-0000:00:01.2-1
server # [    1.555630] virtio_blk virtio5: 1/0/0 default/read/poll queues
client # [    1.677877] hid: raw HID events driver (C) Jiri Kosina
server # [    1.574778] virtio_blk virtio5: [vda] 2097152 512-byte logical blocks (1.07 GB/1.00 GiB)
client # [    1.704879] usbcore: registered new interface driver usbhid
client # [    1.706676] usbhid: USB HID core driver
client # [    1.712147] input: QEMU QEMU USB Tablet as /devices/pci0000:00/0000:00:01.2/usb1/1-1/1-1:1.0/0003:0627:0001.0001/input/input2
server # [    1.598991] netfs: FS-Cache loaded
client # [    1.717419] hid-generic 0003:0627:0001.0001: input,hidraw0: USB HID v0.01 Mouse [QEMU QEMU USB Tablet] on usb-0000:00:01.2-1/input0
server # [    1.606210] sr 1:0:0:0: [sr0] scsi3-mmc drive: 4x/4x cd/rw xa/form2 tray
server # [    1.608097] cdrom: Uniform CD-ROM driver Revision: 3.20
server # [    1.618416] 9pnet: Installing 9P2000 support
server # [    1.664499] usb 1-1: New USB device found, idVendor=0627, idProduct=0001, bcdDevice= 0.00
server # [    1.666796] usb 1-1: New USB device strings: Mfr=1, Product=3, SerialNumber=10
server # [    1.668828] usb 1-1: Product: QEMU USB Tablet
server # [    1.670088] usb 1-1: Manufacturer: QEMU
server # [    1.671222] usb 1-1: SerialNumber: 28754-0000:00:01.2-1
server # [    1.694075] hid: raw HID events driver (C) Jiri Kosina
server # [    1.717344] usbcore: registered new interface driver usbhid
server # [    1.718948] usbhid: USB HID core driver
server # [    1.726924] input: QEMU QEMU USB Tablet as /devices/pci0000:00/0000:00:01.2/usb1/1-1/1-1:1.0/0003:0627:0001.0001/input/input2
server # [    1.730008] hid-generic 0003:0627:0001.0001: input,hidraw0: USB HID v0.01 Mouse [QEMU QEMU USB Tablet] on usb-0000:00:01.2-1/input0
client # [    1.870217] EXT4-fs (vda): mounted filesystem d3d72fd7-2dbf-45e7-a303-358a30b41b7c r/w with ordered data mode. Quota mode: none.
client # [    1.892581] 9p: Installing v9fs 9p2000 file system support
server # [    1.865146] EXT4-fs (vda): mounted filesystem 9c9cba35-7b5e-4704-8a66-6d32dcb54490 r/w with ordered data mode. Quota mode: none.
server # [    1.883785] 9p: Installing v9fs 9p2000 file system support
client # [    2.128371] EXT4-fs (vda): re-mounted d3d72fd7-2dbf-45e7-a303-358a30b41b7c.
client # [    2.131598] booting system configuration /nix/store/58f5fxx7aw07wvxlfgiw6w8s0z7r49qv-nixos-system-client-test
server # [    2.132825] EXT4-fs (vda): re-mounted 9c9cba35-7b5e-4704-8a66-6d32dcb54490.
server # [    2.136291] booting system configuration /nix/store/6axdwq874b9hn8iz6v14hhvk5nx4mq9l-nixos-system-server-test
client # [    3.512692] systemd[1]: Inserted module 'autofs4'
server # [    3.432930] systemd[1]: Inserted module 'autofs4'
client # [    3.553885] systemd[1]: systemd 258.2 running in system mode (+PAM +AUDIT -SELINUX +APPARMOR +IMA +IPE +SMACK +SECCOMP +GCRYPT -GNUTLS +OPENSSL +ACL +BLKID +CURL +ELFUTILS +FIDO2 +IDN2 -IDN -IPTC +KMOD +LIBCRYPTSETUP +LIBCRYPTSETUP_PLUGINS +LIBFDISK +PCRE2 +PWQUALITY +P11KIT +QRENCODE +TPM2 +BZIP2 +LZ4 +XZ +ZLIB +ZSTD +BPF_FRAMEWORK -BTF -XKBCOMMON +UTMP -SYSVINIT +LIBARCHIVE)
client # [    3.562710] systemd[1]: Detected virtualization kvm.
client # [    3.564289] systemd[1]: Detected architecture x86-64.
client # [    3.565874] systemd[1]: Detected first boot.
client # [    3.569805] systemd[1]: Initializing machine ID from random generator.
client # [    3.574307] systemd[1]: Hostname set to <client>.
server # [    3.467745] systemd[1]: systemd 258.2 running in system mode (+PAM +AUDIT -SELINUX +APPARMOR +IMA +IPE +SMACK +SECCOMP +GCRYPT -GNUTLS +OPENSSL +ACL +BLKID +CURL +ELFUTILS +FIDO2 +IDN2 -IDN -IPTC +KMOD +LIBCRYPTSETUP +LIBCRYPTSETUP_PLUGINS +LIBFDISK +PCRE2 +PWQUALITY +P11KIT +QRENCODE +TPM2 +BZIP2 +LZ4 +XZ +ZLIB +ZSTD +BPF_FRAMEWORK -BTF -XKBCOMMON +UTMP -SYSVINIT +LIBARCHIVE)
server # [    3.475897] systemd[1]: Detected virtualization kvm.
server # [    3.477388] systemd[1]: Detected architecture x86-64.
server # [    3.478852] systemd[1]: Detected first boot.
server # [    3.482318] systemd[1]: Initializing machine ID from random generator.
server # [    3.486999] systemd[1]: Hostname set to <server>.
client # [    3.693584] systemd[1]: bpf-restrict-fs: LSM BPF program attached
server # [    3.598873] systemd[1]: bpf-restrict-fs: LSM BPF program attached
client # [    3.826663] systemd[1]: Applying preset policy.
server # [    3.719223] systemd[1]: Applying preset policy.
client # [    4.253823] systemd[1]: Populated /etc with preset unit settings.
server # [    4.191019] systemd[1]: Populated /etc with preset unit settings.
client # [    4.651730] systemd[1]: Queued start job for default target Multi-User System.
client # [    4.677737] systemd[1]: Created slice Slice /system/getty.
client # [    4.679929] systemd[1]: Created slice Slice /system/modprobe.
client # [    4.682496] systemd[1]: Created slice User and Session Slice.
client # [    4.684280] systemd[1]: Started Dispatch Password Requests to Console Directory Watch.
client # [    4.686100] systemd[1]: Started Forward Password Requests to Wall Directory Watch.
client # [    4.688091] systemd[1]: Expecting device /dev/hvc0...
client # [    4.689336] systemd[1]: Expecting device /dev/ttyS0...
client # [    4.690537] systemd[1]: Expecting device /sys/subsystem/net/devices/eth1...
client # [    4.692231] systemd[1]: Reached target Local Encrypted Volumes.
server # [    4.574164] systemd[1]: Queued start job for default target Multi-User System.
client # [    4.693592] systemd[1]: Reached target Virtual Machines and Containers.
client # [    4.695053] systemd[1]: Reached target Path Units.
client # [    4.696264] systemd[1]: Reached target Remote File Systems.
client # [    4.697887] systemd[1]: Reached target Slice Units.
client # [    4.699586] systemd[1]: Reached target Swaps.
client # [    4.704021] systemd[1]: Listening on Process Core Dump Socket.
client # [    4.707443] systemd[1]: Listening on Credential Encryption/Decryption.
client # [    4.709333] systemd[1]: Listening on Journal Audit Socket.
client # [    4.710733] systemd[1]: Listening on Journal Socket (/dev/log).
client # [    4.712299] systemd[1]: Listening on Journal Sockets.
client # [    4.713907] systemd[1]: Listening on Userspace Out-Of-Memory (OOM) Killer Socket.
server # [    4.598086] systemd[1]: Created slice Slice /system/getty.
client # [    4.715711] systemd[1]: Make TPM PCR Policy was skipped because of an unmet condition check (ConditionSecurity=measured-uki).
client # [    4.718398] systemd[1]: Listening on udev Control Socket.
server # [    4.600101] systemd[1]: Created slice Slice /system/modprobe.
client # [    4.719832] systemd[1]: Listening on udev Kernel Socket.
server # [    4.602131] systemd[1]: Created slice User and Session Slice.
server # [    4.603935] systemd[1]: Started Dispatch Password Requests to Console Directory Watch.
server # [    4.605768] systemd[1]: Started Forward Password Requests to Wall Directory Watch.
server # [    4.607728] systemd[1]: Expecting device /dev/hvc0...
client # [    4.726651] systemd[1]: Mounting Huge Pages File System...
server # [    4.608895] systemd[1]: Expecting device /dev/ttyS0...
server # [    4.610068] systemd[1]: Expecting device /sys/subsystem/net/devices/eth1...
server # [    4.611548] systemd[1]: Reached target Local Encrypted Volumes.
client # [    4.730601] systemd[1]: Mounting POSIX Message Queue File System...
server # [    4.612909] systemd[1]: Reached target Virtual Machines and Containers.
server # [    4.614381] systemd[1]: Reached target Path Units.
server # [    4.615511] systemd[1]: Reached target Remote File Systems.
server # [    4.616810] systemd[1]: Reached target Slice Units.
server # [    4.617967] systemd[1]: Reached target Swaps.
client # [    4.736952] systemd[1]: Mounting Kernel Debug File System...
server # [    4.621968] systemd[1]: Listening on Process Core Dump Socket.
client # [    4.742377] systemd[1]: Mounting Kernel Trace File System...
server # [    4.625307] systemd[1]: Listening on Credential Encryption/Decryption.
server # [    4.627332] systemd[1]: Listening on Journal Audit Socket.
server # [    4.628798] systemd[1]: Listening on Journal Socket (/dev/log).
server # [    4.630281] systemd[1]: Listening on Journal Sockets.
server # [    4.631888] systemd[1]: Listening on Userspace Out-Of-Memory (OOM) Killer Socket.
server # [    4.633531] systemd[1]: Make TPM PCR Policy was skipped because of an unmet condition check (ConditionSecurity=measured-uki).
server # [    4.635960] systemd[1]: Listening on udev Control Socket.
server # [    4.637258] systemd[1]: Listening on udev Kernel Socket.
client # [    4.757929] systemd[1]: Starting Create List of Static Device Nodes...
server # [    4.641523] systemd[1]: Mounting Huge Pages File System...
server # [    4.645796] systemd[1]: Mounting POSIX Message Queue File System...
client # [    4.765563] systemd[1]: Load Kernel Module 9pnet_virtio was skipped because of an unmet condition check (ConditionKernelModuleLoaded=!9pnet_virtio).
server # [    4.651508] systemd[1]: Mounting Kernel Debug File System...
client # [    4.778300] systemd[1]: Starting Load Kernel Module configfs...
server # [    4.665932] systemd[1]: Mounting Kernel Trace File System...
client # [    4.784544] systemd[1]: Load Kernel Module drm was skipped because of an unmet condition check (ConditionKernelModuleLoaded=!drm).
server # [    4.682781] systemd[1]: Starting Create List of Static Device Nodes...
client # [    4.801848] systemd[1]: Starting Load Kernel Module efi_pstore...
client # [    4.809473] systemd[1]: Starting Load Kernel Module fuse...
server # [    4.690380] systemd[1]: Load Kernel Module 9pnet_virtio was skipped because of an unmet condition check (ConditionKernelModuleLoaded=!9pnet_virtio).
client # [    4.812315] systemd[1]: File System Check on Root Device was skipped because of an unmet condition check (ConditionPathIsReadWrite=!/).
client # [    4.818250] systemd[1]: Clear Stale Hibernate Storage Info was skipped because of an unmet condition check (ConditionPathExists=/sys/firmware/efi/efivars/HibernateLocation-8cf2644b-4b0b-428f-9387-6d876050dc67).
server # [    4.707806] systemd[1]: Starting Load Kernel Module configfs...
server # [    4.711714] systemd[1]: Load Kernel Module drm was skipped because of an unmet condition check (ConditionKernelModuleLoaded=!drm).
client # [    4.833323] systemd[1]: Starting Journal Service...
server # [    4.720506] systemd[1]: Starting Load Kernel Module efi_pstore...
client # [    4.841461] systemd[1]: Starting Load Kernel Modules...
server # [    4.729343] systemd[1]: Starting Load Kernel Module fuse...
client # [    4.849560] systemd[1]: Starting Userspace Out-Of-Memory (OOM) Killer...
server # [    4.732336] systemd[1]: File System Check on Root Device was skipped because of an unmet condition check (ConditionPathIsReadWrite=!/).
client # [    4.857093] systemd[1]: Starting Remount Root and Kernel File Systems...
server # [    4.737592] systemd[1]: Clear Stale Hibernate Storage Info was skipped because of an unmet condition check (ConditionPathExists=/sys/firmware/efi/efivars/HibernateLocation-8cf2644b-4b0b-428f-9387-6d876050dc67).
client # [    4.860776] systemd[1]: Early TPM SRK Setup was skipped because of an unmet condition check (ConditionSecurity=measured-uki).
server # [    4.751363] systemd[1]: Starting Journal Service...
client # [    4.871142] systemd[1]: Starting Coldplug All udev Devices...
server # [    4.757301] systemd[1]: Starting Load Kernel Modules...
client # [    4.878855] systemd[1]: Mounted Huge Pages File System.
server # [    4.763557] systemd[1]: Starting Userspace Out-Of-Memory (OOM) Killer...
client # [    4.882572] systemd[1]: Mounted POSIX Message Queue File System.
client # [    4.886048] systemd[1]: Mounted Kernel Debug File System.
client # [    4.889557] systemd[1]: Mounted Kernel Trace File System.
server # [    4.771790] systemd[1]: Starting Remount Root and Kernel File Systems...
server # [    4.774735] systemd[1]: Early TPM SRK Setup was skipped because of an unmet condition check (ConditionSecurity=measured-uki).
client # [    4.896406] systemd[1]: Finished Create List of Static Device Nodes.
server # [    4.783163] systemd[1]: Starting Coldplug All udev Devices...
client # [    4.905743] systemd[1]: Starting Create Static Device Nodes in /dev gracefully...
server # [    4.791316] systemd[1]: Mounted Huge Pages File System.
server # [    4.793798] systemd[1]: Mounted POSIX Message Queue File System.
server # [    4.797148] systemd[1]: Mounted Kernel Debug File System.
server # [    4.800974] systemd[1]: Mounted Kernel Trace File System.
server # [    4.806122] systemd[1]: Finished Create List of Static Device Nodes.
server # [    4.816381] systemd[1]: Starting Create Static Device Nodes in /dev gracefully...
client # [    4.953909] systemd[1]: modprobe@configfs.service: Deactivated successfully.
client # [    4.960348] systemd[1]: Finished Load Kernel Module configfs.
client # [    4.963951] systemd[1]: modprobe@efi_pstore.service: Deactivated successfully.
client # [    4.970082] systemd[1]: Finished Load Kernel Module efi_pstore.
client # [    4.977688] systemd[1]: Mounting Kernel Configuration File System...
client # [    5.003489] systemd[1]: Mounted Kernel Configuration File System.
server # [    4.896853] systemd[1]: modprobe@configfs.service: Deactivated successfully.
server # [    4.902244] systemd[1]: Finished Load Kernel Module configfs.
client # [    5.026354] EXT4-fs (vda): re-mounted d3d72fd7-2dbf-45e7-a303-358a30b41b7c.
server # [    4.909671] systemd[1]: Mounting Kernel Configuration File System...
server # [    4.915355] systemd[1]: modprobe@efi_pstore.service: Deactivated successfully.
server # [    4.923369] systemd[1]: Finished Load Kernel Module efi_pstore.
client # [    5.047571] systemd[1]: Finished Remount Root and Kernel File Systems.
client # [    5.049345] loop: module loaded
client # [    5.050583] systemd[1]: Platform Persistent Storage Archival was skipped because of an unmet condition check (ConditionDirectoryNotEmpty=/sys/fs/pstore).
client # [    5.054693] fuse: init (API version 7.41)
client # [    5.061089] systemd[1]: Starting Load/Save OS Random Seed...
server # [    4.943412] systemd[1]: Mounted Kernel Configuration File System.
client # [    5.064278] systemd[1]: TPM SRK Setup was skipped because of an unmet condition check (ConditionSecurity=measured-uki).
client # [    5.068670] systemd-journald[385]: Collecting audit messages is enabled.
server # [    4.953834] EXT4-fs (vda): re-mounted 9c9cba35-7b5e-4704-8a66-6d32dcb54490.
client # [    5.073385] systemd[1]: Finished Load Kernel Modules.
client # [    5.077427] systemd[1]: modprobe@fuse.service: Deactivated successfully.
client # [    5.081928] systemd[1]: Finished Load Kernel Module fuse.
server # [    4.964733] loop: module loaded
client # [    5.091808] systemd[1]: Starting Firewall...
server # [    4.974409] systemd[1]: Finished Remount Root and Kernel File Systems.
client # [    5.098649] systemd[1]: Starting Apply Kernel Variables...
server # [    4.979049] systemd[1]: Platform Persistent Storage Archival was skipped because of an unmet condition check (ConditionDirectoryNotEmpty=/sys/fs/pstore).
server # [    4.982584] systemd-journald[391]: Collecting audit messages is enabled.
server # [    4.990897] systemd[1]: Starting Load/Save OS Random Seed...
server # [    4.993687] systemd[1]: TPM SRK Setup was skipped because of an unmet condition check (ConditionSecurity=measured-uki).
server # [    5.000793] systemd[1]: Finished Load Kernel Modules.
server # [    5.007206] fuse: init (API version 7.41)
server # [    5.011161] systemd[1]: Starting Firewall...
server # [    5.018205] systemd[1]: Starting Apply Kernel Variables...
server # [    5.028864] systemd[1]: modprobe@fuse.service: Deactivated successfully.
server # [    5.034969] systemd[1]: Finished Load Kernel Module fuse.
server # [    5.048513] systemd[1]: Mounting FUSE Control File System...
client # [    5.207959] systemd[1]: Finished Load/Save OS Random Seed.
client # [    5.210065] systemd[1]: Reached target First Boot Complete.
server # [    5.094321] systemd[1]: Mounted FUSE Control File System.
client # [    5.223321] systemd[1]: Finished Create Static Device Nodes in /dev gracefully.
client # [    5.233436] systemd[1]: Starting Create Static Device Nodes in /dev...
server # [    5.147204] systemd[1]: Finished Create Static Device Nodes in /dev gracefully.
server # [    5.159108] systemd[1]: Starting Create Static Device Nodes in /dev...
client # [    5.286383] systemd[1]: Finished Apply Kernel Variables.
server # [    5.172751] systemd[1]: Finished Load/Save OS Random Seed.
client # [    5.292709] systemd[1]: Started Userspace Out-Of-Memory (OOM) Killer.
server # [    5.175992] systemd[1]: Reached target First Boot Complete.
server # [    5.228802] systemd[1]: Started Userspace Out-Of-Memory (OOM) Killer.
server # [    5.238316] systemd[1]: Finished Apply Kernel Variables.
client # [    5.388558] systemd[1]: Finished Create Static Device Nodes in /dev.
client # [    5.392561] systemd[1]: Reached target Preparation for Local File Systems.
client # [    5.399382] systemd[1]: Starting Rule-based Manager for Device Events and Files...
server # [    5.326166] systemd[1]: Finished Create Static Device Nodes in /dev.
server # [    5.330111] systemd[1]: Reached target Preparation for Local File Systems.
server # [    5.337514] systemd[1]: Starting Rule-based Manager for Device Events and Files...
client # [    5.514409] systemd[1]: Started Journal Service.
client # [    5.304609] systemd-modules-load[386]: Inserted module 'loop'
client # [    5.312207] systemd-oomd[387]: No swap; memory pressure usage will be degraded
client # [    5.317718] systemd[1]: Starting Flush Journal to Persistent Storage...
client # [    5.340799] systemd-udevd[409]: Using default interface naming scheme 'v258'.
server # [    5.467447] systemd[1]: Started Journal Service.
server # [    5.254629] systemd-modules-load[392]: Inserted module 'loop'
server # [    5.259684] systemd-oomd[393]: No swap; memory pressure usage will be degraded
server # [    5.267513] systemd-udevd[417]: Using default interface naming scheme 'v258'.
server # [    5.276535] systemd[1]: Starting Flush Journal to Persistent Storage...
client # [    5.613346] systemd-journald[385]: Received client request to flush runtime journal.
server # [    5.570969] systemd-journald[391]: Received client request to flush runtime journal.
client # [    5.562182] systemd[1]: Finished Flush Journal to Persistent Storage.
client # [    5.572113] systemd[1]: Started Rule-based Manager for Device Events and Files.
client # [    5.611842] systemd[1]: Finished Coldplug All udev Devices.
server # [    5.529170] systemd[1]: Started Rule-based Manager for Device Events and Files.
server # [    5.539325] systemd[1]: Finished Flush Journal to Persistent Storage.
client # [    5.672636] systemd[1]: Mounting /run/wrappers...
client # [    5.676180] systemd[1]: Mounting FUSE Control File System...
server # [    5.581119] systemd[1]: Mounting /run/wrappers...
server # [    5.585246] systemd[1]: Finished Coldplug All udev Devices.
client # [    5.709690] systemd[1]: Mounted FUSE Control File System.
client # [    5.732570] systemd[1]: Mounted /run/wrappers.
client # [    5.734386] systemd[1]: Reached target Local File Systems.
client # [    5.739188] systemd[1]: Listening on Boot Entries Service Socket.
client # [    5.746993] systemd[1]: Starting Create SUID/SGID Wrappers...
client # [    5.749358] systemd[1]: Update Boot Loader Random Seed was skipped because no trigger condition checks were met.
server # [    5.633776] systemd[1]: Mounted /run/wrappers.
client # [    5.755283] systemd[1]: Starting Save Transient machine-id to Disk...
server # [    5.637434] systemd[1]: Reached target Local File Systems.
client # [    5.759242] systemd[1]: Starting Create System Files and Directories...
server # [    5.641252] systemd[1]: Listening on Boot Entries Service Socket.
server # [    5.644499] systemd[1]: Starting Create SUID/SGID Wrappers...
server # [    5.648327] systemd[1]: Update Boot Loader Random Seed was skipped because no trigger condition checks were met.
server # [    5.656246] systemd[1]: Starting Save Transient machine-id to Disk...
server # [    5.661388] systemd[1]: Starting Create System Files and Directories...
client # [    5.846329] systemd[1]: etc-machine\x2did.mount: Deactivated successfully.
client # [    5.857500] systemd[1]: Finished Save Transient machine-id to Disk.
server # [    5.747918] systemd[1]: etc-machine\x2did.mount: Deactivated successfully.
server # [    5.758220] systemd[1]: Finished Save Transient machine-id to Disk.
client # [    5.935437] systemd[1]: Finished Create System Files and Directories.
client # [    5.947638] systemd[1]: Starting Rebuild Journal Catalog...
client # [    5.953466] systemd[1]: Starting Record System Boot/Shutdown in UTMP...
server # [    5.835452] systemd[1]: Finished Create System Files and Directories.
server # [    5.860517] systemd[1]: Starting Rebuild Journal Catalog...
server # [    5.863835] systemd[1]: Starting Record System Boot/Shutdown in UTMP...
client # [    6.050365] systemd[1]: Finished Record System Boot/Shutdown in UTMP.
server # [    5.965207] systemd[1]: Finished Record System Boot/Shutdown in UTMP.
client # [    6.128483] systemd[1]: Finished Rebuild Journal Catalog.
client # [    6.135599] systemd[1]: Starting Update is Completed...
server # [    6.025140] systemd[1]: Finished Rebuild Journal Catalog.
server # [    6.035409] systemd[1]: Starting Update is Completed...
client # [    6.219577] systemd[1]: Finished Update is Completed.
server # [    6.114132] systemd[1]: Finished Update is Completed.
client # [    6.343788] systemd[1]: Found device /dev/hvc0.
client # [    6.432344] systemd[1]: Found device /dev/ttyS0.
server # [    6.323288] systemd[1]: Found device /dev/hvc0.
client # [    6.475420] (udev-worker)[480]: eth1: Config file /etc/systemd/network/40-eth1.link is applied to device based on potentially unpredictable interface name.
client # [    6.481428] (udev-worker)[480]: Network interface NamePolicy= disabled on kernel command line.
client # [    6.486490] (udev-worker)[479]: Network interface NamePolicy= disabled on kernel command line.
server # [    6.433727] systemd[1]: Found device /dev/ttyS0.
server # [    6.444830] (udev-worker)[510]: Network interface NamePolicy= disabled on kernel command line.
client # [    6.569134] systemd[1]: suid-sgid-wrappers.service: Deactivated successfully.
client # [    6.573119] systemd[1]: Finished Create SUID/SGID Wrappers.
client # [    6.577677] systemd[1]: Reached target System Initialization.
client # [    6.582458] systemd[1]: Started Discard unused filesystem blocks once a week.
client # [    6.585800] systemd[1]: Started Daily Cleanup of Temporary Directories.
client # [    6.589376] systemd[1]: Reached target Timer Units.
server # [    6.469306] (udev-worker)[517]: eth1: Config file /etc/systemd/network/40-eth1.link is applied to device based on potentially unpredictable interface name.
client # [    6.594533] systemd[1]: Listening on D-Bus System Message Bus Socket.
client # [    6.597585] systemd[1]: Listening on Nix Daemon Socket.
server # [    6.476437] (udev-worker)[517]: Network interface NamePolicy= disabled on kernel command line.
client # [    6.602986] systemd[1]: Listening on Hostname Service Socket.
client # [    6.605874] systemd[1]: Reached target Socket Units.
client # [    6.610363] systemd[1]: Reached target Basic System.
client # [    6.616369] systemd[1]: Started backdoor.service.
client # [    6.624539] systemd[1]: Starting Import lastlog data into lastlog2 database...
client # [    6.632930] systemd[1]: Starting Name Service Cache Daemon (nsncd)...
client # [    6.638862] systemd[1]: Started Reset console on configuration changes.
client # [    6.645250] systemd[1]: Starting resolvconf update...
client # [    6.651903] systemd[1]: Starting D-Bus System Message Bus...
server # [    6.556938] systemd[1]: suid-sgid-wrappers.service: Deactivated successfully.
server # [    6.561365] systemd[1]: Finished Create SUID/SGID Wrappers.
client # [    6.687727] systemd[1]: Finished Firewall.
server # [    6.566461] systemd[1]: Reached target System Initialization.
server # [    6.567943] systemd[1]: Started Discard unused filesystem blocks once a week.
server # [    6.570364] systemd[1]: Started Daily Cleanup of Temporary Directories.
server # [    6.572610] systemd[1]: Reached target Timer Units.
server # [    6.577139] systemd[1]: Starting Cockpit Web Service Socket...
server # [    6.580592] systemd[1]: Listening on D-Bus System Message Bus Socket.
server # [    6.584358] systemd[1]: Listening on Nix Daemon Socket.
server # [    6.590339] systemd[1]: Listening on Hostname Service Socket.
server # [    6.592462] systemd[1]: Finished Firewall.
client # connecting to host...
client # [    6.786319] systemd[1]: Finished Import lastlog data into lastlog2 database.
client # [    6.815180] systemd[1]: Started Name Service Cache Daemon (nsncd).
client # [    6.817423] systemd[1]: Reached target Host and Network Name Lookups.
client # [    6.823750] systemd[1]: Reached target User and Group Name Lookups.
client # [    6.827779] nsncd[618]: Dec 02 21:14:33.518 INFO started, config: Config { ignored_request_types: {}, worker_count: 8, handoff_timeout: 10s }, path: "/var/run/nscd/socket"
client # [    6.832874] systemd[1]: Starting User Login Management...
server # [    6.745145] systemd[1]: Found device Virtio network device.
client # [    6.875474] dbus-daemon[622]: dbus[622]: Unknown username "systemd-timesync" in message bus configuration file
client # [    6.921858] systemd[1]: Started D-Bus System Message Bus.
server # [    6.811847] systemd[1]: Listening on Cockpit Web Service Socket.
server # [    6.814907] systemd[1]: Reached target Socket Units.
server # [    6.818493] systemd[1]: Reached target Basic System.
server # [    6.824123] systemd[1]: Started backdoor.service.
server # [    6.830154] systemd[1]: Starting D-Bus System Message Bus...
server # [    6.834254] systemd[1]: Starting Import lastlog data into lastlog2 database...
server # [    6.840538] systemd[1]: Starting Name Service Cache Daemon (nsncd)...
server # [    6.847451] systemd[1]: Started Reset console on configuration changes.
server # [    6.852188] systemd[1]: Starting resolvconf update...
client # [    6.978622] systemd[1]: Stopped target Host and Network Name Lookups.
client # [    6.984240] systemd[1]: Stopping Host and Network Name Lookups...
client # [    6.988555] systemd[1]: Stopped target User and Group Name Lookups.
client # [    6.996388] systemd[1]: Stopping User and Group Name Lookups...
client # [    7.000502] systemd[1]: Stopping Name Service Cache Daemon (nsncd)...
client # [    7.004471] systemd[1]: nscd.service: Deactivated successfully.
client # [    7.009338] systemd[1]: Stopped Name Service Cache Daemon (nsncd).
client # [    7.015828] systemd[1]: Starting Name Service Cache Daemon (nsncd)...
client # [    7.054660] systemd-logind[644]: New seat seat0.
client # [    7.061610] systemd[1]: Started User Login Management.
client # [    7.066576] systemd[1]: Starting linger-users.service...
client # [    7.071472] systemd[1]: Found device Virtio network device.
server # connecting to host...
client # [    7.135507] systemd[1]: Started Name Service Cache Daemon (nsncd).
server # [    7.017721] systemd[1]: Finished Import lastlog data into lastlog2 database.
client # [    7.137993] systemd[1]: Reached target Host and Network Name Lookups.
server # [    7.022451] systemd[1]: Started Name Service Cache Daemon (nsncd).
client # [    7.142591] nsncd[685]: Dec 02 21:14:33.843 INFO started, config: Config { ignored_request_types: {}, worker_count: 8, handoff_timeout: 10s }, path: "/var/run/nscd/socket"
client # [    7.149566] systemd[1]: Reached target User and Group Name Lookups.
server # [    7.026588] systemd[1]: Reached target Host and Network Name Lookups.
server # [    7.033299] systemd[1]: Reached target User and Group Name Lookups.
client # [    7.161179] systemd[1]: linger-users.service: Deactivated successfully.
server: Guest shell says: b'Spawning backdoor root shell...\n'
server: connected to guest root shell
server: (connecting took 7.79 seconds)
server: (finished: waiting for the VM to finish booting, in 7.79 seconds)
server # [    7.038587] nsncd[651]: Dec 02 21:14:33.846 INFO started, config: Config { ignored_request_types: {}, worker_count: 8, handoff_timeout: 10s }, path: "/var/run/nscd/socket"
client # [    7.164914] systemd[1]: Finished linger-users.service.
server # [    7.046126] systemd[1]: Starting User Login Management...
client # [    7.196136] systemd[1]: Finished resolvconf update.
client # [    7.198464] systemd[1]: Reached target Preparation for Network.
client # [    7.208145] systemd[1]: Starting DHCP Client...
client # [    7.212593] systemd[1]: Starting Address configuration of eth1...
server # [    7.091862] dbus-daemon[649]: dbus[649]: Unknown username "systemd-timesync" in message bus configuration file
server # [    7.151480] systemd[1]: Started D-Bus System Message Bus.
client # [    7.333677] network-addresses-eth1-start[715]: adding address 192.168.1.1/24... done
client # [    7.356463] network-addresses-eth1-start[715]: adding address 2001:db8:1::1/64... done
server: (finished: waiting for unit sockets.target, in 8.00 seconds)
server: waiting for TCP port 7890 on localhost
server # [    7.247333] systemd[1]: Stopped target Host and Network Name Lookups.
server # [    7.251617] systemd[1]: Stopping Host and Network Name Lookups...
server # [    7.255420] systemd[1]: Stopped target User and Group Name Lookups.
server # [    7.260728] systemd[1]: Stopping User and Group Name Lookups...
client # [    7.381611] systemd[1]: Finished Address configuration of eth1.
server # [    7.268893] systemd[1]: Stopping Name Service Cache Daemon (nsncd)...
client # [    7.394540] systemd[1]: Starting Networking Setup...
server # [    7.275422] systemd[1]: nscd.service: Deactivated successfully.
server # [    7.284769] systemd[1]: Stopped Name Service Cache Daemon (nsncd).
server # [    7.291497] systemd[1]: Starting Name Service Cache Daemon (nsncd)...
server # [    7.332238] systemd-logind[668]: New seat seat0.
server # [    7.341265] systemd[1]: Started User Login Management.
client # [    7.679187] mousedev: PS/2 mouse device common for all mice
server # [    7.348735] systemd[1]: Starting linger-users.service...
server # [    7.576358] input: Power Button as /devices/LNXSYSTM:00/LNXPWRBN:00/input/input3
client # [    7.696001] input: Power Button as /devices/LNXSYSTM:00/LNXPWRBN:00/input/input3
client # [    7.489491] dhcpcd[722]: dhcpcd-10.2.4 starting
server # [    7.585307] mousedev: PS/2 mouse device common for all mice
client # [    7.501263] dhcpcd[737]: dev: loaded udev
client # [    7.734258] 8021q: 802.1Q VLAN Support v1.8
server # [    7.616627] ACPI: button: Power Button [PWRF]
client # [    7.737120] 8021q: adding VLAN 0 to HW filter on device eth1
server # [    7.407331] systemd[1]: Started Name Service Cache Daemon (nsncd).
client # [    7.742444] ACPI: button: Power Button [PWRF]
server # [    7.411785] systemd[1]: Reached target Host and Network Name Lookups.
server # [    7.416501] nsncd[720]: Dec 02 21:14:34.238 INFO started, config: Config { ignored_request_types: {}, worker_count: 8, handoff_timeout: 10s }, path: "/var/run/nscd/socket"
server # [    7.422703] systemd[1]: Reached target User and Group Name Lookups.
server # [    7.434287] systemd[1]: linger-users.service: Deactivated successfully.
server # [    7.437413] systemd[1]: Finished linger-users.service.
server # [    7.460580] systemd[1]: Finished resolvconf update.
client # [    7.797904] rtc_cmos 00:05: RTC can wake from S4
server # [    7.464399] systemd[1]: Reached target Preparation for Network.
server # [    7.472111] systemd[1]: Starting DHCP Client...
server # [    7.477420] systemd[1]: Starting Address configuration of eth1...
server # [    7.486864] systemd[1]: Starting Dynamic user for /run/cockpit/wsinstance/ sockets...
server # Connection to localhost (::1) 7890 port [tcp/*] succeeded!
server: (finished: waiting for TCP port 7890 on localhost, in 0.27 seconds)
client: must succeed: curl -k https://server:7890 -o /dev/stderr
client: waiting for the VM to finish booting
client: Guest shell says: b'Spawning backdoor root shell...\n'
client: connected to guest root shell
client: (connecting took 0.00 seconds)
client: (finished: waiting for the VM to finish booting, in 0.00 seconds)
client # [    7.861612] rtc_cmos 00:05: registered as rtc0
client # [    7.865816] cfg80211: Loading compiled-in X.509 certificates for regulatory database
client # [    7.894675] Loaded X.509 cert 'sforshee: 00b28ddf47aef9cea7'
client # [    7.686144] systemd[1]: Finished Networking Setup.
client # [    7.899362] Loaded X.509 cert 'wens: 61c038651aabdcf94bd0ac7ff06c7248db18c600'
client # [    7.691237] systemd[1]: Reached target Network.
client # [    7.907534] platform regulatory.0: Direct firmware load for regulatory.db failed with error -2
client # [    7.911339] cfg80211: failed to load regulatory.db
client # [    7.912835] Floppy drive(s): fd0 is 2.88M AMI BIOS
client # [    7.705615] systemd[1]: Starting Permit User Sessions...
client # [    7.921328] rtc_cmos 00:05: setting system clock to 2025-12-02T21:14:34 UTC (1764710074)
client # [    7.930191] parport_pc 00:03: reported by Plug and Play ACPI
server # [    7.608756] systemd[1]: Finished Dynamic user for /run/cockpit/wsinstance/ sockets.
client # [    7.949131] FDC 0 is a S82078B
server # [    7.615206] systemd[1]: Starting Socket for Cockpit Web Service http instance...
server # [    7.626216] systemd[1]: Starting Socket for Cockpit Web Service https instance factory...
client # [    7.961715] rtc_cmos 00:05: alarms up to one day, y3k, 242 bytes nvram, hpet irqs
server # [    7.848451] rtc_cmos 00:05: RTC can wake from S4
server # [    7.640394] systemd[1]: Listening on Socket for Cockpit Web Service http instance.
client # [    7.976915] parport0: PC-style at 0x378, irq 7 [PCSPP(,...)]
server # [    7.647130] systemd[1]: Listening on Socket for Cockpit Web Service https instance factory.
server # [    7.660589] systemd[1]: Starting Cockpit Web Service...
client # [    7.785341] systemd[1]: Finished Permit User Sessions.
client # [    7.791657] systemd[1]: Started Getty on tty1.
server # [    7.670841] network-addresses-eth1-start[750]: adding address 192.168.1.2/24... done
client # [    7.793427] systemd[1]: Reached target Login Prompts.
server # [    7.696732] network-addresses-eth1-start[750]: adding address 2001:db8:1::2/64... done
client #   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
server # [    7.932839] parport_pc 00:03: reported by Plug and Play ACPI
server # [    7.942146] Floppy drive(s): fd0 is 2.88M AMI BIOS
client #                                  Dload  Upload   Total   Spent    Left  Speed
client #   0     0   0     0  [    8.071022] 8021q: adding VLAN 0 to HW filter on device eth0
server # [    7.957123] rtc_cmos 00:05: registered as rtc0
client #  0     0     0     0  --:--:-- --:-[    7.866650] dhcpcd[737]: eth0: waiting for carrier
server # [    7.761460] systemd[1]: Finished Address configuration of eth1.
server # [    7.979883] rtc_cmos 00:05: setting system clock to 2025-12-02T21:14:34 UTC (1764710074)
server # [    7.984620] systemd-journald[391]: Time jumped backwards, rotating.
server # [    8.007707] parport0: PC-style at 0x378, irq 7 [PCSPP(,...)]
server # [    8.016048] FDC 0 is a S82078B
server # [    7.809152] systemd[1]: Starting Networking Setup...
client # -:-- --:--:--     0[    8.162324] piix4_smbus 0000:00:01.3: SMBus Host Controller at 0x700, revision 0
client # [    8.182397] i2c i2c-0: Memory type 0x07 not supported yet, not instantiating SPD
server # [    8.068383] rtc_cmos 00:05: alarms up to one day, y3k, 242 bytes nvram, hpet irqs
client # [    8.198365] input: QEMU Virtio Keyboard as /devices/pci0000:00/0000:00:0a.0/virtio7/input/input4
client # [    8.228569] bochs-drm 0000:00:02.0: vgaarb: deactivate vga console
client # [    8.238879] cryptd: max_cpu_qlen set to 1000
server # [    7.954636] dhcpcd[759]: dhcpcd-10.2.4 starting
server # [    7.978554] dhcpcd[783]: dev: loaded udev
server # [    8.219704] 8021q: 802.1Q VLAN Support v1.8
server # [    8.221395] 8021q: adding VLAN 0 to HW filter on device eth1
client #   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0[    8.261524] input: VirtualPS/2 VMware VMMouse as /devices/platform/i8042/serio1/input/input6
client # [    8.261934] input: VirtualPS/2 VMware VMMouse as /devices/platform/i8042/serio1/input/input5
client # [    8.315791] AES CTR mode by8 optimization enabled
client # [    8.345513] Console: switching to colour dummy device 80x25
client # [    8.399341] [drm] Found bochs VGA, ID 0xb0c5.
client # [    8.400017] [drm] Framebuffer size 16384 kB @ 0xfd000000, mmio @ 0xfebd0000.
client # [    8.441603] [drm] Found EDID data blob.
client # [    8.236957] systemd[1]: Starting Virtual Console Setup...
client # [    8.461717] [drm] Initialized bochs-drm 1.0.0 for 0000:00:02.0 on minor 0
client # [    8.284301] systemd-logind[644]: Watching system buttons on /dev/input/event0 (AT Translated Set 2 keyboard)
server # [    8.379000] cfg80211: Loading compiled-in X.509 certificates for regulatory database
client # [    8.313386] dhcpcd[737]: eth0: carrier acquired
client # [    8.318690] systemd[1]: Listening on Load/Save RF Kill Switch Status /dev/rfkill Watch.
server # [    8.412925] Loaded X.509 cert 'sforshee: 00b28ddf47aef9cea7'
server # [    8.415755] Loaded X.509 cert 'wens: 61c038651aabdcf94bd0ac7ff06c7248db18c600'
server # [    8.417790] piix4_smbus 0000:00:01.3: SMBus Host Controller at 0x700, revision 0
server # [    8.421794] platform regulatory.0: Direct firmware load for regulatory.db failed with error -2
server # [    8.425260] cfg80211: failed to load regulatory.db
server # [    8.272390] systemd[1]: Finished Networking Setup.
server # [    8.491920] i2c i2c-0: Memory type 0x07 not supported yet, not instantiating SPD
server # [    8.280549] systemd[1]: Reached target Network.
server # [    8.287113] systemd[1]: Starting Permit User Sessions...
server # [    8.563344] input: QEMU Virtio Keyboard as /devices/pci0000:00/0000:00:0a.0/virtio7/input/input4
server # [    8.603198] bochs-drm 0000:00:02.0: vgaarb: deactivate vga console
server # [    8.391441] systemd[1]: Finished Permit User Sessions.
server # [    8.398759] systemd[1]: Started Getty on tty1.
server # [    8.400643] systemd[1]: Reached target Login Prompts.
server # [    8.639938] 8021q: adding VLAN 0 to HW filter on device eth0
server # [    8.678126] input: VirtualPS/2 VMware VMMouse as /devices/platform/i8042/serio1/input/input6
server # [    8.679319] input: VirtualPS/2 VMware VMMouse as /devices/platform/i8042/serio1/input/input5
server # [    8.714573] Console: switching to colour dummy device 80x25
server # [    8.461170] dhcpcd[783]: eth0: waiting for carrier
server # [    8.514188] dhcpcd[783]: libudev: received NULL device
server # [    8.516852] dhcpcd[783]: libudev: received NULL device
server # [    8.733550] [drm] Found bochs VGA, ID 0xb0c5.
server # [    8.734502] [drm] Framebuffer size 16384 kB @ 0xfd000000, mmio @ 0xfebd0000.
server # [    8.742507] [drm] Found EDID data blob.
server # [    8.745700] [drm] Initialized bochs-drm 1.0.0 for 0000:00:02.0 on minor 0
client # [    8.747673] dhcpcd[737]: DUID 00:01:00:01:30:c2:13:3b:52:54:00:12:34:56
client # [    8.749762] dhcpcd[737]: eth0: IAID 00:12:34:56
client # [    8.751951] dhcpcd[737]: eth0: adding address fe80::5054:ff:fe12:3456
client # [    8.763199] systemd-logind[644]: Watching system buttons on /dev/input/event2 (Power Button)
client # [    8.545748] fbcon: bochs-drmdrmfb (fb0) is primary device
client # [    8.989231] Console: switching to colour frame buffer device 160x50
client # [    9.098400] bochs-drm 0000:00:02.0: [drm] fb0: bochs-drmdrmfb frame buffer device
server # [    8.936984] dhcpcd[783]: eth0: carrier acquired
server # [    8.954624] dhcpcd[783]: DUID 00:01:00:01:30:c2:13:3b:52:54:00:12:34:56
server # [    8.957150] dhcpcd[783]: eth0: IAID 00:12:34:56
server # [    8.958563] dhcpcd[783]: eth0: adding address fe80::5054:ff:fe12:3456
client #   0     0   0     0   0     0     0     0  --:--:--  0:00:01 --:--:--     0[    9.326962] ppdev: user-space parallel port driver
client # [    9.384228] kvm_amd: TSC scaling supported
client # [    9.384877] kvm_amd: Nested Virtualization enabled
client # [    9.385672] kvm_amd: Nested Paging enabled
client # [    9.386348] kvm_amd: LBR virtualization supported
server # [    8.756852] fbcon: bochs-drmdrmfb (fb0) is primary device
server # [    9.179817] Console: switching to colour frame buffer device 160x50
server # [    9.069156] dhcpcd[783]: eth0: soliciting a DHCP lease
server # [    9.285216] bochs-drm 0000:00:02.0: [drm] fb0: bochs-drmdrmfb frame buffer device
client # [    9.418655] kvm_amd: Virtual VMLOAD VMSAVE supported
client # [    9.419554] kvm_amd: Virtual GIF supported
client # [    9.216188] systemd-logind[644]: Watching system buttons on /dev/input/event3 (QEMU Virtio Keyboard)
server # [    9.328203] NET: Registered PF_PACKET protocol family
server # [    9.122876] dhcpcd[783]: eth0: offered 10.0.2.15 from 10.0.2.2
server # [    9.127611] dhcpcd[783]: eth0: probing address 10.0.2.15/24
server # [    9.160412] systemd[1]: Started Cockpit Web Service.
client # [    9.286483] systemd[1]: systemd-vconsole-setup.service: Deactivated successfully.
client # [    9.292125] systemd[1]: Stopped Virtual Console Setup.
client # [    9.302154] systemd[1]: Starting Virtual Console Setup...
client # [    9.341596] systemd[1]: systemd-vconsole-setup.service: Deactivated successfully.
client # [    9.345470] systemd[1]: Stopped Virtual Console Setup.
client # [    9.351957] systemd[1]: Starting Virtual Console Setup...
client # [    9.581439] EDAC MC: Ver: 3.0.0
server # [    9.468863] cryptd: max_cpu_qlen set to 1000
server # [    9.302347] systemd[1]: Created slice Slice /system/cockpit-wsinstance-https-factory.
server # [    9.307976] systemd[1]: Started Cockpit Web Service https instance factory (PID 854/UID 61789).
server # [    9.530897] AES CTR mode by8 optimization enabled
server # [    9.389124] systemd[1]: Created slice Slice /system/cockpit-wsinstance-https.
server # [    9.394908] systemd[1]: Created slice Resource limits for all cockpit-ws-https@.service instances.
server # [    9.399373] systemd[1]: Starting Socket for Cockpit Web Service https instance e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855...
server # [    9.408963] systemd[1]: Starting Dynamic user for /run/cockpit/session socket...
server # [    9.416408] systemd[1]: Listening on Socket for Cockpit Web Service https instance e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855.
server # [    9.429174] systemd[1]: cockpit-wsinstance-https-factory@0-1-854_1154-61789.service: Deactivated successfully.
server # [    9.496433] systemd[1]: Finished Dynamic user for /run/cockpit/session socket.
server # [    9.507551] systemd[1]: Starting Initiator socket for Cockpit sessions...
server # [    9.517425] systemd[1]: Listening on Initiator socket for Cockpit sessions.
server # [    9.528181] systemd[1]: Started Cockpit Web Service https instance e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855.
server # [    9.543282] systemd-logind[668]: Watching system buttons on /dev/input/event0 (AT Translated Set 2 keyboard)
server # [    9.555851] systemd[1]: Starting Virtual Console Setup...
client # [    9.688381] systemd[1]: Finished Virtual Console Setup.
server # [    9.679155] systemd-logind[668]: Watching system buttons on /dev/input/event2 (Power Button)
server # [    9.947579] ppdev: user-space parallel port driver
server # [    9.753458] systemd[1]: Listening on Load/Save RF Kill Switch Status /dev/rfkill Watch.
client # <!DOCTYPE html>
client # <html>
client # 
client # <head>
client #   <title>Loading...</title>
client #   <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
client #   <meta name="viewport" content="width=device-width, initial-scale=1.0" />
client #   <meta name="robots" content="noindex" />
client #   <meta insert="dynamic_content_here" /><base href="/">
client #     <script>
client # var environment = {"is_cockpit_client":false,"page":{"connect":true,"require_host":false,"allow_multihost":false},"logged_into":[],"hostname":"server"};
client #     </script>
client #   <script type="text/javascript">/*insert_translations_here*/</script>
client #   <script type="text/javascript" src="cockpit/static/login.js"></script>
client #   <link href="cockpit/static/login.css" type="text/css" rel="stylesheet" />
client #   <link href="cockpit/static/branding.css" type="text/css" rel="stylesheet" />
client # </head>
client # 
client # <body class="login-pf">
client #   <div id="banner" class="pf-v6-c-alert pf-m-info pf-m-inline dialog-error" aria-label="inline info alert" hidden="true">
client #     <div class="pf-v6-c-alert__icon">
client #       <svg fill="currentColor" viewBox="0 0 448 512" aria-hidden="true">
client #         <path d="M224 512c35.32 0 63.97-28.65 63.97-64H160.03c0 35.35 28.65 64 63.97 64zm215.39-149.71c-19.32-20.76-55.47-51.99-55.47-154.29 0-77.7-54.48-139.9-127.94-155.16V32c0-17.67-14.32-32-31.98-32s-31.98 14.33-31.98 32v20.84C118.56 68.1 64.08 130.3 64.08 208c0 102.3-36.15 133.53-55.47 154.29-6 6.45-8.66 14.16-8.61 21.71.11 16.4 12.98 32 32.1 32h383.8c19.12 0 32-15.6 32.1-32 .05-7.55-2.61-15.27-8.61-21.71z" />
client #       </svg>
client #     </div>
client #     <span id="banner-message" class="pf-v6-c-alert__description"></span>
client #   </div>
client # 
client #   <span id="badge"></span>
client # 
client #   <div class="container" id="main">
client #     <div class="container-body">
client #       <h1 id="brand" class="hide-before"></h1>
client # 
client #       <div id="error-group" class="pf-v6-c-alert pf-m-danger pf-m-plain pf-m-inline dialog-error noscript" aria-label="inline danger alert">
client #         <div class="pf-v6-c-alert__icon">
client #           <svg fill="currentColor" viewBox="0 0 512 512" aria-hidden="true">
client #             <path d="M504 256c0 136.997-111.043 248-248 248S8 392.997 8 256C8 119.083 119.043 8 256 8s248 111.083 248 248zm-248 50c-25.405 0-46 20.595-46 46s20.595 46 46 46 46-20.595 46-46-20.595-46-46-46zm-43.673-165.346l7.418 136c.347 6.364 5.609 11.346 11.982 11.346h28.546c6.373 0 11.635-4.982 11.982-11.346l7.418-136c.375-6.874-5.098-12.654-11.982-12.654h-63.383c-6.884 0-12.356 5.78-11.981 12.654z" />
client #           </svg>
client #         </div>
client #         <p class="pf-v6-c-alert__title">
client #           <span id="login-error-title" class="pf-v6-screen-reader"></span>
client #         </p>
client #         <div class="pf-v6-c-alert__description">
client #           <p id="login-error-message">
client #             <span class="noscript" translate="yes">Please enable JavaScript to use the Web Console.</span>
client #           </p>
client #         </div>
client #       </div>
client # 
client #       <div class="unsupported-browser" id="unsupported-browser" hidden="true">
client #         <h2 class="unsupported-browser-heading" translate="yes">A modern browser is required for security, reliability, and performance.</h2>
client #         <div class="browser-recommendations">
client #           <div class="browser-download">
client #             <h3 translate="yes">Download a new browser for free</h3>
client #             <ul>
client #               <li><a href="https://firefox.com/">Mozilla Firefox</a> / Linux, Windows, macOS</li>
client #               <li><a href="https://www.google.com/chrome/">Google Chrome</a> / Linux, Windows, macOS</li>
client #             </ul>
client #           </div>
client #           <div class="browser-bundled">
client #             <h3 translate="yes">Or use a bundled browser</h3>
client #             <ul>
client #               <li><a href="https://www.microsoft.com/">Microsoft Edge</a> / Windows</li>
client #               <li><a href="https://www.apple.com/safari/">Apple Safari</a> / macOS</li>
client #             </ul>
client #           </div>
client #         </div>
client #         <details id="login-override">
client #           <summary class="pf-v6-c-expandable-section">
client #             <svg height="16" width="16" viewBox="0 0 16 16" id="option-caret" class="caret caret-right" aria-hidden="true">
server # [    9.890382] systemd-logind[668]: Watching system buttons on /dev/input/event3 (QEMU Virtio Keyboard)
client #               <polygon fill="#ffffff" points="4,0 4,14 12,7"></polygon>
client #             </svg>
client #             <span id="bypass-browser-check" translate="yes">Bypass browser check</span>
client #           </summary>
client #           <div id="login-override-content"></div>
client #         </details>
client #       </div>
client # 
client #       <div id="info-group" class="pf-v6-c-alert pf-m-info pf-m-inline dialog-error" aria-label="inline info alert" hidden="true">
client #         <svg fill="currentColor" viewBox="0 0 512 512" aria-hidden="true">
server # [    9.902880] systemd[1]: systemd-vconsole-setup.service: Deactivated successfully.
client #           <path d="M256 8C119.043 8 8 119.083 8 256c0 136.997 111.043 248 248 248s248-111.003 248-248C504 119.083 392.957 8 256 8zm0 110c23.196 0 42 18.804 42 42s-18.804 42-42 42-42-18.804-42-42 18.804-42 42-42zm56 254c0 6.627-5.373 12-12 12h-88c-6.627 0-12-5.373-12-12v-24c0-6.627 5.373-12 12-12h12v-64h-12c-6.627 0-12-5.373-12-12v-24c0-6.627 5.373-12 12-12h64c6.627 0 12 5.373 12 12v100h12c6.627 0 12 5.373 12 12v24z" />
client #         </svg>
client #         <h2 id="login-info-message" class="pf-v6-c-alert__title"></h2>
client #       </div>
server # [    9.908265] systemd[1]: Stopped Virtual Console Setup.
client # 
client #       <div id="login" class="login-area" hidden="true">
client #         <form onsubmit="return false">
client # 
client #           <div id="hostkey-group" class="form-group" hidden="true">
client #             <h1 id="hostkey-title"></h1>
client #             <div id="hostkey-warning-group" class="pf-v6-c-alert pf-m-warning pf-m-inline dialog-error" aria-label="inline warning alert" hidden="true">
server # [    9.915158] systemd[1]: Starting Virtual Console Setup...
client #               <div class="pf-v6-c-alert__icon">
client #                 <svg fill="currentColor" viewBox="0 0 576 512" aria-hidden="true"><path d="M569.52 440.01c18.46 32-4.71 71.99-41.58 71.99H48.05c-36.93 0-60-40.05-41.57-71.99L246.42 24c18.47-32.01 64.72-31.96 83.16 0L569.52 440zM288 354a46 46 0 100 92 46 46 0 000-92zm-43.67-165.35l7.41 136A12 12 0 00263.74 336h48.54a12 12 0 0011.98-11.35l7.42-136A12 12 0 00319.7 176h-63.38a12 12 0 00-11.98 12.65z"/></svg>
client #               </div>
client #               <span translate="yes" class="pf-v6-c-alert__description">Changed keys are often the result of an operating system reinstallation. However, an unexpected change may indicate a third-party attempt to intercept your connection.</span>
client #             </div>
client #             <p id="hostkey-message-1"></p>
client #             <p translate="yes">To ensure that your connection is not intercepted by a malicious third-party, please verify the host key fingerprint:</p>
client #             <pre id="hostkey-fingerprint"></pre>
client #             <p id="hostkey-type"></p>
client #             <p id="hostkey-verify-help-1"></p>
client #             <pre id="hostkey-verify-help-cmds"></pre>
client #             <p translate="yes">The resulting fingerprint is fine to share via public methods, including email.</p>
client #             <p translate="yes">If the fingerprint matches, click "Accept key and log in". Otherwise, do not log in and contact your administrator.</p>
client #           </div>
client # 
client #           <p id="login-note" class="login-note"></p>
client # 
client #           <div id="user-group" class="form-group">
client #             <label for="login-user-input" class="control-label" translate="yes">User name</label>
client #             <input type="text" class="form-control" id="login-user-input" autocorrect="off" autocapitalize="none" autofocus="true" autocomplete="username" />
client #           </div>
client # 
client #           <div id="password-group" class="form-group">
server # [    9.948144] systemd[1]: systemd-vconsole-setup.service: Deactivated successfully.
client #             <label for="login-password-input" class="control-label" translate="yes">Password</label>
client #             <div class="password-with-toggle">
server # [    9.951667] systemd[1]: Stopped Virtual Console Setup.
client #               <input type="password" class="form-control" id="login-password-input" autocomplete="current-password" />
client #               <button type="button" id="login-password-toggle" class="pf-v6-c-button pf-m-control login-password-toggle" aria-label="Show password">
client #                 <svg fill="currentColor" class="password-show" aria-hidden="true" viewBox="0 0 576 512" role="img" width="1em" height="1em">
server # [    9.961692] systemd[1]: Starting Virtual Console Setup...
client #                   <path d="M572.52 241.4C518.29 135.59 410.93 64 288 64S57.68 135.64 3.48 241.41a32.35 32.35 0 0 0 0 29.19C57.71 376.41 165.07 448 288 448s230.32-71.64 284.52-177.41a32.35 32.35 0 0 0 0-29.19zM288 400a144 144 0 1 1 144-144 143.93 143.93 0 0 1-144 144zm0-240a95.31 95.31 0 0 0-25.31 3.79 47.85 47.85 0 0 1-66.9 66.9A95.78 95.78 0 1 0 288 160z"/>
client #                 </svg>
client #                 <svg fill="currentColor" class="password-hide" aria-hidden="true" viewBox="0 0 640 512" role="img" width="1em" height="1em">
client #                   <path d="M320 400c-75.85 0-137.25-58.71-142.9-133.11L72.2 185.82c-13.79 17.3-26.48 35.59-36.72 55.59a32.35 32.35 0 0 0 0 29.19C89.71 376.41 197.07 448 320 448c26.91 0 52.87-4 77.89-10.46L346 397.39a144.13 144.13 0 0 1-26 2.61zm313.82 58.1l-110.55-85.44a331.25 331.25 0 0 0 81.25-102.07 32.35 32.35 0 0 0 0-29.19C550.29 135.59 442.93 64 320 64a308.15 308.15 0 0 0-147.32 37.7L45.46 3.37A16 16 0 0 0 23 6.18L3.37 31.45A16 16 0 0 0 6.18 53.9l588.36 454.73a16 16 0 0 0 22.46-2.81l19.64-25.27a16 16 0 0 0-2.82-22.45zm-183.72-142l-39.3-30.38A94.75 94.75 0 0 0 416 256a94.76 94.76 0 0 0-121.31-92.21A47.65 47.65 0 0 1 304 192a46.64 46.64 0 0 1-1.54 10l-73.61-56.89A142.31 142.31 0 0 1 320 112a143.92 143.92 0 0 1 144 144c0 21.63-5.29 41.79-13.9 60.11z"/>
client #                 </svg>
client #               </button>
client #             </div>
client #           </div>
client # 
client #           <div id="conversation-group" class="form-group" hidden="true">
client #             <div id="conversation-message"></div>
client #             <label id="conversation-prompt" for="conversation-input"></label>
client #             <input type="password" class="form-control" id="conversation-input" autocomplete="one-time-code" />
client #           </div>
client # 
client #           <div id="option-group">
client #             <a href="#" id="show-other-login-options" class="pf-v6-c-expandable-section__toggle">
client #               <!-- Icon from FontAwesome 4.7.0; https://fontawesome.com/v4/license/ -->
client #               <svg width="1em" height="1em" fill="currentColor" aria-hidden="true" class="pf-v6-c-expandable-section__toggle-icon caret caret-right" viewBox="0 0 256 512"><path d="M224.3 273l-136 136c-9.4 9.4-24.6 9.4-33.9 0l-22.6-22.6c-9.4-9.4-9.4-24.6 0-33.9l96.4-96.4-96.4-96.4c-9.4-9.4-9.4-24.6 0-33.9L54.3 103c9.4-9.4 24.6-9.4 33.9 0l136 136c9.5 9.4 9.5 24.6.1 34z"/></svg><span id="show-other-login-options-text" translate="yes">Other options</span>
client #               <!-- Above: Span needs to be immediately next to SVG to prevent whitespace in the link -->
client #             </a>
client #           </div>
client # 
client #           <div id="server-group" class="form-group" hidden="true">
client #             <label title="Log in to another system. Leave blank to log in to the local system." for="server-field" id="server-field-label" class="control-label" translate="yes">Connect to</label>
client #             <div class="server-box">
client #               <input type="text" class="form-control" id="server-field" placeholder=" " />
client #               <span class="input-clear" id="server-clear" aria-hidden="true">
client #                 <svg fill="currentColor" viewBox="0 0 352 512"><path d="M242.72 256l100.07-100.07c12.28-12.28 12.28-32.19 0-44.48l-22.24-22.24c-12.28-12.28-32.19-12.28-44.48 0L176 189.28 75.93 89.21c-12.28-12.28-32.19-12.28-44.48 0L9.21 111.45c-12.28 12.28-12.28 32.19 0 44.48L109.28 256 9.21 356.07c-12.28 12.28-12.28 32.19 0 44.48l22.24 22.24c12.28 12.28 32.2 12.28 44.48 0L176 322.72l100.07 100.07c12.28 12.28 32.2 12.28 44.48 0l22.24-22.24c12.28-12.28 12.28-32.19 0-44.48L242.72 256z"/></svg>
client #               </span>
client #             </div>
client #           </div>
client # 
client #           <div class="form-group login-actions">
client #             <button class="pf-v6-c-button pf-m-primary login-button" id="login-button" type="submit">
client #               <span class="spinner"></span>
client #               <span id="login-button-text" class="button-text" translate="yes">Log in</span>
client #             </button>
client #             <a id="get-out-link" href="/" translate="yes">Cancel</a>
client #           </div>
client #         </form>
client #       </div>
client # 
client #       <div id="login-wait-validating" hidden="true">
client #         <span class="help-block" translate="yes">Validating authentication token</span>
client #         <span class="spinner col-xs-15"></span>
client #       </div>
client # 
client #       <div id="login-fatal" hidden="true">
client #         <div id="login-fatal-message"></div>
client #         <a id="login-again" class="pf-v6-c-button pf-m-primary" href="#" translate="yes" hidden="true">Try again</a>
client #       </div>
client #     </div>
client #     <div class="container-footer details" id="login-details" hidden="true">
client #         <p>
client #           <label class="control-label"><span translate="yes">Server</span>: <span id="server-name"></span></label>
client #         </p>
client #     </div>
client #   </div>
client # 
client #   <div class="container" id="recent-hosts" hidden="true">
client #     <h1 translate="yes">Recent hosts</h1>
client #     <div class="server-box" id="recent-hosts-list">
client #       <!-- Here show up recent hosts -->
client #     </div>
client #   </div>
client # 
client #   <script type="text/javascript">
client #     /* Hide everything classed as "noscript" */
client #     document.querySelectorAll('.noscript').forEach(function(element){
client #       element.hidden = true;
client #     });
client #   </script>
client # </body>
client # </html>
server # [   10.282963] kvm_amd: TSC scaling supported
server # [   10.284234] kvm_amd: Nested Virtualization enabled
client # 100 12828   0 12828   0     0  5409     0  --:--:--  0:00:02 --:--:--  5426100 12828   0 12828   0     0  5388     0  --:--:--  0:00:02 --:--:--  5405
server # [   10.285126] kvm_amd: Nested Paging enabled
server # [   10.285868] kvm_amd: LBR virtualization supported
client # [   10.196851] dhcpcd[737]: eth0: soliciting a DHCP lease
server # [   10.295346] kvm_amd: Virtual VMLOAD VMSAVE supported
server # [   10.296440] kvm_amd: Virtual GIF supported
client: (finished: must succeed: curl -k https://server:7890 -o /dev/stderr, in 2.57 seconds)
client: must succeed: whoami
client # [   10.430469] NET: Registered PF_PACKET protocol family
client # [   10.227744] dhcpcd[737]: eth0: offered 10.0.2.15 from 10.0.2.2
client # [   10.230239] dhcpcd[737]: eth0: probing address 10.0.2.15/24
client: (finished: must succeed: whoami, in 0.05 seconds)
root

client: must succeed: PYTHONUNBUFFERED=1 selenium-script
server # [   10.350784] EDAC MC: Ver: 3.0.0
server # [   10.330293] systemd[1]: Finished Virtual Console Setup.
client # [   11.177183] dhcpcd[737]: eth0: soliciting an IPv6 router
client # [   11.178635] dhcpcd[737]: eth0: Router Advertisement from fe80::2
client # [   11.180975] dhcpcd[737]: eth0: adding address fec0::5054:ff:fe12:3456/64
client # [   11.183265] dhcpcd[737]: eth0: adding route to fec0::/64
client # [   11.185911] dhcpcd[737]: eth0: adding default route via fe80::2
server # [   11.452612] dhcpcd[783]: eth0: soliciting an IPv6 router
server # [   11.455233] dhcpcd[783]: eth0: Router Advertisement from fe80::2
server # [   11.456795] dhcpcd[783]: eth0: adding address fec0::5054:ff:fe12:3456/64
server # [   11.458532] dhcpcd[783]: eth0: adding route to fec0::/64
server # [   11.460163] dhcpcd[783]: eth0: adding default route via fe80::2
client # [*] Initializing
client # [   11.921554] __vm_enough_memory: pid: 831, comm: .firefox-wrappe, bytes: 1073741824 not enough memory for the allocation
client # [   12.610963] __vm_enough_memory: pid: 835, comm: .firefox-wrappe, bytes: 1073741824 not enough memory for the allocation
client # [   12.760830] __vm_enough_memory: pid: 839, comm: crashhelper, bytes: 1073741824 not enough memory for the allocation
client # [   13.690859] dbus-daemon[622]: [system] Activating via systemd: service name='org.freedesktop.timedate1' unit='dbus-org.freedesktop.timedate1.service' requested by ':1.3' (uid=0 pid=835 comm="/nix/store/pg94cclm7iy8r7g509k5hjbq9iihbin4-firefo")
client # [   13.706906] systemd[1]: Starting Time & Date Service...
client # [   13.800550] systemd[1]: Started Time & Date Service.
client # [   13.803416] dbus-daemon[622]: [system] Successfully activated service 'org.freedesktop.timedate1'
server # [   13.865132] dhcpcd[783]: eth0: leased 10.0.2.15 for 86400 seconds
server # [   13.866602] dhcpcd[783]: eth0: adding route to 10.0.2.0/24
server # [   13.868369] dhcpcd[783]: eth0: adding default route via 10.0.2.2
server # [   13.939809] dbus-daemon[649]: [system] Activating via systemd: service name='org.freedesktop.PolicyKit1' unit='polkit.service' requested by ':1.1' (uid=0 pid=1 comm="/run/current-system/systemd/lib/systemd/systemd")
server # [   13.952860] systemd[1]: Starting Authorization Manager...
server # [   14.043255] polkitd[939]: Started polkitd version 126
server # [   14.069863] polkitd[939]: Loading rules from directory /etc/polkit-1/rules.d
server # [   14.072730] polkitd[939]: Loading rules from directory /run/polkit-1/rules.d
server # [   14.074609] polkitd[939]: Error opening rules directory: Error opening directory “/run/polkit-1/rules.d”: No such file or directory (g-file-error-quark, 4)
server # [   14.078246] polkitd[939]: Loading rules from directory /usr/local/share/polkit-1/rules.d
server # [   14.080621] polkitd[939]: Error opening rules directory: Error opening directory “/usr/local/share/polkit-1/rules.d”: No such file or directory (g-file-error-quark, 4)
server # [   14.084459] polkitd[939]: Loading rules from directory /run/current-system/sw/share/polkit-1/rules.d
server # [   14.092372] polkitd[939]: Finished loading, compiling and executing 3 rules
server # [   14.097745] systemd[1]: Started Authorization Manager.
server # [   14.101674] dbus-daemon[649]: [system] Successfully activated service 'org.freedesktop.PolicyKit1'
server # [   14.104625] polkitd[939]: Acquired the name org.freedesktop.PolicyKit1 on the system bus
server # [   14.215106] systemd[1]: Started DHCP Client.
server # [   14.219398] systemd[1]: Reached target Multi-User System.
server # [   14.222164] systemd[1]: Reached target Network is Online.
server # [   14.225767] systemd[1]: Starting Cockpit issue updater service...
server # [   14.306136] systemd[1]: cockpit-issue.service: Deactivated successfully.
server # [   14.308544] systemd[1]: Finished Cockpit issue updater service.
server # [   14.311834] systemd[1]: Startup finished in 3.179s (kernel) + 11.131s (userspace) = 14.310s.
client # [   14.662915] __vm_enough_memory: pid: 894, comm: firefox, bytes: 1073741824 not enough memory for the allocation
client # [   15.535504] dhcpcd[737]: eth0: leased 10.0.2.15 for 86400 seconds
client # [   15.538529] dhcpcd[737]: eth0: adding route to 10.0.2.0/24
client # [   15.540595] dhcpcd[737]: eth0: adding default route via 10.0.2.2
client # [   15.725581] systemd[1]: Started DHCP Client.
client # [   15.728408] systemd[1]: Reached target Multi-User System.
client # [   15.730223] systemd[1]: Startup finished in 3.240s (kernel) + 12.486s (userspace) = 15.726s.
client # [*] Opening homepage
client # [*] Waiting for the homepage to load
server # [   21.844887] systemd[1]: Created slice Slice /system/cockpit-session.
server # [   21.851362] systemd[1]: Started Cockpit session 0/2/878_1178/63714 (PID 878/UID 63714).
server # [   21.902127] systemd[1]: cockpit-session@0-2-878_1178-63714.service: Deactivated successfully.
client # [*] Homepage loaded!
client # [*] Filling out username
client # [*] Filling out password
client # [*] Submitting credentials for login
server # [   22.479528] systemd[1]: Started Cockpit session 1/3/878_1178/63714 (PID 878/UID 63714).
client # [*] Waiting dashboard to load
server # [   22.583274] cockpit-session[980]: pam_unix(cockpit:session): session opened for user alice(uid=1000) by (uid=0)
server # [   22.623115] systemd[1]: Created slice Slice /user/1000.
server # [   22.629302] systemd[1]: Starting User Runtime Directory /run/user/1000...
server # [   22.645658] systemd-logind[668]: New session '1' of user 'alice' with class 'user' and type 'web'.
server # [   22.683816] systemd[1]: Finished User Runtime Directory /run/user/1000.
server # [   22.694956] systemd[1]: Starting User Manager for UID 1000...
server # [   22.739746] (systemd)[985]: pam_unix(systemd-user:session): session opened for user alice(uid=1000) by (uid=0)
server # [   22.749132] systemd-logind[668]: New session '2' of user 'alice' with class 'manager' and type 'unspecified'.
server # [   22.972884] systemd[985]: Queued start job for default target Main User Target.
server # [   22.980977] systemd[985]: Created slice User Application Slice.
server # [   22.984302] systemd[985]: Started Daily Cleanup of User's Temporary Directories.
server # [   22.986122] systemd[985]: Reached target Paths.
server # [   22.987736] systemd[985]: Reached target Timers.
server # [   22.993177] systemd[985]: Starting D-Bus User Message Bus Socket...
server # [   22.997118] systemd[985]: Starting Create User Files and Directories...
server # [   23.043761] systemd[985]: Finished Create User Files and Directories.
server # [   23.123895] systemd[985]: Listening on D-Bus User Message Bus Socket.
server # [   23.126569] systemd[985]: Reached target Sockets.
server # [   23.128445] systemd[985]: Reached target Basic System.
server # [   23.133855] systemd[1]: Started User Manager for UID 1000.
server # [   23.138184] systemd[1]: Started Session 1 of User alice.
server # [   23.140324] systemd[985]: Starting Run user-specific NixOS activation...
server # [   23.163757] cockpit-session[980]: cockpit-session: failed to open /var/log/lastlog: No such file or directory
server # [   23.201589] systemd[985]: Finished Run user-specific NixOS activation.
server # [   23.204877] systemd[985]: Reached target Main User Target.
server # [   23.208868] systemd[985]: Startup finished in 439ms.
server # [   25.000877] dbus-daemon[649]: [system] Activating via systemd: service name='org.freedesktop.hostname1' unit='dbus-org.freedesktop.hostname1.service' requested by ':1.8' (uid=1000 pid=998 comm="/nix/store/3lll9y925zz9393sa59h653xik66srjb-python")
server # [   25.010680] systemd[1]: Starting Hostname Service...
server # [   25.108216] systemd[1]: Started Hostname Service.
server # [   25.111796] dbus-daemon[649]: [system] Successfully activated service 'org.freedesktop.hostname1'
client # [*] Waiting for the frontend to initialize
server # [   26.020224] dbus-daemon[649]: [system] Activating via systemd: service name='org.freedesktop.timedate1' unit='dbus-org.freedesktop.timedate1.service' requested by ':1.8' (uid=1000 pid=998 comm="/nix/store/3lll9y925zz9393sa59h653xik66srjb-python")
server # [   26.045456] systemd[1]: Starting Time & Date Service...
server # [   26.124911] systemd[1]: Started Time & Date Service.
server # [   26.127403] dbus-daemon[649]: [system] Successfully activated service 'org.freedesktop.timedate1'
server # [   26.235316] systemd[985]: Created slice User Core Session Slice.
server # [   26.241669] systemd[985]: Starting D-Bus User Message Bus...
client # [*] Looking for that banner that tells about limited access
server # [   26.297703] systemd[985]: Started D-Bus User Message Bus.
client # [*] Clicking the sudo button
client # [*] Checking that /nonexistent is not a thing
client # [*] Checking plugin path
client: (finished: must succeed: PYTHONUNBUFFERED=1 selenium-script, in 31.54 seconds)
(finished: run the VM test script, in 42.71 seconds)
test script finished in 42.79s
cleanup
kill machine (pid 1054394)
qemu-system-x86_64: terminating on signal 15 from pid 1054383 (/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/bin/python3.13)
kill machine (pid 1054418)
qemu-system-x86_64: terminating on signal 15 from pid 1054383 (/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/bin/python3.13)
kill vlan (pid 1054392)
(finished: cleanup, in 0.01 seconds)
```
