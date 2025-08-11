From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: standardize descriptions according to style guide
Date: Mon, 11 Aug 2025 07:04:04 +0000
Message-ID: <430180.rc2265854700@nixpkgs.nixlore.dev>
In-Reply-To: <430180.patch.a4e756ed03b1@nixpkgs.nixlore.dev>
References: <430180@nixpkgs.nixlore.dev> <430180.patch.a4e756ed03b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430180#discussion_r2265854700
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/janestreet/0.17.nix b/pkgs/development/ocaml-modules/janestreet/0.17.nix
> @@ -1481,7 +1481,7 @@ with self;
>    ppx_sexp_value = janePackage {
>      pname = "ppx_sexp_value";
>      hash = "sha256-f96DLNFI+s3TKsOj01i6xUoM9L+qRgAXbbepNis397I=";
> -    meta.description = "A ppx rewriter that simplifies building s-expressions from ocaml values";
> +    meta.description = "Ppx rewriter that simplifies building s-expressions from ocaml values";

```suggestion
    meta.description = "PPX rewriter that simplifies building s-expressions from ocaml values";
```
