From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] various: migrate to by-name
Date: Sat, 13 Jun 2026 12:10:21 +0000
Message-ID: <529333.rc3407933936@nixpkgs.nixlore.dev>
In-Reply-To: <529333.patch.dae9680cc0f3@nixpkgs.nixlore.dev>
References: <529333@nixpkgs.nixlore.dev> <529333.patch.dae9680cc0f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529333#discussion_r3407933936
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/satallax/package.nix b/pkgs/by-name/sa/satallax/package.nix
> @@ -2,14 +2,18 @@
> [...]
>    eprover,
>    makeWrapper,
>    coq,
>  }:
> -stdenv.mkDerivation rec {
> +
> +let
> +  inherit (ocaml-ng.ocamlPackages_4_14) ocaml;

Ditto
