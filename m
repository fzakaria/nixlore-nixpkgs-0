From: "marijanp" <marijanp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ppx_deriving_variant_string: init at 1.0.1
Date: Sat, 13 Dec 2025 13:21:04 +0000
Message-ID: <470411.rc2616304216@nixpkgs.nixlore.dev>
In-Reply-To: <470411.rc2616292972@nixpkgs.nixlore.dev>
References: <470411@nixpkgs.nixlore.dev> <470411.rc2616292972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470411#discussion_r2616304216
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ppx_deriving_variant_string/default.nix b/pkgs/development/ocaml-modules/ppx_deriving_variant_string/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  doCheck = true;
> +  checkInputs = [
> +    ounit
> +  ];
> +
> +  meta = {
> +    homepage = "https://github.com/ahrefs/ppx_deriving_variant_show";

Oops, fixed it
