From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] various: migrate to by-name
Date: Sat, 13 Jun 2026 12:08:53 +0000
Message-ID: <529333.rc3407932509@nixpkgs.nixlore.dev>
In-Reply-To: <529333.patch.092b433c333b@nixpkgs.nixlore.dev>
References: <529333@nixpkgs.nixlore.dev> <529333.patch.092b433c333b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529333#discussion_r3407932509
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/statverif/package.nix b/pkgs/by-name/st/statverif/package.nix
> @@ -2,28 +2,31 @@
> [...]
>    fetchurl,
> -  ocaml,
> +  ocaml-ng,
>  }:
>  
> -stdenv.mkDerivation rec {
> +let
> +  ocaml = ocaml-ng.ocamlPackages_4_14_unsafe_string.ocaml;

Ditto
