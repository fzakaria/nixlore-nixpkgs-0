From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: standardize descriptions according to style guide
Date: Thu, 07 Aug 2025 09:00:42 +0000
Message-ID: <430180.rc2259628614@nixpkgs.nixlore.dev>
In-Reply-To: <430180.patch.a4e756ed03b1@nixpkgs.nixlore.dev>
References: <430180@nixpkgs.nixlore.dev> <430180.patch.a4e756ed03b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430180#discussion_r2259628614
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/janestreet/0.12.nix b/pkgs/development/ocaml-modules/janestreet/0.12.nix
> @@ -140,7 +140,7 @@ with self;
>    ppx_hash = janePackage {
>      pname = "ppx_hash";
>      hash = "1dfsfvhiyp1mnf24mr93svpdn432kla0y7x631lssacxxp2sadbg";
> -    meta.description = "A ppx rewriter that generates hash functions from type expressions and definitions";
> +    meta.description = "Ppx rewriter that generates hash functions from type expressions and definitions";

The `ppx` in these descriptions seems to be this one: https://ocaml.org/docs/metaprogramming

Upstream seems to call it PPX, so let's do this for all of these (there are more in this and the other similar files) as well?

```suggestion
    meta.description = "PPX rewriter that generates hash functions from type expressions and definitions";
```
