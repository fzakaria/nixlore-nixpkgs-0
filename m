From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] safe-chain: init at 1.5.25
Date: Wed, 14 Oct 2026 03:29:38 +0000
Message-ID: <573150.rc4266468792@nixpkgs.nixlore.dev>
In-Reply-To: <573150.patch.ef9a1669a189@nixpkgs.nixlore.dev>
References: <573150@nixpkgs.nixlore.dev> <573150.patch.ef9a1669a189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573150#discussion_r4266468792
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/safe-chain/package.nix b/pkgs/by-name/sa/safe-chain/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  lib,
> +}:
> +buildNpmPackage (finalAttrs: {
> +  pname = "safe-chain";
> +  version = "1.5.25";
> +
> +  dontNpmBuild = true;
> +  npmDepsHash = "sha256-LjuQ31NYepEZBS8PNSEDmRpNMSB+gYM/DbZHDjCBw3s=";

move this part to after `postPatch`.
