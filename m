From: "redianthus" <redianthus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alt-ergo-free: 2.4.3 and ocamlPackages.ocplib-simplex: 0.4.1
Date: Mon, 09 Feb 2026 17:49:35 +0000
Message-ID: <488760.rc2783813032@nixpkgs.nixlore.dev>
In-Reply-To: <488760.patch.d520389055d3@nixpkgs.nixlore.dev>
References: <488760@nixpkgs.nixlore.dev> <488760.patch.d520389055d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488760#discussion_r2783813032
X-GitHub-Login: redianthus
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
> +    homepage = "https://github.com/OCamlPro-Iguernlala/ocplib-simplex";
> +    license = lib.licenses.lgpl21Only;
> +    maintainers = [ lib.maintainers.vbgl ];

```suggestion
    maintainers = with lib.maintainers; [ vbgl ];
```
