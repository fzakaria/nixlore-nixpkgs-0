From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] colibri2: init at 0.6
Date: Thu, 30 Jul 2026 08:33:57 +0000
Message-ID: <535648.rc3681222125@nixpkgs.nixlore.dev>
In-Reply-To: <535648.patch.bff4c7a9a9bd@nixpkgs.nixlore.dev>
References: <535648@nixpkgs.nixlore.dev> <535648.patch.bff4c7a9a9bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535648#discussion_r3681222125
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -1494,6 +1494,8 @@ let
>  
>          ocaml_expat = callPackage ../development/ocaml-modules/expat { };
>  
> +        ocaml-flint = callPackage ../development/ocaml-modules/flint { };

The path should match the `pname`: `flint`.
