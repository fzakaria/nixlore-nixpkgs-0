From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kvmtool: 0-unstable-2024-04-09 -> 0-unstable-2026-08-06
Date: Sun, 11 Oct 2026 12:58:05 +0000
Message-ID: <572802.c6109265478@nixpkgs.nixlore.dev>
In-Reply-To: <572802@nixpkgs.nixlore.dev>
References: <572802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572802#issuecomment-6109265478
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Booting image : 

```
[    0.000000] Booting Linux on hartid 0
[    0.000000] Linux version 7.3.0-rc5 (nixbld@localhost) (gcc (GCC) 15.3.0, GNU ld (GNU Binutils) 2.46) #1-NixOS SMP PREEMPT Tue Jan  1 00:00:00 UTC 1980
[    0.000000] Machine model: linux,dummy-virt
[    0.000000] SBI specification v3.0 detected
[    0.000000] SBI implementation ID=0x3 Version=0x70300
[    0.000000] SBI TIME extension detected
[    0.000000] SBI IPI extension detected
[    0.000000] SBI RFENCE extension detected
[    0.000000] SBI SRST extension detected
[    0.000000] SBI DBCN extension detected
[    0.000000] SBI FWFT extension detected
[    0.000000] earlycon: sbi0 I/O:0x0 (options '')
[    0.000000] printk: legacy bootconsole [sbi0] enabled
[    0.000000] efi: UEFI not found.
[    0.000000] OF: reserved mem: Reserved memory: No reserved-memory node in the DT
[    0.000000] NUMA: Faking a node at [mem 0x0000000080000000-0x000000009fffffff]
[    0.000000] NODE_DATA(0) allocated [mem 0x9fff7fc0-0x9fffa07f]
[    0.000000] cma: Reserved 16 MiB at 0x000000009ee00000
[    0.000000] SBI HSM extension detected
[    0.000000] Falling back to deprecated "riscv,isa"
[    0.000000] riscv: base ISA extensions acdfimv
[    0.000000] riscv: ELF capabilities acdfimv
[    0.000000] Queued spinlock using Ziccrse: enabled
[    0.000000] Zone ranges:
[    0.000000]   DMA32    [mem 0x0000000080000000-0x000000009fffffff]
[    0.000000]   Normal   empty
[    0.000000] Movable zone start for each node
[    0.000000] Early memory node ranges
[    0.000000]   node   0: [mem 0x0000000080000000-0x000000009fffffff]
[    0.000000] Initmem setup node 0 [mem 0x0000000080000000-0x000000009fffffff]
[    0.000000] percpu: Embedded 54 pages/cpu s96152 r8192 d116840 u221184
[    0.000000] Kernel command line:  console=ttyS0 root=/dev/vda rw  earlycon=sbi
[    0.000000] printk: log buffer data + meta data: 131072 + 557056 = 688128 bytes
[    0.000000] Dentry cache hash table entries: 65536 (order: 7, 524288 bytes, linear)
[    0.000000] Inode-cache hash table entries: 32768 (order: 6, 262144 bytes, linear)
[    0.000000] software IO TLB: SWIOTLB bounce buffer size adjusted to 0MB
[    0.000000] software IO TLB: area num 2.
[    0.000000] software IO TLB: mapped [mem 0x000000009fe45000-0x000000009fec5000] (0MB)
[    0.000000] Fallback order for Node 0: 0 
[    0.000000] Built 1 zonelists, mobility grouping on.  Total pages: 131072
[    0.000000] Policy zone: DMA32
[    0.000000] mem auto-init: stack:all(zero), heap alloc:on, heap free:off
[    0.000000] SLUB: HWalign=64, Order=0-3, MinObjects=0, CPUs=2, Nodes=1
[    0.000000] ftrace: allocating 53088 entries in 208 pages
[    0.000000] ftrace: allocated 208 pages with 3 groups
[    0.000000] rcu: Hierarchical RCU implementation.
[    0.000000] rcu: 	RCU event tracing is enabled.
[    0.000000] rcu: 	RCU restricting CPUs from NR_CPUS=256 to nr_cpu_ids=2.
[    0.000000] 	Trampoline variant of Tasks RCU enabled.
[    0.000000] 	Rude variant of Tasks RCU enabled.
[    0.000000] 	Tracing variant of Tasks RCU enabled.
[    0.000000] rcu: RCU calculated value of scheduler-enlistment delay is 25 jiffies.
[    0.000000] rcu: Adjusting geometry for rcu_fanout_leaf=16, nr_cpu_ids=2
[    0.000000] RCU Tasks: Setting shift to 1 and lim to 1 rcu_task_cb_adjust=1 rcu_task_cpu_ids=2.
[    0.000000] RCU Tasks Rude: Setting shift to 1 and lim to 1 rcu_task_cb_adjust=1 rcu_task_cpu_ids=2.
[    0.000000] NR_IRQS: 64, nr_irqs: 64, preallocated irqs: 0
[    0.000000] riscv-intc: 64 local interrupts mapped using AIA
[    0.000000] riscv-imsic: imsics@08000000: providing IPIs using interrupt 1
[    0.000000] rcu: srcu_init: Setting srcu_struct sizes based on contention.
[    0.000000] clocksource: jiffies: mask: 0xffffffff max_cycles: 0xffffffff, max_idle_ns: 7645041785100000 ns
[    0.000000] clocksource: riscv_clocksource: mask: 0xffffffffffffffff max_cycles: 0x588fe9dc0, max_idle_ns: 440795202592 ns
[    0.000000] sched_clock: 64 bits at 24MHz, resolution 41ns, wraps every 4398046511097ns
[    0.000363] riscv-timer: Timer interrupt in S-mode is available via sstc extension
[    0.000772] riscv-pv: SBI STA extension detected
[    0.000997] riscv-pv: Computing paravirt steal-time
[    0.001353] Console: colour dummy device 80x25
[    0.001649] Calibrating delay loop (skipped), value calculated using timer frequency.. 48.00 BogoMIPS (lpj=96000)
[    0.002089] pid_max: default: 32768 minimum: 301
[    0.002514] landlock: Up and running.
[    0.002683] Yama: becoming mindful.
[    0.003310] LSM support for eBPF active
[    0.003666] Mount-cache hash table entries: 1024 (order: 1, 8192 bytes, linear)
[    0.003988] Mountpoint-cache hash table entries: 1024 (order: 1, 8192 bytes, linear)
[    0.004632] VFS: Finished mounting rootfs on nullfs
[    0.006925] riscv: ELF compat mode unsupported
[    0.006948] ASID allocator using 16 bits (65536 entries)
[    0.007501] rcu: Hierarchical SRCU implementation.
[    0.007724] rcu: 	Max phase no-delay instances is 1000.
[    0.008129] Timer migration: 1 hierarchy levels; 8 children per group; 1 crossnode level
[    0.008904] EFI services will not be available.
[    0.009275] smp: Bringing up secondary CPUs ...
[    0.010279] smp: Brought up 1 node, 2 CPUs
[    0.010672] Memory: 428852K/524288K available (15664K kernel code, 5778K rwdata, 8192K rodata, 2942K init, 861K bss, 73632K reserved, 16384K cma-reserved)
[    0.012009] devtmpfs: initialized
[    0.014267] posixtimers hash table entries: 1024 (order: 2, 16384 bytes, linear)
[    0.014725] futex hash table entries: 512 (32768 bytes on 1 NUMA nodes, total 32 KiB, linear).
[    0.016161] DMI: not present or invalid.
[    0.017386] NET: Registered PF_NETLINK/PF_ROUTE protocol family
[    0.020003] DMA: preallocated 128 KiB GFP_KERNEL|GFP_DMA32 pool for atomic allocations
[    0.020352] audit: initializing netlink subsys (disabled)
[    0.020931] audit: type=2000 audit(0.016:1): state=initialized audit_enabled=0 res=1
[    0.021398] thermal_sys: Registered thermal governor 'fair_share'
[    0.021407] thermal_sys: Registered thermal governor 'bang_bang'
[    0.021678] thermal_sys: Registered thermal governor 'step_wise'
[    0.021935] thermal_sys: Registered thermal governor 'user_space'
[    0.022188] thermal_sys: Registered thermal governor 'power_allocator'
[    0.022534] cpuidle: using governor menu
[    0.023293] suspend: SBI SUSP extension detected
[    0.026180] HugeTLB: registered 1.00 GiB page size, pre-allocated 0 pages
[    0.026520] HugeTLB: 16380 KiB vmemmap can be freed for a 1.00 GiB page
[    0.026832] HugeTLB: registered 64.0 KiB page size, pre-allocated 0 pages
[    0.027129] HugeTLB: 0 KiB vmemmap can be freed for a 64.0 KiB page
[    0.027436] HugeTLB: registered 2.00 MiB page size, pre-allocated 0 pages
[    0.027716] HugeTLB: 28 KiB vmemmap can be freed for a 2.00 MiB page
[    0.033630] ACPI: Interpreter disabled.
[    0.038202] iommu: Default domain type: Translated
[    0.038451] iommu: DMA domain TLB invalidation policy: strict mode
[    0.041829] SCSI subsystem initialized
[    0.042325] usbcore: registered new interface driver usbfs
[    0.042554] usbcore: registered new interface driver hub
[    0.042785] usbcore: registered new device driver usb
[    0.046438] Advanced Linux Sound Architecture Driver Initialized.
[    0.049489] vgaarb: loaded
[    0.049918] clocksource: Switched to clocksource riscv_clocksource
[    0.050895] VFS: Disk quotas dquot_6.6.0
[    0.051137] VFS: Dquot-cache hash table entries: 512 (4096 bytes)
[    0.053121] netfs: FS-Cache loaded
[    0.053522] pnp: PnP ACPI: disabled
[    0.059168] NET: Registered PF_INET protocol family
[    0.059527] IP idents hash table entries: 8192 (order: 4, 65536 bytes, linear)
[    0.060529] tcp_listen_portaddr_hash hash table entries: 256 (order: 0, 4096 bytes, linear)
[    0.061182] Table-perturb hash table entries: 65536 (order: 6, 262144 bytes, linear)
[    0.061583] TCP established hash table entries: 4096 (order: 3, 32768 bytes, linear)
[    0.062407] TCP bind hash table entries: 4096 (order: 5, 131072 bytes, linear)
[    0.062766] TCP: Hash tables configured (established 4096 bind 4096)
[    0.063223] MPTCP token hash table entries: 512 (order: 2, 12288 bytes, linear)
[    0.063641] UDP hash table entries: 256 (order: 2, 16384 bytes, linear)
[    0.064114] NET: Registered PF_UNIX/PF_LOCAL protocol family
[    0.064429] NET: Registered PF_XDP protocol family
[    0.080742] cpu1: scalar unaligned word access speed is 1.81x byte access speed (fast)
[    0.080742] cpu0: scalar unaligned word access speed is 3.17x byte access speed (fast)
[    0.097995] cpu0: vector unaligned word access speed is 4.15x byte access speed (fast)
[    0.098006] cpu1: vector unaligned word access speed is 4.14x byte access speed (fast)
[    0.099548] PCI: CLS 0 bytes, default 64
[    0.100565] Initialise system trusted keyrings
[    0.101115] Trying to unpack rootfs image as initramfs...
[    0.103001] workingset: timestamp_bits=44 (anon: 39) max_order=17 bucket_order=0 (anon: 0)
[    0.106331] 9p: Installing v9fs 9p2000 file system support
[    0.106860] Key type asymmetric registered
[    0.107087] Asymmetric key parser 'x509' registered
[    0.107365] Block layer SCSI generic (bsg) driver version 0.4 loaded (major 242)
[    0.109288] io scheduler mq-deadline registered
[    0.109515] io scheduler kyber registered
[    0.110967] riscv-imsic: imsics@08000000:  hart-index-bits: 1,  guest-index-bits: 0
[    0.111338] riscv-imsic: imsics@08000000: group-index-bits: 0, group-index-shift: 24
[    0.111694] riscv-imsic: imsics@08000000: per-CPU IDs 511 at base address 0x0000000008000000
[    0.112038] riscv-imsic: imsics@08000000: total 1020 interrupts available
[    0.150719] Serial: 8250/16550 driver, 4 ports, IRQ sharing disabled
[    0.158640] loop: module loaded
[    0.159313] Key type psk registered
[    0.163430] usbcore: registered new interface driver uas
[    0.163753] usbcore: registered new interface driver usb-storage
[    0.164218] usbcore: registered new interface driver usbserial_generic
[    0.164554] usbserial: USB Serial support registered for generic
[    0.165029] mousedev: PS/2 mouse device common for all mice
[    0.166428] hid: raw HID events driver (C) Jiri Kosina
[    0.166788] usbcore: registered new interface driver usbhid
[    0.167040] usbhid: USB HID core driver
[    0.167545] riscv-pmu-sbi: SBI PMU extension is available
[    0.167857] riscv-pmu-sbi: 22 firmware and 18 hardware counters
[    0.168340] riscv-pmu-sbi: SBI PMU snapshot detected
[    0.169794] drop_monitor: Initializing network drop monitor service
[    0.170367] NET: Registered PF_INET6 protocol family
[    0.172649] Segment Routing with IPv6
[    0.172931] In-situ OAM (IOAM) with IPv6
[    0.173174] NET: Registered PF_PACKET protocol family
[    0.173579] 9pnet: Installing 9P2000 support
[    0.173887] Key type dns_resolver registered
[    0.183211] registered taskstats version 1
[    0.183545] Loading compiled-in X.509 certificates
[    0.198155] Demotion targets for Node 0: null
[    0.198560] Key type .fscrypt registered
[    0.198775] Key type fscrypt-provisioning registered
[    0.199195] ima: No TPM chip found, activating TPM-bypass!
[    0.199481] ima: Allocated hash algorithm: sha1
[    0.199843] ima: No architecture policies found
[    0.200489] riscv-aplic 8002000.aplic: 5 interrupts forwarded to MSI base 0x0000000008000000
[    0.201131] pci-host-generic 30000000.pci: host bridge /smb/pci ranges:
[    0.201490] pci-host-generic 30000000.pci:       IO 0x0000000000..0x000000ffff -> 0x0000000000
[    0.201962] pci-host-generic 30000000.pci:      MEM 0x0040000000..0x007fffffff -> 0x0040000000
[    0.202390] pci-host-generic 30000000.pci: ECAM at [mem 0x30000000-0x3fffffff] for [bus 00-01]
[    0.202901] pci-host-generic 30000000.pci: PCI host bridge to bus 0000:00
[    0.203225] pci_bus 0000:00: root bus resource [bus 00-01]
[    0.203497] pci_bus 0000:00: root bus resource [io  0x0000-0xffff]
[    0.203817] pci_bus 0000:00: root bus resource [mem 0x40000000-0x7fffffff]
[    0.204253] pci 0000:00:00.0: [1af4:1041] type 00 class 0x020000 conventional PCI endpoint
[    0.205048] pci 0000:00:00.0: BAR 0 [io  0x6200-0x62ff]
[    0.205310] pci 0000:00:00.0: BAR 1 [mem 0x40000000-0x400000ff]
[    0.205598] pci 0000:00:00.0: BAR 2 [mem 0x40000400-0x400007ff]
[    0.206560] pci 0000:00:00.0: BAR 2 [mem 0x40000000-0x400003ff]: assigned
[    0.207036] pci 0000:00:00.0: BAR 0 [io  0x0100-0x01ff]: assigned
[    0.207346] pci 0000:00:00.0: BAR 1 [mem 0x40000400-0x400004ff]: assigned
[    0.207719] pci_bus 0000:00: resource 4 [io  0x0000-0xffff]
[    0.207985] pci_bus 0000:00: resource 5 [mem 0x40000000-0x7fffffff]
[    0.214685] printk: console [ttyS0] disabled
[    0.215226] 10000000.U6_16550A: ttyS0 MMIO:0x0000000010000000 (irq = 16, base_baud = 115200) is a 16550A
[    0.215773] printk: console [ttyS0] enabled
[    0.215773] printk: console [ttyS0] enabled
[    0.216656] printk: legacy bootconsole [sbi0] disabled
[    0.216656] printk: legacy bootconsole [sbi0] disabled
[    0.219125] 10001000.U6_16550A: ttyS1 MMIO:0x0000000010001000 (irq = 17, base_baud = 115200) is a 16550A
[    0.219930] 10002000.U6_16550A: ttyS2 MMIO:0x0000000010002000 (irq = 18, base_baud = 115200) is a 16550A
[    0.220749] 10003000.U6_16550A: ttyS3 MMIO:0x0000000010003000 (irq = 19, base_baud = 115200) is a 16550A
[    0.222102] clk: Disabling unused clocks
[    0.222111] PM: genpd: Disabling unused power domains
[    0.222123] ALSA device list:
[    0.222128]   No soundcards found.
[    0.338753] Freeing initrd memory: 12456K
[    0.343866] Freeing unused kernel image (initmem) memory: 2940K
[    0.343961] Run /init as init process
Linux (none) 7.3.0-rc5 #1-NixOS SMP PREEMPT Tue Jan  1 00:00:00 UTC 1980 riscv64 GNU/Linux
isa		: rv64imafdcv_zicbom_zicbop_zicboz_ziccrse_zicntr_zicond_zicsr_zifencei_zihintntl_zihintpause_zihpm_zimop_zaamo_zalrsc_zawrs_zfa_zfbfmin_zfh_zfhmin_zca_zcb_zcd_zcmop_zba_zbb_zbc_zbs_zkt_zvbb_zvbc_zve32f_zve32x_zve64d_zve64f_zve64x_zvfbfmin_zvfbfwma_zvfh_zvfhmin_zvkb_zvkg_zvkned_zvknha_zvknhb_zvksed_zvksh_zvkt_smnpm_smstateen_ssaia_sscofpmf_ssnpm_sstc_svade_svinval_svnapot_svpbmt
~ # uname -a
Linux (none) 7.3.0-rc5 #1-NixOS SMP PREEMPT Tue Jan  1 00:00:00 UTC 1980 riscv64 GNU/Linux
```
