From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alt-ergo-free: 2.4.3 and ocamlPackages.ocplib-simplex: 0.4.1
Date: Wed, 11 Feb 2026 05:28:00 +0000
Message-ID: <488760.rc2791478197@nixpkgs.nixlore.dev>
In-Reply-To: <488760.patch.d520389055d3@nixpkgs.nixlore.dev>
References: <488760@nixpkgs.nixlore.dev> <488760.patch.d520389055d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488760#discussion_r2791478197
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -1561,7 +1563,9 @@ let
>  
>          ocplib-endian = callPackage ../development/ocaml-modules/ocplib-endian { };
>  
> -        ocplib-simplex = callPackage ../development/ocaml-modules/ocplib-simplex { };
> +        ocplib-simplex = callPackage ../development/ocaml-modules/ocplib-simplex/0_5.nix { };

Please keep the latest unpinned version in file `default.nix`, so that the name stays consistent when this library is updated.
