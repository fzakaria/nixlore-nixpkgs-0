From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ppx_deriving_variant_string: init at 1.0.1
Date: Mon, 15 Dec 2025 12:26:34 +0000
Message-ID: <470411.rc2619203527@nixpkgs.nixlore.dev>
In-Reply-To: <470411.rc2619188244@nixpkgs.nixlore.dev>
References: <470411@nixpkgs.nixlore.dev> <470411.rc2619188244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470411#discussion_r2619203527
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ppx_deriving_variant_string/default.nix b/pkgs/development/ocaml-modules/ppx_deriving_variant_string/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  ounit2,
> +}:
> +
> +buildDunePackage (finalAttrs: {
> +  pname = "ppx_deriving_variant_string";
> +  version = "1.0.1";
> +
> +  src = fetchurl {

`fetchurl` is perfectly fine here.
