From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.frama-c-lreplay: init at 0.1.1
Date: Thu, 18 Dec 2025 15:25:51 +0000
Message-ID: <471626.rc2631537536@nixpkgs.nixlore.dev>
In-Reply-To: <471626.patch.6a1123122559@nixpkgs.nixlore.dev>
References: <471626@nixpkgs.nixlore.dev> <471626.patch.6a1123122559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471626#discussion_r2631537536
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -653,6 +653,8 @@ let
>  
>          frama-c-lannotate = callPackage ../development/ocaml-modules/frama-c-lannotate { };
>  
> +        frama-c-lreplay = callPackage ../development/ocaml-modules/frama-c-lreplay { };

Please pick an attribute name and a path that match the `pname` of your library (and the name used by programmers to refer to it).
