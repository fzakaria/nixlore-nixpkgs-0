From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add melange-json-native 2.0.0
Date: Tue, 22 Jul 2025 15:53:12 +0000
Message-ID: <427482.rc2223029476@nixpkgs.nixlore.dev>
In-Reply-To: <427482.patch.09d44b510baf@nixpkgs.nixlore.dev>
References: <427482@nixpkgs.nixlore.dev> <427482.patch.09d44b510baf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427482#discussion_r2223029476
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/melange-json/default.nix b/pkgs/development/ocaml-modules/melange-json/default.nix
> @@ -27,6 +27,9 @@ buildDunePackage rec {
>      description = "Compositional JSON encode/decode library and PPX for Melange and OCaml";
>      homepage = "https://github.com/melange-community/melange-json";
>      license = lib.licenses.lgpl3;
> -    maintainers = [ lib.maintainers.GirardR1006 ];
> +    maintainers = [
> +      lib.maintainers.GirardR1006
> +      lib.maintainers.vog

This moment better get its own commit, as in `ocamlPackages.melange-json: add vog to maintainers`
