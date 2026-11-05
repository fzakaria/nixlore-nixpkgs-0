From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bcachefs: run bcachefs-mount-generator in the initrd
Date: Thu, 05 Nov 2026 18:06:37 +0000
Message-ID: <578221.r5789669697@nixpkgs.nixlore.dev>
In-Reply-To: <578221@nixpkgs.nixlore.dev>
References: <578221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578221#pullrequestreview-5789669697
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This is making the tests fail with timeout.
```
arget # [    3.409249] sr 2:0:0:0: [sr0] scsi3-mmc drive: 4x/4x cd/rw xa/form2 tray
target # [    3.438507] cdrom: Uniform CD-ROM driver Revision: 3.20
target: Last OCR attempt failed. Text was: ['1226611\n\n[\n\nProduct: QEMU USB Tablet\n\nfezveeal\n\nST\n\nManufacturer:\n\n[l\n\nfrraes]\n\nST\n\nFETsI ey\n\n28754-0000:00:1d.7-1\n\n1436291\n\nP\n\nraw HID events driver (C) Jiri Kosina\n\n3307541\n\natad\n\nEd\n\nst\n\ndown\n\n(SStatus\n\n© SControl\n\n300)\n\n3322641\n\nB\n\nFd\n\nJEtY\n\nFry\n\nT\n\nRt\n\n300)\n\n3334951\n\natal\n\nFd\n\nJEtY\n\nFry\n\nT\n\nRt\n\n300)\n\n3345751\n\ne\n\nFd\n\nJEtY\n\nFry\n\nT\n\nRt\n\n300)\n\n3357511\n\ne\n\nFd\n\nJEtY\n\nFrey\n\ne\n\nER\n\n300)\n\n3369601\n\nPyl\n\nSATA\n\nJEtY\n\nup 1\n\nER T T T ek\n\nSControl 300)\n\n3382471\n\nPyeEl\n\n[CERS I\n\n[Tl\n\nDUD-ROM, 2.5+, max UDMA,100\n\n3393391\n\nPyeEl\n\n00\n\napplying bridge limits\n\n3403721\n\nFyeEl\n\n00: configured for UDMA/100\n\n3418321\n\nsesi 2:0:0:0: CD-ROM\n\nQEMU\n\nQEMU DUD-ROM\n\n2.5+ PQ\n\nRN\n\nB\n\n3\n\n3.3711291\n\nusbcore: registered new interface driver usbhid\n\n3.3735171\n\nYT\n\nUSB HID core driver\n\n3\n\n3.3883231\n\ninput: QEMU QEMU USB Tablet as /devices/pci0000:00,0000:00:1d.7/u\n\nS\n\n.0/0003 : 0627 :0001.0001/input, input2\n\n3\n\n3.3902481 hid-generic ©003:0627:0001.0001\n\ninput,hidrawd: USB HID v©.01 Mou\n\nse [QEMU QEMU USB Tablet] on usb-@00(\n\n1d.7-1/input®\n\n3\n\n3.4092491 sr 2:\n\nI}\n\n[sr@] scsi3-mmc drive: 4x/4x cd/rw xa/form2 tray\n\n3\n\n3.4385071 cdrom:\n\nUniform CD-ROM driver Revision:\n\n3.20\n\x0c', '1226611\n\nusb 1-1:\n\nProduct: (EMU USB Tablet\n\n1242821\n\nusb 1-1:\n\nManufacturer:\n\nQEMU\n\n1252121\n\nusb 1-1:\n\nSerialNumber:\n\n28754-0000:00:1d4.7-1\n\n1436291\n\nhid:\n\nraw HID events driver (C) Jiri Kosina\n\n3307541\n\nata4\n\nYNNG\n\nB8]\n\n1M}\n\n(SStatus\n\nORI kA gl\n\n300)\n\n3322641\n\natab\n\nYNNG\n\nlink\n\ndown\n\n(SStatus\n\nO SControl\n\n300)\n\n3334951\n\natal\n\nYNNG\n\nlink\n\ndown\n\n(SStatus\n\n® SControl\n\n300)\n\n3345751\n\natab\n\nYNNG\n\nlink\n\ndown\n\n(SStatus\n\nO SControl\n\n300)\n\n3357511\n\nataZ\n\nYNNG\n\nlink\n\ndown\n\n(SStatus\n\nORI k8 gl\n\n300)\n\n3363601\n\nata3\n\nSATA\n\nlink\n\nup 1\n\n5 Gbps (SStatus 113\n\nSControl 300)\n\n3382471\n\nR A B\n\n.00: ATAPI:\n\nQEMU\n\nDUD-ROM, 2.5+, max UDMA/100\n\n3393391\n\nFR A I\n\n.00: applying bridge limits\n\n3403721\n\nata3\n\n.00: configured for UDMA/100\n\n3418321\n\nscsi 2:0:0:0: CD-ROM\n\nQEMU\n\nQEMU DUD-ROM\n\n2.5+ P\n\nO ANSI:\n\nS5\n\n|\n\n3.371129]\n\nusbcore: registered new interface driver usbhid\n\n|\n\n3.3735171\n\nusbhid: USB HID core driver\n\n|\n\n3.3883231\n\ninput: QEMU QEMU USB Tablet as /devices/pci0G000:00/0000:00:1d.7/u\n\nsb1/1-1/1-1:1.0,0003:0627:0001.0001/input/inputl\n\n[\n\n3.390248]1 hid-generic 0003:0627:0001.0001:\n\ninput,hidraw®: USB HID v0.01 Mou\n\nse [QEMU QEMU USB Tablet] on usb-0000:00:1d.7-1/inputO\n\n[\n\n3.409243] sr 2:0:0:0:\n\n[sr0O] scsi3-mmc drive: 4x/4x cd/rw xa/formZ tray\n\n[\n\n3.438507]1 cdrom: Uniform CD-ROM driver Revision:\n\n3.20\n\x0c', '1226611\n\nusb\n\n1-1:\n\nProduct:\n\nQEMU USB Tablet\n\n1242821\n\nusb\n\n1-1:\n\nManufacturer:\n\nQEMU\n\n1252121\n\nusb\n\n1-1:\n\nSerialNumber:\n\n28754-0000:00:1d.7-1\n\n1436291\n\nhid\n\nraw HID events driver (C) Jiri\n\nKosina\n\n3307541\n\nata4d\n\nSATA\n\nlink\n\ndown\n\n(SStatus\n\n0 SControl\n\n300)\n\n3322641\n\natab\n\nSATA\n\nlink\n\ndown\n\n(SStatus\n\n8 SControl\n\n300)\n\n3334951\n\natal\n\nSATA\n\nlink\n\ndown\n\n(SStatus\n\n8 SControl\n\n360)\n\n3345751\n\natab\n\nSATA\n\nIink\n\ndown\n\n(SStatus\n\n0 SControl\n\n300)\n\n3357511\n\nata’z\n\nSATA\n\nlink\n\ndown\n\n(SStatus\n\n0 SControl\n\n300)\n\n3369601\n\nata3\n\nSATA\n\nlink\n\nSControl 300)\n\nup 1\n\n5 Gbps (SStatus 113\n\n3382471\n\nata3\n\n.00\n\nATAPI :\n\nQEMU\n\nDUD-ROM, 2.5+,\n\nmax UDMA/1060\n\n3393391\n\nata3\n\n.00:\n\napplying bridge limits\n\n3403721\n\nata3\n\n.00\n\nconf igured for UDMA/1060\n\n3418321\n\nsScs1\n\n2:0:0:0: CD-ROM\n\nQEMU\n\nQEMU DUD-ROM\n\n2.5+ PQ\n\n0 ANSI:\n\n5\n\n[\n\n3.3711291\n\nusbcore:\n\nregistered new interface driver usbhid\n\n[\n\n3.3735171 usbhid:\n\nUSB HID core driver\n\n[\n\n3.3883231\n\ninput:\n\nQEMU QEMU USB Tablet as s/devices/pci0000:00,/0000:00:1d.7/u\n\nsb1/1-1/1-1:1.0,0003:0627:0001.0001/input/inputl\n\n[\n\n3.3902481 hid-generic 0003:0627:0001.0001:\n\ninput,hidraw®: USB HID v0.01 Mou\n\nse [QEMU QEMU USB Tablet] on usb-0000:00:1d.7-1/input®\n\n[\n\n3.403249]1 sr 2:0:0:0:\n\n[sr®] scsi3—-mmc drive:\n\n4x/4x cd/rw xasformZ tray\n\n[\n\n3.4385071 cdrom:\n\nUniform CD-ROM driver Revision:\n\n3.20\n\x0c']
!!! Traceback (most recent call last):
!!!   File "<string>", line 78, in <module>
!!!     target.wait_for_text("enter passphrase for ")
!!! 
!!! RequestedAssertionFailed: action timed out after 904.59 seconds (timeout=900.0)
```
Blocked until we have a fix.
