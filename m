From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aic8800: init at 4.0+git20250410.b99ca8b6-2
Date: Fri, 16 Jan 2026 06:50:16 +0000
Message-ID: <443520.c3758446412@nixpkgs.nixlore.dev>
In-Reply-To: <443520@nixpkgs.nixlore.dev>
References: <443520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443520#issuecomment-3758446412
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@magicquark Which distro are you using about 「a working implementation on this board that builds the driver from the patched source provided by Radxa's repository」 and I guess is Radxa OS or other things rather than Nixos.

NixOS needs a patch for firmware loading which is https://github.com/deepin-community/aic8800/commit/3a80ff1d5bd3995d97e3daf906422975e047976c . I have only fixed the USB part but not the SDIO part because of the lack of hardware.

I will ask Radxa for a hardware with SDIO AIC8800 soon for test and fix it.

> rwnx_load_firmware :firmware path = /lib/firmware/aic8800D80/fw_patch_table_8800d80_u02.bin

This line in the log points out the deepin unpatched wrongly way to load the firmware.

---

@prusnak That's also one of the answers about your question, with a more detailed explanation.
