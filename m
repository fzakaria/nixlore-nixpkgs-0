From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: standardize descriptions according to style guide
Date: Mon, 11 Aug 2025 07:02:58 +0000
Message-ID: <430180.rc2265852904@nixpkgs.nixlore.dev>
In-Reply-To: <430180.patch.a4e756ed03b1@nixpkgs.nixlore.dev>
References: <430180@nixpkgs.nixlore.dev> <430180.patch.a4e756ed03b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430180#discussion_r2265852904
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/janestreet/0.16.nix b/pkgs/development/ocaml-modules/janestreet/0.16.nix
> @@ -1322,7 +1322,7 @@ with self;
>    ppx_sexp_value = janePackage {
>      pname = "ppx_sexp_value";
>      hash = "sha256-LsP+deeFYxB38xXw7LLB3gOMGZiUOFRYklGVY7DMmvE=";
> -    meta.description = "A ppx rewriter that simplifies building s-expressions from ocaml values";
> +    meta.description = "Ppx rewriter that simplifies building s-expressions from ocaml values";

```suggestion
    meta.description = "PPX rewriter that simplifies building s-expressions from ocaml values";
```
