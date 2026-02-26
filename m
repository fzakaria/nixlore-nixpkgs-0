From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ubootRaspberryPiAarch64: init
Date: Thu, 26 Feb 2026 19:00:01 +0000
Message-ID: <493816.c3968588714@nixpkgs.nixlore.dev>
In-Reply-To: <493816@nixpkgs.nixlore.dev>
References: <493816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493816#issuecomment-3968588714
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Cryolitia per the doc, `rpi_arm64_defconfig` supports [many RPi boards](https://docs.u-boot.org/en/latest/board/broadcom/raspberrypi.html). Knowing that, can't we replace `ubootRaspberryPi3_64bit` and `ubootRaspberryPi4_64bit` with the new `ubootRaspberryPiAarch64`?
> 

I prefer to remove all the rpi uboot, like we're removing all rpi kernel in nixpkgs.
