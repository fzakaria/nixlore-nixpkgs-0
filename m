From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.lsprotocol: 2023.0.1 -> 2025.0.0
Date: Mon, 05 Jan 2026 22:14:22 +0000
Message-ID: <477297.rc2662952014@nixpkgs.nixlore.dev>
In-Reply-To: <477297.patch.706d864defbc@nixpkgs.nixlore.dev>
References: <477297@nixpkgs.nixlore.dev> <477297.patch.706d864defbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477297#discussion_r2662952014
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -13494,13 +13492,9 @@ self: super: with self; {
>  
>    pygls = pygls_1;
>  
> -  pygls_1 = callPackage ../development/python-modules/pygls/1.nix {
> -    lsprotocol = lsprotocol_2023;
> -  };
> +  pygls_1 = callPackage ../development/python-modules/pygls/1.nix { };

afaict `pygls_1` is the same pattern and will never build with the 2025 lsprotocol. That should probably be cleaned up the same way.
