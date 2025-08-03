From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.luma-core: init at 2.5.1
Date: Sun, 03 Aug 2025 09:38:08 +0000
Message-ID: <430477.rc2249901685@nixpkgs.nixlore.dev>
In-Reply-To: <430477.rc2249838530@nixpkgs.nixlore.dev>
References: <430477@nixpkgs.nixlore.dev> <430477.rc2249838530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430477#discussion_r2249901685
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/luma-core/default.nix b/pkgs/development/python-modules/luma-core/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  dependencies = [
> +    pillow
> +    smbus2
> +    pyftdi
> +    cbor2
> +    rpi-gpio
> +    spidev

I never used this, so I am not sure that I understood the docs perfectly. But my package looks very similar to dask one so it should be almost fine.
