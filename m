From: "fkokosinski" <fkokosinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ubootRaspberryPiAarch64: init
Date: Sat, 07 Mar 2026 11:46:47 +0000
Message-ID: <493816.c4016314502@nixpkgs.nixlore.dev>
In-Reply-To: <493816@nixpkgs.nixlore.dev>
References: <493816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493816#issuecomment-4016314502
X-GitHub-Login: fkokosinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I simply find it odd to remove the kernel from the vendors

RPi boards seem to be supported in the upstream kernel, though:
* bcm2711 (rpi4) dts: https://github.com/torvalds/linux/blob/master/arch/arm64/boot/dts/broadcom/bcm2711-rpi-4-b.dts 
* bcm2712 (rpi5) dts: https://github.com/torvalds/linux/blob/master/arch/arm64/boot/dts/broadcom/bcm2712-d-rpi-5-b.dts

So we're not necessarily relying on the vendor kernel fork here.
