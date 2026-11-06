From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages.ppx_windtrap: init at 0.1.0; ocamlPackages.{matrix,mosaic,toffee}: init at 0.1.0; ocamlPackages.k7: init at 0.9.0; ocamlPackages.{console,console-eio}: init at 0.9.0
Date: Fri, 06 Nov 2026 12:02:02 +0000
Message-ID: <583240.rc4492185133@nixpkgs.nixlore.dev>
In-Reply-To: <583240.patch.d0fc6f28c1cb@nixpkgs.nixlore.dev>
References: <583240@nixpkgs.nixlore.dev> <583240.patch.d0fc6f28c1cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583240#discussion_r4492185133
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -2165,6 +2177,8 @@ let
>          timedesc-tzdb = callPackage ../development/ocaml-modules/timedesc/tzdb.nix { };
>          timedesc-tzlocal = callPackage ../development/ocaml-modules/timedesc/tzlocal.nix { };
>  
> +        toffee = callPackage ../development/ocaml-modules/mosaic/toffee.nix { };
> +
>          tiny_httpd = callPackage ../development/ocaml-modules/tiny_httpd { };

May this list be kept sorted in alphabetical order? Thanks.
