From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml-ng: drop ocaml <=4.08
Date: Mon, 13 Oct 2025 20:48:13 +0000
Message-ID: <427222.rc2427304358@nixpkgs.nixlore.dev>
In-Reply-To: <427222.patch.36c4abcd839d@nixpkgs.nixlore.dev>
References: <427222@nixpkgs.nixlore.dev> <427222.patch.36c4abcd839d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427222#discussion_r2427304358
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -2214,55 +2214,23 @@ in
> [...]
>    inherit mkOcamlPackages;
>  
> -  ocamlPackages_4_00_1 = mkOcamlPackages (
> -    callPackage ../development/compilers/ocaml/4.00.1.nix {
> -      stdenv = pkgs.gcc13Stdenv;
> -    }
> -  );
> +  ocamlPackages_4_00_1 = throw "ocamlPackages_4_00_1 has been removed. Please use a newer version of OCaml.";

Shouldn’t these be gated by `config.allowAliases`?
