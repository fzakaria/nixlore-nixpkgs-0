From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ubase: Init at 0.20
Date: Thu, 16 Oct 2025 04:54:42 +0000
Message-ID: <451932.rc2434569870@nixpkgs.nixlore.dev>
In-Reply-To: <451932.patch.c22b76d76024@nixpkgs.nixlore.dev>
References: <451932@nixpkgs.nixlore.dev> <451932.patch.c22b76d76024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451932#discussion_r2434569870
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -2075,6 +2073,8 @@ let
>  
>          tuntap = callPackage ../development/ocaml-modules/tuntap { };
>  
> +        ubase = callPackage ../development/ocaml-modules/ubase { };
> +
>          twt = callPackage ../development/ocaml-modules/twt { };

Please keep this list sorted in alphabetical order.
