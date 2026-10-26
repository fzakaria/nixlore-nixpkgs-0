From: "ninelore" <ninelore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel/common-config: CONFIG_USB_ONBOARD_DEV must match CONFIG_USB
Date: Mon, 26 Oct 2026 06:25:40 +0000
Message-ID: <572630.c6409685766@nixpkgs.nixlore.dev>
In-Reply-To: <572630@nixpkgs.nixlore.dev>
References: <572630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572630#issuecomment-6409685766
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[   45.406478] sd 0:0:0:0: [sda] Read Capacity(16) failed: Result: hostbyte=0x07 driverbyte=DRIVER_OK
[   45.415761] sd 0:0:0:0: [sda] Sense Key : 0xb [current] 
[   45.421287] sd 0:0:0:0: [sda] ASC=0x0 ASCQ=0x0 
[   93.621647] sd 0:0:0:0: [sda] Read Capacity(10) failed: Result: hostbyte=0x07 driverbyte=DRIVER_OK
[   93.630932] sd 0:0:0:0: [sda] Sense Key : 0xb [current] 
[   93.636427] sd 0:0:0:0: [sda] ASC=0x0 ASCQ=0x0 
[  123.895228] sd 0:0:0:0: [sda] tag#20 uas_eh_abort_handler 0 uas-tag 1 inflight: CMD IN 
[  123.903496] sd 0:0:0:0: [sda] tag#20 CDB: opcode=0x28 28 00 00 00 00 00 00 00 01 00
[  123.935791] scsi host0: uas_eh_device_reset_handler start
[  124.011811] usb 2-1.3: reset SuperSpeed USB device number 3 using xhci-hcd
[  124.440116] scsi host0: uas_eh_device_reset_handler success
[  124.463494] sd 0:0:0:0: [sda] 0 512-byte logical blocks: (0 B/0 B)
[  124.469895] sd 0:0:0:0: [sda] 0-byte physical blocks
[  124.476697] sd 0:0:0:0: [sda] Write Protect is off
[  124.481666] sd 0:0:0:0: [sda] Mode Sense: 37 00 00 08
[  124.490093] sd 0:0:0:0: [sda] Write cache: enabled, read cache: enabled, doesn't support DPO or FUA
[  124.552242] sd 0:0:0:0: [sda] Preferred minimum I/O size 512 bytes not a multiple of physical block size (0 bytes)
[  124.562911] sd 0:0:0:0: [sda] Optimal transfer size 33553920 bytes not a multiple of physical block size (0 bytes)
[  124.587876] sd 0:0:0:0: [sda] Attached SCSI disk
```

shows up as a 0B disk however
