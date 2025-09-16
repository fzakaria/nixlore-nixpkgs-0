From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aic8800: init at 4.0+git20250410.b99ca8b6-2
Date: Tue, 16 Sep 2025 19:29:21 +0000
Message-ID: <443520.rc2353452386@nixpkgs.nixlore.dev>
In-Reply-To: <443520.rc2353340025@nixpkgs.nixlore.dev>
References: <443520@nixpkgs.nixlore.dev> <443520.rc2353340025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443520#discussion_r2353452386
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/aic8800/default.nix b/pkgs/os-specific/linux/aic8800/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +  buildPhase = ''
> +    runHook preInstall
> +
> +    make $makeFlags M="$PWD"/src/PCIE/driver_fw/driver/aic8800/aic8800_fdrv
> +    make $makeFlags M="$PWD"/src/SDIO/driver_fw/driver/aic8800
> +    make $makeFlags M="$PWD"/src/USB/driver_fw/drivers/aic8800
> +    make $makeFlags M="$PWD"/src/USB/driver_fw/drivers/aic_btusb

aha, faster a lot
