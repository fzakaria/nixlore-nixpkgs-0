From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.luma-core: init at 2.5.1
Date: Sun, 03 Aug 2025 09:09:41 +0000
Message-ID: <430477.rc2249838530@nixpkgs.nixlore.dev>
In-Reply-To: <430477.patch.8b9255a3e085@nixpkgs.nixlore.dev>
References: <430477@nixpkgs.nixlore.dev> <430477.patch.8b9255a3e085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430477#discussion_r2249838530
X-GitHub-Login: acid-bong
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

You need to organize those as `optional-dependencies`: https://github.com/rm-hull/luma.core/blob/66011d8245d6d82f7a3ca062f73fe285220ebafa/setup.cfg#L44

see https://nixos.org/manual/nixpkgs/stable/#python-optional-dependencies
