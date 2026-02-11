From: "Halbaroth" <Halbaroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alt-ergo-free: 2.4.3 and ocamlPackages.ocplib-simplex: 0.4.1
Date: Wed, 11 Feb 2026 12:02:57 +0000
Message-ID: <488760.rc2792903106@nixpkgs.nixlore.dev>
In-Reply-To: <488760.rc2789200611@nixpkgs.nixlore.dev>
References: <488760@nixpkgs.nixlore.dev> <488760.rc2789200611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488760#discussion_r2792903106
X-GitHub-Login: Halbaroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ocplib-simplex/0_4.nix b/pkgs/development/ocaml-modules/ocplib-simplex/0_4.nix
> @@ -0,0 +1,44 @@
> [...]
> +    mv $out/lib/${finalAttrs.pname} $out/lib/ocaml/${ocaml.version}/site-lib
> +  '';
> +
> +  meta = {
> +    description = "OCaml library implementing a simplex algorithm, in a functional style, for solving systems of linear inequalities";
> +    homepage = "https://github.com/OCamlPro/ocplib-simplex";
> +    license = lib.licenses.lgpl21Only;
> +    maintainers = with lib.maintainers; [ vbgl ];

Same here.
