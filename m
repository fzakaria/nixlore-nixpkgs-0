From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vigra: miscelaneous dependency and install path improvement
Date: Thu, 23 Jul 2026 13:36:22 +0000
Message-ID: <543907.rc3638522698@nixpkgs.nixlore.dev>
In-Reply-To: <543907.patch.d5d66ed201f2@nixpkgs.nixlore.dev>
References: <543907@nixpkgs.nixlore.dev> <543907.patch.d5d66ed201f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543907#discussion_r3638522698
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vigra/package.nix b/pkgs/by-name/vi/vigra/package.nix
> @@ -12,18 +13,18 @@
> [...]
> -let
> -  python = python3.withPackages (py: with py; [ numpy ]);
> -in
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "vigra";
>    version = "1.12.3";
>  
> +  outputs = [ "out" ];

Why? that is the default
