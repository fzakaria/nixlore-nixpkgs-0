From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.odep: add (0.2.2)
Date: Thu, 11 Jun 2026 13:32:07 +0000
Message-ID: <525689.rc3396291245@nixpkgs.nixlore.dev>
In-Reply-To: <525689@nixpkgs.nixlore.dev>
References: <525689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525689#discussion_r3396291245
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -1617,6 +1617,8 @@ let
>  
>          odds = callPackage ../development/ocaml-modules/odds { };
>  
> +        odep = callPackage ../development/ocaml-modules/odep { };

Does this package really belong to `ocamlPackages`? I’d recommend to move its description to `pkgs/by-name/od/odep`.
