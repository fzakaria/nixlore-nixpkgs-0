From: "pseudocc" <pseudocc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ipu7: init
Date: Mon, 12 Jan 2026 08:42:22 +0000
Message-ID: <479283.c3737425101@nixpkgs.nixlore.dev>
In-Reply-To: <479283@nixpkgs.nixlore.dev>
References: <479283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479283#issuecomment-3737425101
X-GitHub-Login: pseudocc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Verified on Lunar Lake ipu7x, sensor: ov08x40.

[8086:645d][17aa:233a]
```
00:05.0 0480: 8086:645d (rev 04)
        Subsystem: 17aa:233a
        Flags: bus master, fast devsel, latency 0, IRQ 202, IOMMU group 1
        Memory at 204e000000 (64-bit, non-prefetchable) [size=32M]
        Memory at 2051d80000 (64-bit, non-prefetchable) [size=4K]
        Capabilities: [80] Power Management version 3
        Capabilities: [90] Vendor Specific Information: Intel <unknown>
        Capabilities: [d0] MSI: Enable+ Count=1/1 Maskable+ 64bit+
        Capabilities: [40] Express Root Complex Integrated Endpoint, IntMsgNum 0
        Capabilities: [100] Address Translation Service (ATS)
        Kernel driver in use: intel-ipu7
        Kernel modules: intel_ipu7
```
