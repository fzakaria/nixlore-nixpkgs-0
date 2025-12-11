From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marvin: add dependencies
Date: Thu, 11 Dec 2025 22:49:19 +0000
Message-ID: <469825.rc2612314437@nixpkgs.nixlore.dev>
In-Reply-To: <469825.patch.e9d9355154cb@nixpkgs.nixlore.dev>
References: <469825@nixpkgs.nixlore.dev> <469825.patch.e9d9355154cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469825#discussion_r2612314437
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/marvin/package.nix b/pkgs/by-name/ma/marvin/package.nix
> @@ -26,6 +29,16 @@ stdenv.mkDerivation rec {
> [...]
> +  buildInputs = [
> +    freetype
> +    fontconfig
> +    xorg.libXi
> +    xorg.libX11
> +    xorg.libXext
> +    xorg.libXtst
> +    xorg.libXrender

Can you import them directly (without the `xorg` prefix)? Thanks!
