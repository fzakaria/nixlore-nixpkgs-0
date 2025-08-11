From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: standardize descriptions according to style guide
Date: Mon, 11 Aug 2025 07:01:02 +0000
Message-ID: <430180.rc2265849809@nixpkgs.nixlore.dev>
In-Reply-To: <430180.patch.a4e756ed03b1@nixpkgs.nixlore.dev>
References: <430180@nixpkgs.nixlore.dev> <430180.patch.a4e756ed03b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430180#discussion_r2265849809
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/janestreet/0.14.nix b/pkgs/development/ocaml-modules/janestreet/0.14.nix
> @@ -793,7 +793,7 @@ with self;
>      pname = "ppx_sexp_value";
>      hash = "1d1c92pyypqkd9473d59j0sfppxvcxggbc62w8bkqnbxrdmvirn9";
>      minimalOCamlVersion = "4.04.2";
> -    meta.description = "A ppx rewriter that simplifies building s-expressions from ocaml values";
> +    meta.description = "Ppx rewriter that simplifies building s-expressions from ocaml values";

```suggestion
    meta.description = "PPX rewriter that simplifies building s-expressions from ocaml values";
```
