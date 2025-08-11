From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: standardize descriptions according to style guide
Date: Mon, 11 Aug 2025 07:00:08 +0000
Message-ID: <430180.rc2265848269@nixpkgs.nixlore.dev>
In-Reply-To: <430180.patch.a4e756ed03b1@nixpkgs.nixlore.dev>
References: <430180@nixpkgs.nixlore.dev> <430180.patch.a4e756ed03b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430180#discussion_r2265848269
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/janestreet/0.12.nix b/pkgs/development/ocaml-modules/janestreet/0.12.nix
> @@ -178,7 +178,7 @@ with self;
>    ppx_sexp_message = janePackage {
>      pname = "ppx_sexp_message";
>      hash = "0yskd6v48jc6wa0nhg685kylh1n9qb6b7d1wglr9wnhl9sw990mc";
> -    meta.description = "A ppx rewriter for easy construction of s-expressions";
> +    meta.description = "Ppx rewriter for easy construction of s-expressions";

Seems like you didn't get all of the PPX instances.

```suggestion
    meta.description = "PPX rewriter for easy construction of s-expressions";
```
