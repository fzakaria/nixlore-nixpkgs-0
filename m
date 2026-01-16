From: "chrjabs" <chrjabs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cadical: 2.2.0 -> 3.0.0
Date: Fri, 16 Jan 2026 20:34:51 +0000
Message-ID: <480637.rc2699890439@nixpkgs.nixlore.dev>
In-Reply-To: <480637.rc2698917849@nixpkgs.nixlore.dev>
References: <480637@nixpkgs.nixlore.dev> <480637.rc2698917849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480637#discussion_r2699890439
X-GitHub-Login: chrjabs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13094,6 +13094,10 @@ with pkgs;
>      ocaml = ocaml-ng.ocamlPackages_4_14_unsafe_string.ocaml;
>    };
>  
> +  stp = callPackage ../by-name/st/stp/package.nix {
> +    cadical_2 = cadical.override { version = "2.2.1"; };

I'll have a look at that in the next couple of days. So if I create a separate `cadical_2/package.nix`, that should be fully independent of the other package?
