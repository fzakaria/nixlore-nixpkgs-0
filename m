From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] guile: Clean up derivations, make a generic guile builder
Date: Mon, 06 Oct 2025 16:48:30 +0000
Message-ID: <447898.rc2407414691@nixpkgs.nixlore.dev>
In-Reply-To: <447898@nixpkgs.nixlore.dev>
References: <447898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447898#discussion_r2407414691
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/guile/2.2/default.nix b/pkgs/development/interpreters/guile/2.2/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  buildGuile,
> +}:
> +
> +buildGuile {
> +  version = "2.2.7";
> +  srcHash = "sha256-RLTF+74lfM3r6hhCAhLJs+kMPIalSSDYVUA5/GdpoAc=";
> +
> +  patches = lib.optional stdenv.hostPlatform.isDarwin (fetchpatch {

Would be nice to make this unconditional
