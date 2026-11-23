From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/installer: wait for the askpass fallback prompt on the console
Date: Mon, 23 Nov 2026 22:46:19 +0000
Message-ID: <587955.c7116161881@nixpkgs.nixlore.dev>
In-Reply-To: <587955@nixpkgs.nixlore.dev>
References: <587955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587955#issuecomment-7116161881
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 587955 --package nixosTests.installer`
Commit: `7bc2fef03f2e9fbaacbe377e2427af000de7469e`

---
### `x86_64-linux`

  ❌ 8 packages failed to build:

- nixosTests.installer.bcachefsEncryptedLatestKernel
- nixosTests.installer.bcachefsEncrypted
- nixosTests.installer.clevisBcachefsFallback
- nixosTests.installer.clevisBcachefs
- nixosTests.installer.clevisLuksAskpassFallback
- nixosTests.installer.fullDiskEncryption
- nixosTests.installer.luksroot-format2
- nixosTests.installer.simpleUefiSystemdBoot

  ✅ 33 tests built:

- nixosTests.installer.bcachefsSimple
- nixosTests.installer.bcachefsMulti
- nixosTests.installer.bcache
- nixosTests.installer.btrfsSimple
- nixosTests.installer.btrfsSubvolDefault
- nixosTests.installer.btrfsSubvolEscape
- nixosTests.installer.btrfsSubvols
- nixosTests.installer.clevisLuksAskpass
- nixosTests.installer.clevisLuks
- nixosTests.installer.clevisLuksFallback
- nixosTests.installer.clevisZfs
- nixosTests.installer.clevisZfsFallback
- nixosTests.installer.encryptedFSWithKeyfile
- nixosTests.installer.clevisZfsParentDatasetFallback
- nixosTests.installer.clevisZfsParentDataset
- nixosTests.installer.gptAutoRoot
- nixosTests.installer.grubCryptodiskLegacyBios
- nixosTests.installer.luksroot
- nixosTests.installer.luksroot-format1
- nixosTests.installer.separateBoot
- nixosTests.installer.separateBootFat
- nixosTests.installer.separateBootZfs
- nixosTests.installer.lvm
- nixosTests.installer.simpleProvided
- nixosTests.installer.simple
- nixosTests.installer.simpleLabels
- nixosTests.installer.simpleSpecialised
- nixosTests.installer.simpleUefiGrub
- nixosTests.installer.simpleUefiGrubSpecialisation
- nixosTests.installer.switchToFlake
- nixosTests.installer.stratisRoot
- nixosTests.installer.swraid
- nixosTests.installer.zfsroot

---

Error logs: `x86_64-linux`

nixosTests.installer.bcachefsEncryptedLatestKernel
<pre>target # [    7.615736] ata3: SATA link up 1.5 Gbps (SStatus 113 SControl 300)
target # [    7.617263] ata6: SATA link down (SStatus 0 SControl 300)
target # [    7.619413] ata3.00: ATAPI: QEMU DVD-ROM, 2.5+, max UDMA/100
target # [    7.619647] ata3.00: applying bridge limits
target # [    7.620523] ata3.00: configured for UDMA/100
target # [    7.626313] scsi 2:0:0:0: CD-ROM            QEMU     QEMU DVD-ROM     2.5+ PQ: 0 ANSI: 5
target # [    7.734688] sr 2:0:0:0: [sr0] scsi3-mmc drive: 4x/4x cd/rw xa/form2 tray
target # [    7.774481] cdrom: Uniform CD-ROM driver Revision: 3.20
[1594.62s] target: Last OCR attempt failed. Text was: [&#x27;S\n\nDL LI\n\n7.2398451\n\nFyevd\n\nSATA\n\nmax UDMA,133\n\nFITTY\n\nn409600xf ebd bOOO\n\ns\n\nOxfebdb180\n\nirg\n\n3\n\n[T\n\nkRIS\n\nFVEE]\n\nSATA\n\nmax UDMA,133\n\nFITTY\n\nn409600xf ebd bOOO\n\nOxf ebdb200\n\ns\n\nirg\n\n3\n\n[T\n\nEREZtEITE]\n\nFyees\n\nSATA\n\nmax UDMA,133\n\nFITTY\n\nn409600xf ebd bOOO\n\ns\n\nR YITI)\n\nirg\n\n3\n\n[T\n\n7.2424141\n\nFve\n\nSATA\n\nmax UDMA,133\n\nFITTY\n\nn409600xf ebd bOOO\n\ns\n\nOxf ebdb300\n\nirg\n\n3\n\n[T\n\n7.2428631\n\nFety\n\nSATA\n\nmax UDMA,133\n\nEULTa CE AT Yololc)\n\ns\n\nOxf ebdb380\n\nirg\n\n3\n\n[T\n\nLSl\n\nataz\n\noy\n\nLink down\n\n(SStatus\n\noIy}\n\n300)\n\nL Pchl\n\ne\n\nFd\n\nJEt R\n\nT\n\nRt\n\n300)\n\n5956051\n\ne\n\nFd\n\nJEt R\n\nT\n\nRt\n\n300)\n\n6135071\n\natal\n\nFd\n\nR\n\ne\n\nER\n\n300)\n\n6157361\n\nFyesl\n\nFd\n\nLink up 1\n\n5 Gbps (SStatus 113\n\nSControl 300)\n\n[SYEISE\n\natab\n\nSATA\n\nJE Ry\n\n[ TN e s}\n\n300)\n\n6194131\n\nFyeEl\n\n[CERS I\n\n[\n\nDUD-ROM, 2.5+, max UDMA/100\n\n6196471\n\nPyeEl\n\n00: applying bridge limits\n\n[Ertl\n\nFyeEl\n\n00: configured for UDMA/100\n\n6263131\n\nPSPl\n\nR\n\nQEMU\n\nQEMU DUD-ROM\n\n2.5+ PQ\n\nRIS\n\n5\n\n3\n\n7.7346881\n\nB\n\n[}\n\n[sr@] scsi3-mmc drive: 4x/4x cd/ru xa/form2 tray\n\n3\n\nERZYELE]\n\ncdrom:\n\nUniform CD-ROM driver Revision:\n\n3.20\n\x0c&#x27;, &#x27;Ipm-pol 1\n\n?.2398451\n\nataZz\n\nYNNG\n\nmax\n\nUbDMA-133\n\nFL T8 e\n\nm409600xfebdbOOO® port Oxfebdb180\n\n8|\n\n51\n\nIpm-pol 1\n\n?.2402991]\n\nFR A I\n\nYNNG\n\nmax\n\nuUbMA-133\n\nabar\n\nm4096@0xf ebdbOOO® port OxfebdbZ00\n\n8|\n\n51\n\nIpm-pol 1\n\n7.2418191]\n\nata4\n\nYNNG\n\nmax\n\nUDMA-133\n\nFLiT:0 e\n\nm4096@0Oxf ebdbOOO® port OxfebdbZ280\n\nirqg\n\n51\n\nIpm-pol 1\n\n7.2424141\n\natab\n\nYNNG\n\nmax\n\n)]y iV KK\n\nFLiT: 0 g\n\nm409600xfebdbOOO port Oxfebdb300\n\n8|\n\n51\n\nIpm-pol 1\n\n?.2428631]\n\natab\n\nYNNG\n\nmaxXx\n\n)]y GV K\n\nabar\n\nm4096@0Oxf ebdbOOO® port Oxfebdb380\n\n8|\n\n=y |\n\nIpm-pol 1\n\n5805941\n\nataZ\n\nYNNG\n\nlink\n\ndown\n\n(SStatus\n\nO SControl\n\n300)\n\n5812031\n\natad\n\nYNNG\n\nlink\n\ne lM) ]\n\n(SStatus\n\nORI 38!\n\n300)\n\n5356051\n\natasb\n\nSATA\n\nlink\n\ndown\n\n(SStatus\n\n® SControl\n\n300)\n\nCREEIOrS\n\natal\n\nYNNG\n\nlink\n\n1M}\n\n(SStatus\n\nO SControl\n\n300)\n\n6157361\n\nR A I\n\nSATA\n\nlink\n\nup 1\n\n5 Gbps (SStatus 113\n\nSControl 300)\n\n6172631\n\natab\n\nSATA\n\nlink\n\ndown\n\n(SStatus 0 SControl\n\n300)\n\nCIRL SR\n\nR A B\n\n00:\n\nATAPI :\n\nQEMU\n\nDUD-ROM, 2.5+, max UDMA/100\n\n6196471\n\nR A I\n\n00\n\napplying bridge limits\n\n6205231\n\nFR A I\n\n00:\n\nconf igured for UDMA/100\n\n6263131\n\nscsi 2:0:0:0: CD-ROM\n\nQEMU\n\nQEMU DUD-ROM\n\n2.5+ P\n\nRN R\n\n5\n\n[\n\n?7.7346881]\n\nsr 2:0:0:0\n\n[sr®] scsi3-mmc drive\n\n4x/4x cd/rw xa/formZ tray\n\n[\n\n(A&amp; 0N\n\ncdrom: Uniform CD-ROM driver Revision\n\n3.20\n\x0c&#x27;, &#x27;1\n\nIpm-pol 1\n\n?.2398451\n\natalz\n\nSATA\n\nmax UDMA~/133\n\nabar\n\nm4036R@Oxf ebdbOOO\n\nOxfebdb180\n\nport\n\nirq\n\n51\n\nIpm-pol 1\n\n?.2402991\n\nata3\n\nSATA\n\nmax UDMA~-133\n\nabar\n\nm4036ROxf ebdbOOO\n\nport\n\nOxfebdb200\n\nirg\n\n51\n\nlpm-pol 1\n\n7.2418191\n\nata4d\n\nSATA\n\nmax UDMA/133\n\nabar\n\nm4096C0Oxf ebdbOOO\n\nport\n\nOxfebdbZ280\n\nirg\n\n51\n\nIpm-pol 1\n\n?7.2424141\n\natab\n\nSATA\n\nmax UDMA~/133\n\nabar\n\nm4036R@Oxf ebdbOOO\n\nOxfebdb300\n\nport\n\nirq\n\n51\n\nIpm-pol 1\n\n7.2428631\n\natab\n\nSATA\n\nmax UDMA~133\n\nabar\n\nm4036R@Oxf ebdbOOO\n\nport\n\nOxfebdb380\n\nirg\n\n51\n\nIpm-pol 1\n\n5805941\n\nataZz\n\nSATA\n\nlink\n\ndown\n\n(SStatus\n\n0 SControl\n\n3600)\n\n5812031\n\nata4d\n\nSATA\n\nlink\n\ndown\n\n(SStatus\n\n0 SControl\n\n300)\n\n5956051\n\natab\n\nSATA\n\nlink\n\ndown\n\n(SStatus\n\n0 SControl\n\n360)\n\n6135071\n\natal\n\nSATA\n\nlink\n\ndown\n\n(SStatus\n\n® SControl\n\n300)\n\n6157361\n\nata3\n\nSATA\n\nlink\n\nup 1\n\n5 Gbps (SStatus 113\n\nSControl 300)\n\n6172631\n\natab\n\nSATA\n\nlink\n\ndown\n\n(SStatus 0 SControl\n\n300)\n\n6194131\n\nata3\n\n.00\n\nATAP T :\n\nQEMU\n\nDUD-ROM, 2.5+,\n\nmax UDMA/1060\n\n619647 1]\n\nata3\n\n.00:\n\napplying bridge limits\n\n6205231\n\nata3\n\n.00:\n\nconf igured for UDMA-100\n\n6263131\n\nScCS1\n\n2:0:0:0: CD-ROM\n\nQEMU\n\nQEMU DUD-ROM\n\n2.5+ PQ\n\nO ANSI:\n\n5\n\n?.734688 1\n\nSr 2:0:0:0:\n\n[sr©®] scsi3—-mmc drive:\n\n4x/4x cd/rw xas/formZ tray\n\n?7.7744811\n\ncdrom:\n\nUniform CD-ROM driver Revision:\n\n3.20\n\x0c&#x27;]
[1594.73s] !!! Traceback (most recent call last):
[1594.74s] !!!   File &quot;&lt;string&gt;&quot;, line 78, in &lt;module&gt;
[1594.74s] !!!     target.wait_for_text(&quot;enter passphrase for &quot;)
[1594.74s] !!!
[1594.74s] !!! RequestedAssertionFailed: action timed out after 1115.83 seconds (timeout=900.0)
[1594.74s] cleanup
[1594.74s] kill QemuMachine (pid 148)
target # qemu-system-x86_64: terminating on signal 15 from pid 148 (/nix/store/b27pfnr0b9d0xqjfasrh6nr0lwpfp4zl-python3-3.14.10/bin/python3.14)
target # [2026-11-23T21:45:44Z INFO  virtiofsd] Client disconnected, shutting down
target # [2026-11-23T21:45:44Z INFO  virtiofsd] Client disconnected, shutting down
[1595.57s] (finished: cleanup, in 0.83 seconds)</pre>

nixosTests.installer.bcachefsEncrypted
<pre>target # [    9.027270] ata4: SATA link down (SStatus 0 SControl 300)
target # [    9.031751] ata2: SATA link down (SStatus 0 SControl 300)
target # [    9.033794] ata3.00: ATAPI: QEMU DVD-ROM, 2.5+, max UDMA/100
target # [    9.034842] ata3.00: applying bridge limits
target # [    9.046379] ata3.00: configured for UDMA/100
target # [    9.058710] scsi 2:0:0:0: CD-ROM            QEMU     QEMU DVD-ROM     2.5+ PQ: 0 ANSI: 5
target # [    9.241323] sr 2:0:0:0: [sr0] scsi3-mmc drive: 4x/4x cd/rw xa/form2 tray
target # [    9.278772] cdrom: Uniform CD-ROM driver Revision: 3.20
[1654.42s] target: Last OCR attempt failed. Text was: [&#x27;S\n\nlpm-pol 1\n\nENETR]\n\nFyevd\n\nSATA\n\nmax UDMA,133\n\nFITTY\n\nn409600xf ebd bOOO\n\ns\n\nOxfebdb180\n\nirg\n\n3\n\n[Py\n\n8.6626951\n\nFVEE]\n\nSATA\n\nmax UDMA,133\n\nFITTY\n\nn409600xf ebd bOOO\n\nOxf ebdb200\n\ns\n\nirg\n\n3\n\n[P\n\n8.6737071\n\nFyees\n\nSATA\n\nmax UDMA,133\n\nFITTY\n\nn409600xf ebd bOOO\n\ns\n\nR YITI)\n\nirg\n\n3\n\n[P\n\n8.6757301\n\nFve\n\nSATA\n\nmax UDMA,133\n\nFITTY\n\nn409600xf ebd bOOO\n\ns\n\nOxf ebdb300\n\nirg\n\n3\n\n[P I\n\n8.6810201\n\nFety\n\nSATA\n\nmax UDMA,133\n\nFITTY\n\nn409600xf ebd bOOO\n\ns\n\nOxf ebdb380\n\nirg\n\n3\n\n[T\n\n0036121\n\nEyeel\n\noy\n\nLink down\n\n(SStatus © SControl\n\n300)\n\nETE]\n\ne\n\nFd\n\nR\n\n(SStatus © SControl\n\n300)\n\nTErs]\n\nFyeEl\n\nFd\n\nLink up 1\n\n5 Gbps (SStatus 113\n\nSControl 300)\n\n0229381\n\natab\n\nFd\n\nJEt R\n\n[ T T s}\n\n300)\n\nALt\n\natad\n\nFd\n\nJEt R\n\n[ T R It e}\n\n300)\n\nTl\n\ne\n\nSATA\n\n[\n\n[ T R Tt )\n\n300)\n\nEELErs]\n\nPyl\n\n[CERS I\n\n[\n\nDUD-ROM, 2.5+, max UDMA/100\n\neyt res]\n\nPyeEl\n\n00: applying bridge limits\n\n0463791\n\nFyeEl\n\n00: configured for UDMA/100\n\nC LS\n\nPSPl\n\nR\n\nQEMU\n\nQEMU DUD-ROM\n\n2.5+ PQ\n\nR\n\nB\n\n3\n\n9.2413231\n\nB\n\n[}\n\n[sr@] scsi3-mmc drive: 4x/4x cd/ru xa/form2 tray\n\n3\n\n9.2787721\n\ncdrom:\n\nUniform CD-ROM driver Revision:\n\n3.20\n\x0c&#x27;, &#x27;Ipm-pol 1\n\n8.6556491]\n\nataZz\n\nYNNG\n\nmax\n\nUbDMA-133\n\nFL T8 e\n\nm4096@0Oxf ebdbOOO\n\nport Oxfebdb180\n\n8|\n\n51\n\nIpm-pol 1\n\n8.6626951]\n\nFR A I\n\nYNNG\n\nmax\n\nuUbMA-133\n\nabar\n\nm4096@0Oxf ebdbOOO\n\nport Oxfebdbl200\n\n8|\n\n51\n\nIpm-pol 1\n\n8.6737071]\n\nata4\n\nYNNG\n\nmax\n\nUDMA-133\n\nFLiT:0 e\n\nm4096@0Oxf ebdbOOO\n\nport Oxfebdbl280\n\nirqg\n\n51\n\nIpm-pol 1\n\n8.6757301]\n\natab\n\nYNNG\n\nmax\n\n)]y iV KK\n\nFLiT: 0 g\n\nm4096@0Oxf ebdbOOO\n\nport Oxfebdb300\n\n8|\n\n51\n\nIpm-pol 1\n\n8.6810201]\n\natab\n\nYNNG\n\nmaxXx\n\n)]y GV K\n\nabar\n\nm4096@0Oxf ebdbOOO\n\nport Oxfebdb380\n\n8|\n\n=y |\n\nIpm-pol 1\n\nCIOK R\n\natal\n\nYNNG\n\nlink\n\ndown\n\n(SStatus 0 SControl\n\n300)\n\n0096251\n\nFR A )\n\nYNNG\n\nlink\n\ne lM) ]\n\n(SStatus 0 SControl\n\n300)\n\nOIS E S\n\nata3\n\nSATA\n\nlink\n\nup 1\n\n5 Gbps (SStatus 113\n\nSControl 300)\n\n0229381\n\natab\n\nYNNG\n\nlink\n\n1M}\n\n(SStatus 0O SControl\n\n300)\n\n0272701\n\natad\n\nSATA\n\nlink\n\n1M}\n\n(SStatus 0 SControl\n\n300)\n\n0317511\n\nataZz\n\nSATA\n\nlink\n\ndown\n\n(SStatus 0 SControl\n\n300)\n\n0337941\n\nR A B\n\n00:\n\nATAPI :\n\nQEMU\n\nDUD-ROM, 2.5+, max UDMA/100\n\n0348421\n\nR A I\n\n00\n\napplying bridge limits\n\n0463791\n\nFR A I\n\n00:\n\nconf igured for UDMA/100\n\n0587101\n\nscsi 2:0:0:0: CD-ROM\n\nQEMU\n\nQEMU DUD-ROM\n\n2.5+ P\n\nRN R\n\n5\n\n[\n\n9.2413231]\n\nsr 2:0:0:0\n\n[sr®] scsi3-mmc drive\n\n4x/4x cd/rw xa/formZ tray\n\n[\n\n9.2787721\n\ncdrom: Uniform CD-ROM driver Revision\n\n3.20\n\x0c&#x27;, &#x27;1\n\nIpm-pol 1\n\n8.6556491\n\natalz\n\nSATA\n\nmaxXx\n\nUDMA~/133\n\nabar\n\nm4036R@Oxf ebdbOOO\n\nOxfebdb180\n\nport\n\nirq\n\n51\n\nIpm-pol 1\n\n8.6626951\n\nata3\n\nSATA\n\nmaxXx\n\nUDMA~133\n\nabar\n\nm4036ROxf ebdbOOO\n\nport\n\nOxfebdb200\n\nirg\n\n51\n\nlpm-pol 1\n\n8.6737071\n\nata4d\n\nSATA\n\nmaXx\n\nUDMA~/133\n\nabar\n\nm4096C0Oxf ebdbOOO\n\nport\n\nOxfebdbZ280\n\nirg\n\n51\n\nIpm-pol 1\n\n8.6757301\n\natab\n\nSATA\n\nmaXx\n\nUDMA~-133\n\nabar\n\nm4036R@Oxf ebdbOOO\n\nOxfebdb300\n\nport\n\nirq\n\n51\n\nIpm-pol 1\n\n8.6810201\n\natab\n\nSATA\n\nmax UDMA~133\n\nabar\n\nm4036R@Oxf ebdbOOO\n\nport\n\nOxfebdb380\n\nirg\n\n51\n\nIpm-pol 1\n\n0036121\n\natal\n\nSATA\n\nlink\n\ndown\n\n(SStatus 0 SControl\n\n3600)\n\n0096251\n\natab\n\nSATA\n\nlink\n\ndown\n\n(SStatus @ SControl\n\n300)\n\n0165141\n\nata3\n\nSATA\n\nlink\n\nSControl 300)\n\nup 1\n\n5 Gbps (SStatus 113\n\n0229381\n\natab\n\nSATA\n\nlink\n\ndown\n\n(SStatus O SControl\n\n300)\n\n0272701\n\nata4d\n\nSATA\n\nlink\n\ndown\n\n(SStatus 0 SControl\n\n300)\n\n0317511\n\natalz\n\nSATA\n\nlink\n\ndown\n\n(SStatus 0 SControl\n\n300)\n\n0337941\n\nata3\n\n.00\n\nATAP T :\n\nQEMU\n\nDUD-ROM, 2.5+,\n\nmax UDMA/1060\n\n0348421\n\nata3\n\n.00:\n\napplying bridge limits\n\n0463791\n\nata3\n\n.00:\n\nconf igured for UDMA-100\n\n0587101\n\nScCS1\n\n2:0:0:0: CD-ROM\n\nQEMU\n\nQEMU DUD-ROM\n\n2.5+ PQ\n\nO ANSI:\n\n5\n\n9.2413231\n\nSr 2:0:0:0:\n\n[sr©®] scsi3—-mmc drive:\n\n4x/4x cd/rw xas/formZ tray\n\n9.2787721\n\ncdrom:\n\nUniform CD-ROM driver Revision:\n\n3.20\n\x0c&#x27;]
[1654.49s] !!! Traceback (most recent call last):
[1654.49s] !!!   File &quot;&lt;string&gt;&quot;, line 78, in &lt;module&gt;
[1654.49s] !!!     target.wait_for_text(&quot;enter passphrase for &quot;)
[1654.49s] !!!
[1654.49s] !!! RequestedAssertionFailed: action timed out after 1125.32 seconds (timeout=900.0)
[1654.49s] cleanup
[1654.50s] kill QemuMachine (pid 141)
target # qemu-system-x86_64: terminating on signal 15 from pid 141 (/nix/store/b27pfnr0b9d0xqjfasrh6nr0lwpfp4zl-python3-3.14.10/bin/python3.14)
target # [2026-11-23T21:33:53Z INFO  virtiofsd] Client disconnected, shutting down
target # [2026-11-23T21:33:53Z INFO  virtiofsd] Client disconnected, shutting down
[1655.23s] (finished: cleanup, in 0.74 seconds)</pre>

nixosTests.installer.clevisBcachefsFallback
<pre>target # [   10.583827] ata6: SATA link down (SStatus 0 SControl 300)
target # [   10.586127] ata4: SATA link down (SStatus 0 SControl 300)
target # [   10.596758] ata3.00: configured for UDMA/100
target # [   10.604599] ata5: SATA link down (SStatus 0 SControl 300)
target # [   10.615570] ata2: SATA link down (SStatus 0 SControl 300)
target # [   10.625425] scsi 2:0:0:0: CD-ROM            QEMU     QEMU DVD-ROM     2.5+ PQ: 0 ANSI: 5
target # [   10.804959] sr 2:0:0:0: [sr0] scsi3-mmc drive: 4x/4x cd/rw xa/form2 tray
target # [   10.843399] cdrom: Uniform CD-ROM driver Revision: 3.20
[1567.49s] target: Last OCR attempt failed. Text was: [&#x27;S\n\nL LI\n\n10.2244821\n\nFyevd\n\nSATA\n\n[\n\nUDMA,133\n\nFITTY\n\nLI A N e\n\nOxfebdb180\n\nirg\n\n3\n\neI\n\nfER T3]\n\nFVEE]\n\nSATA\n\n[\n\nUDMA,133\n\nFITTY\n\nOxf ebdb200\n\nLI A N e\n\nirg\n\n3\n\nIpm-pol 1\n\nfER AT 73]\n\nFyees\n\nSATA\n\n[\n\nUDMA,133\n\nFITTY\n\nLI A N e\n\nR YITI)\n\nirg\n\n3\n\ne TI\n\nP 3)\n\nFve\n\nSATA\n\n[\n\nUDMA,133\n\nFITTY\n\nLI A N e\n\nOxf ebdb300\n\nirg\n\n3\n\nT\n\n16.2337351\n\nFety\n\nSATA\n\n[\n\nUDMA,133\n\nFIT TR CE T TN WY e s\n\nOxf ebdb380\n\nirg\n\n3\n\nT\n\n10\n\nLRl\n\nFyeE]\n\noy\n\nlink up 1.5 Gbps (SStatus 113 SControl 300)\n\n)\n\n5689711\n\natal\n\nSATA\n\nlink down (SStatus © SControl 300)\n\n)\n\n5705401\n\nFyeel\n\n[CERS I\n\nQEMU DUD-ROM, 2.5+, max UDMA/100\n\n)\n\n5716361\n\nFyeEl\n\n©0: applying bridge limits\n\n)\n\ni stvd]\n\natab\n\nSATA link doun (SStatus © SComtrol\n\n300)\n\n)\n\n5861271\n\natad\n\nSATA link doun (SStatus © SComtrol\n\n300)\n\n)\n\nBT\n\nFyeel\n\n00: configured for UDMA/100\n\n)\n\n6045991\n\nPy\n\nSATA link doun (SStatus © SConmtrol\n\n300)\n\n)\n\n6155701\n\nataz\n\nSATA link doun (SStatus © SComtrol\n\n300)\n\ni)\n\n(et\n\nsesi 2:0:0\n\nCD-ROM\n\n[\n\nQEMU DUD-ROM\n\n2.5+ PQ\n\nRSN\n\n5\n\nFERCEELED)\n\nB\n\n[}\n\n[sr0] scsi3-mmc drive:\n\nEo\n\ncdsru xa/formz tray\n\n10.8433991\n\ncdrom:\n\nUniform CD-ROM driver Revision:\n\n3\n\n20\n\x0c&#x27;, &#x27;Ipm-pol 1\n\n10.2244821]\n\nataZz\n\nYNNG\n\nmax\n\nUbDMA-133\n\nFL T8 e\n\nm409600xfebdbOOO® port Oxfebdb180\n\nBl\n\n51\n\nIpm-pol 1\n\n10.2261071]\n\nFR A I\n\nYNNG\n\nmax\n\nuUbMA-133\n\nabar\n\nm4096@0xf ebdbOOO® port OxfebdbZ00\n\nirq\n\n51\n\nIpm-pol 1\n\n10.227825]\n\nata4\n\nYNNG\n\nmax\n\nUDMA-133\n\nFLiT:0 e\n\nm4096@0Oxf ebdbOOO® port OxfebdbZ280\n\nirq\n\n51\n\nIpm-pol 1\n\n10.2300201]\n\natab\n\nYNNG\n\nmax\n\n)]y iV KK\n\nFLiT: 0 g\n\nm409600xfebdbOOO port Oxfebdb300\n\nBl\n\n51\n\nIpm-pol 1\n\n10.2337351\n\natab\n\nYNNG\n\nmaxXx\n\n)]y GV K\n\nabar\n\nm4096@0Oxf ebdbOOO® port Oxfebdb380\n\nirq\n\n=y |\n\nIpm-pol 1\n\n10\n\n5670401\n\nR A B\n\nYNNG\n\nlink up 1.5 Gbps (SStatus 113 SControl 300)\n\n10\n\nS S\n\natal\n\nYNNG\n\nlink down (SStatus 0 SControl 300)\n\n10\n\n5705401\n\nata3\n\n.00: ATAPI:\n\nQEMU DUD-ROM, 2.5+, max UDMA/100\n\n10\n\n5716361\n\nR A B\n\n.00: applying bridge limits\n\n10\n\nLKL YA\n\natab\n\nSATA link down (SStatus O SControl\n\n300)\n\n10\n\n5861271\n\natad\n\nSATA link down (SStatus 0 SControl\n\n300)\n\n10\n\n5367581\n\nR A B\n\n.00: configured for UDMA/100\n\n10\n\n6045991\n\nFR A )\n\nSATA link down (SStatus O SControl\n\n300)\n\n10\n\n6155701\n\nataZz\n\nSATA link down (SStatus 0O SControl\n\n300)\n\n10\n\n6254251\n\nscsi 2:0:0:0: CD-ROM\n\nQEMU\n\nQEMU DUD-ROM\n\n2.5+ P\n\nO] N\n\n5\n\n10.8049591]\n\nsr 2:0:0:0:\n\n[sr®] scsi3-mmc drive:\n\n4x/4x%\n\ncd/rw xa/formZ tray\n\n10.8433991\n\ncdrom: Uniform CD-ROM driver Revision:\n\nK\n\n20\n\x0c&#x27;, &#x27;1\n\nIpm-pol 1\n\n10.2244821]\n\natalz\n\nSATA\n\nmax UDMA~/133\n\nabar\n\nm4036R@Oxf ebdbOOO\n\nport Oxtfebdbl180\n\nirq\n\n51\n\nIpm-pol 1\n\n10.2261071]\n\nata3\n\nSATA\n\nmax UDMA~-133\n\nabar\n\nm4036ROxf ebdbOOO\n\nport Oxfebdbl00\n\nirg\n\n51\n\nlpm-pol 1\n\n10.2278251\n\nata4d\n\nSATA\n\nmax UDMA/133\n\nabar\n\nm4096C0Oxf ebdbOOO\n\nport Oxfebdbl80\n\nirg\n\n51\n\nIpm-pol 1\n\n10.2300201]\n\natab\n\nSATA\n\nmax UDMA~/133\n\nabar\n\nm4036R@Oxf ebdbOOO\n\nport Oxfebdb300\n\nirq\n\n51\n\nIpm-pol 1\n\n10.2337351\n\natab\n\nSATA\n\nmax UDMA~133\n\nabar\n\nm4036R@Oxf ebdbOOO\n\nport Oxfebdb380\n\nirg\n\n51\n\nIpm-pol 1\n\n10\n\n5670401\n\nata3\n\nSATA\n\nlink up 1.5 Gbps (SStatus 113 SControl 300)\n\n10\n\n5689711\n\natal\n\nSATA\n\nlink down\n\n(SStatus @ SControl 30600)\n\n10\n\n5705401\n\nata3\n\n.00: ATAPI:\n\nmax UDMA/100\n\nQEMU DUD-ROM, 2.5+,\n\n10\n\n5716361\n\nata3\n\n.00\n\napplying bridge limits\n\n10\n\n5838271\n\natab\n\nSATA link down\n\n(SStatus 0 SControl\n\n300)\n\n10\n\n5861271\n\nata4d\n\nSATA link down\n\n(SStatus 0 SControl\n\n300)\n\n10\n\n5967581\n\nata3\n\n.00\n\nconf igured for UDMA/100\n\n10\n\n6045991\n\natab\n\nSATA link down\n\n(SStatus 0@ SControl\n\n300)\n\n10\n\n6155701\n\natalz\n\nSATA link down\n\n(SStatus 8 SControl\n\n300)\n\n10\n\n6254251\n\nScCS1\n\n2:0:0:0: CD-ROM\n\nQEMU\n\nQEMU DUD-ROM\n\n2.5+ PQ\n\nO\n\nANS T :\n\n5\n\n10.8049591\n\nSr 2:0:0:0:\n\n[sr©®] scsi3—-mmc drive:\n\n4x/4%\n\ncd/rw xas/formZ tray\n\n10.8433991\n\ncdrom:\n\nUniform CD-ROM driver Revision:\n\n3\n\n20\n\x0c&#x27;]
[1567.50s] !!! Traceback (most recent call last):
[1567.50s] !!!   File &quot;&lt;string&gt;&quot;, line 177, in &lt;module&gt;
[1567.50s] !!!     target.wait_for_text(&quot;enter passphrase for&quot;)
[1567.50s] !!!
[1567.50s] !!! RequestedAssertionFailed: action timed out after 906.80 seconds (timeout=900.0)
[1567.50s] cleanup
[1567.50s] kill QemuMachine (pid 360)
target # qemu-system-x86_64: terminating on signal 15 from pid 360 (/nix/store/b27pfnr0b9d0xqjfasrh6nr0lwpfp4zl-python3-3.14.10/bin/python3.14)
target # [2026-11-23T22:09:06Z INFO  virtiofsd] Client disconnected, shutting down
target # [2026-11-23T22:09:06Z INFO  virtiofsd] Client disconnected, shutting down
[1567.60s] (finished: cleanup, in 0.10 seconds)</pre>

nixosTests.installer.clevisBcachefs
<pre>    ^
  File &quot;/nix/store/l8z8810cqn0f0kjg3nxxk8wsia1cfkc0-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 495, in systemctl
    return self.execute(self._systemctl_command(q, user))
           ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/l8z8810cqn0f0kjg3nxxk8wsia1cfkc0-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 994, in execute
    return self._execute(
           ~~~~~~~~~~~~~^
        command=command,
        ^^^^^^^^^^^^^^^^
    ...&lt;2 lines&gt;...
        timeout=as_timedelta(timeout) if timeout is not None else None,
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File &quot;/nix/store/l8z8810cqn0f0kjg3nxxk8wsia1cfkc0-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 1283, in _execute
    self.connect()
    ~~~~~~~~~~~~^^
  File &quot;/nix/store/l8z8810cqn0f0kjg3nxxk8wsia1cfkc0-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 1444, in connect
    raise RuntimeError(&quot;Shell did not start in time&quot;)
RuntimeError: Shell did not start in time</pre>

nixosTests.installer.clevisLuksAskpassFallback
<pre>    ^
  File &quot;/nix/store/cqf3q503bdc9arwfi4m9rb34p9d8w057-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 495, in systemctl
    return self.execute(self._systemctl_command(q, user))
           ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/cqf3q503bdc9arwfi4m9rb34p9d8w057-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 994, in execute
    return self._execute(
           ~~~~~~~~~~~~~^
        command=command,
        ^^^^^^^^^^^^^^^^
    ...&lt;2 lines&gt;...
        timeout=as_timedelta(timeout) if timeout is not None else None,
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File &quot;/nix/store/cqf3q503bdc9arwfi4m9rb34p9d8w057-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 1283, in _execute
    self.connect()
    ~~~~~~~~~~~~^^
  File &quot;/nix/store/cqf3q503bdc9arwfi4m9rb34p9d8w057-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 1444, in connect
    raise RuntimeError(&quot;Shell did not start in time&quot;)
RuntimeError: Shell did not start in time</pre>

nixosTests.installer.fullDiskEncryption
<pre>target # Slot 0 opened
[843.31s] target: (finished: sending keys &#x27;supersecret\n&#x27;, in 2.41 seconds)
[843.31s] target: waiting for unit multi-user.target
[843.31s] target: waiting for the VM to finish booting
[843.31s] target: Guest shell says: b&#x27;\x1b[2J\x1b[001;001H\x1b[=3h\x1b[2J\x1b[001;001H\x1b[2J\x1b[001;001H\x1b[8;042;160t\x1b[2J\x1b[001;001H\x1b[2J\x1b[001;001H\x1b[8;056;240t\x1b[2J\x1b[001;001H\x1b[2J\x1b[001;001H\x1b[8;042;160t\x1b[2J\x1b[001;001H\x1b[2J\x1b[001;001H\x1b[8;056;240t\x1b[2J\x1b[001;001HBdsDxe: loading Boot0002 &quot;UEFI Misc Device&quot; from PciRoot(0x0)/Pci(0x4,0x0)\r\nBdsDxe: starting Boot0002 &quot;UEFI Misc Device&quot; from PciRoot(0x0)/Pci(0x4,0x0)\r\nEnter passphrase for hd0,gpt2 (1c9a58ca-f7aa-4801-8cb8-daa118885362): \n\rAttempting to decrypt master key...\n\rSlot 0 opened\n\r&#x27;
target # GNU GRUB  version 2.14
target #
target # +----------------------------------------------------------------------------+||||||||||||||||||||||||+----------------------------------------------------------------------------+     Use the ^ and v keys to select which entry is highlighted.
target #       Press enter to boot the selected OS, `e&#x27; to edit the commands
target #       before booting or `c&#x27; for a command-line.                            *NixOS                                                                       NixOS - All configurations                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             The highlighted entry will be executed automatically in 5s.                    The highlighted entry will be executed automatically in 4s.                    The highlighted entry will be executed automatically in 3s.                    The highlighted entry will be executed automatically in 2s.                    The highlighted entry will be executed automatically in 1s.                    The highlighted entry will be executed automatically in 0s.                   Booting `NixOS&#x27;
target #
[3600.02s] timeout reached; test terminating...
[3600.05s] kill QemuMachine (pid 328)
target # qemu-system-x86_64: terminating on signal 15 from pid 328 (/nix/store/b27pfnr0b9d0xqjfasrh6nr0lwpfp4zl-python3-3.14.10/bin/python3.14)
target # [2026-11-23T22:06:17Z INFO  virtiofsd] Client disconnected, shutting down
target # [2026-11-23T22:06:17Z INFO  virtiofsd] Client disconnected, shutting down
[3600.12s] cleanup
[3600.12s] kill QemuMachine (pid 328)
[3600.41s] (finished: cleanup, in 0.29 seconds)
Terminated                 /nix/store/lssdsdf5k28nczxwrnm1z3rjlb672slx-nixos-test-driver-installer-fullDiskEncryption/bin/nixos-test-driver -o $out</pre>

nixosTests.installer.luksroot-format2
<pre>target # [    4.768323] ata4: SATA link down (SStatus 0 SControl 300)
target # [    4.775316] ata5: SATA link down (SStatus 0 SControl 300)
target # [    4.778429] ata1: SATA link down (SStatus 0 SControl 300)
target # [    4.780153] ata6: SATA link down (SStatus 0 SControl 300)
target # [    4.782439] ata3.00: ATAPI: QEMU DVD-ROM, 2.5+, max UDMA/100
target # [    4.783967] ata3.00: applying bridge limits
target # [    4.786947] ata3.00: configured for UDMA/100
target # [    4.791066] scsi 2:0:0:0: CD-ROM            QEMU     QEMU DVD-ROM     2.5+ PQ: 0 ANSI: 5
target # [    4.845747] usbcore: registered new interface driver usbhid
target # [    4.850674] usbhid: USB HID core driver
target # [    4.878370] input: QEMU QEMU USB Tablet as /devices/pci0000:00/0000:00:1d.7/usb2/2-1/2-1:1.0/0003:0627:0001.0001/input/input2
target # [    4.883686] hid-generic 0003:0627:0001.0001: input,hidraw0: USB HID v0.01 Mouse [QEMU QEMU USB Tablet] on usb-0000:00:1d.7-1/input0
target # [    4.976363] sr 2:0:0:0: [sr0] scsi3-mmc drive: 4x/4x cd/rw xa/form2 tray
target # [    5.012606] cdrom: Uniform CD-ROM driver Revision: 3.20
[3600.02s] timeout reached; test terminating...
[3600.07s] kill QemuMachine (pid 244)
target # qemu-system-x86_64: terminating on signal 15 from pid 244 (/nix/store/b27pfnr0b9d0xqjfasrh6nr0lwpfp4zl-python3-3.14.10/bin/python3.14)
target # [2026-11-23T22:06:17Z INFO  virtiofsd] Client disconnected, shutting down
target # [2026-11-23T22:06:17Z INFO  virtiofsd] Client disconnected, shutting down
Terminated                 /nix/store/hvyjqcydj9yc33snj0xp64sz0lgd76qd-nixos-test-driver-installer-luksroot-format2/bin/nixos-test-driver -o $out</pre>

nixosTests.installer.simpleUefiSystemdBoot
<pre>[598.46s] target: Guest shell says: b&#x27;\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80&#x27;
[599.45s] target: Guest shell says: b&#x27;\x1b[024;001H\x1b[1m\x1b[37m\x1b[40m\x1b[0m\x1b[37m\x1b[40m                                                                          Boot in 3s.     &#x27;
[599.46s] target: Guest shell says: b&#x27;                                                                     \x1b[023;060H\x1b[1m\x1b[37m\x1b[40m\x1b[0m\x1b[37m\x1b[40m\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80&#x27;
[599.46s] target: Guest shell says: b&#x27;\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80&#x27;
[600.47s] target: Guest shell says: b&#x27;\x1b[024;001H\x1b[1m\x1b[37m\x1b[40m\x1b[0m\x1b[37m\x1b[40m                                                                          Boot in 2s.     &#x27;
[600.48s] target: Guest shell says: b&#x27;                                                                     \x1b[023;060H\x1b[1m\x1b[37m\x1b[40m\x1b[0m\x1b[37m\x1b[40m\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80&#x27;
[600.48s] target: Guest shell says: b&#x27;\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80&#x27;
[601.48s] target: Guest shell says: b&#x27;\x1b[024;001H\x1b[1m\x1b[37m\x1b[40m\x1b[0m\x1b[37m\x1b[40m                                                                          Boot in 1s.     &#x27;
[601.48s] target: Guest shell says: b&#x27;                                                                     &#x27;
[601.49s] target: Guest shell says: b&#x27;\x1b[023;060H\x1b[1m\x1b[37m\x1b[40m\x1b[0m\x1b[37m\x1b[40m\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80&#x27;
[601.50s] target: Guest shell says: b&#x27;\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80\xe2\x94\x80&#x27;
[602.51s] target: Guest shell says: b&#x27;\x1b[1m\x1b[37m\x1b[40m\x1b[0m\x1b[37m\x1b[40m\x1b[2J\x1b[001;001H&#x27;
[3600.00s] timeout reached; test terminating...
[3600.00s] kill QemuMachine (pid 254)
target #                 NixOS                   Reboot Into Firmware Interface                                                                             Boot in 5s.                                                                          ──────────────────────────────────────────                                                                          Boot in 4s.                                                                          ──────────────────────────────────────────                                                                          Boot in 3s.                                                                          ──────────────────────────────────────────                                                                          Boot in 2s.                                                                          ──────────────────────────────────────────                                                                          Boot in 1s.                                                                          ──────────────────────────────────────────qemu-system-x86_64: terminating on signal 15 from pid 254 (/nix/store/b27pfnr0b9d0xqjfasrh6nr0lwpfp4zl-python3-3.14.10/bin/python3.14)
[3600.01s] cleanup
target # [2026-11-23T22:46:14Z INFO  virtiofsd] Client disconnected, shutting down
[3600.01s] kill QemuMachine (pid 254)
target # [2026-11-23T22:46:14Z INFO  virtiofsd] Client disconnected, shutting down
Terminated                 /nix/store/mwdsb757y14hbajb4sljwgf89af5n7a2-nixos-test-driver-installer-simpleUefiSystemdBoot/bin/nixos-test-driver -o $out</pre>
