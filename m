From: "danberdev" <danberdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hp-unified-linux-driver: init at 1.00.39.12_00.15
Date: Wed, 17 Dec 2025 15:16:13 +0000
Message-ID: <468537.rc2627473012@nixpkgs.nixlore.dev>
In-Reply-To: <468537.rc2617043881@nixpkgs.nixlore.dev>
References: <468537@nixpkgs.nixlore.dev> <468537.rc2617043881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468537#discussion_r2627473012
X-GitHub-Login: danberdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hp/hp-unified-linux-driver/package.nix b/pkgs/by-name/hp/hp-unified-linux-driver/package.nix
> @@ -0,0 +1,158 @@
> [...]
> +
> +  unpacked = stdenv.mkDerivation (finalAttrs: {
> +    inherit version;
> +    pname = "hp-unified-linux-driver-unpacked";
> +
> +    src = fetchurl {
> +      url = "https://ftp.hp.com/pub/softlib/software13/printers/MFP170/uld-hp_V${version}.tar.gz";
> +      sha256 = "cebb9b7b6125e7406634bb9c2a98b01477d1e11d66c7c90474669de9927bc91d";

Fixed, thanks!
