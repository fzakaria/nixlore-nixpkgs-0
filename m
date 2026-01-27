From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.cmdliner: 1.1.0 -> 2.1.0
Date: Tue, 27 Jan 2026 19:07:20 +0000
Message-ID: <484414.rc2733444112@nixpkgs.nixlore.dev>
In-Reply-To: <484414.patch.747ef1389111@nixpkgs.nixlore.dev>
References: <484414@nixpkgs.nixlore.dev> <484414.patch.747ef1389111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484414#discussion_r2733444112
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/cmdliner/1_0.nix b/pkgs/development/ocaml-modules/cmdliner/1_0.nix
> @@ -31,7 +33,10 @@ stdenv.mkDerivation rec {
>      description = "OCaml module for the declarative definition of command line interfaces";
>      license = lib.licenses.isc;
>      inherit (ocaml.meta) platforms;
> -    maintainers = [ lib.maintainers.vbgl ];
> +    maintainers = with lib.maintainers; [
> +      vbgl
> +      eureka-cpu
> +    ];

Please move `meta.maintainers` changes to dedicated commits.
