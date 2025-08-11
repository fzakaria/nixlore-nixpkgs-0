From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: standardize descriptions according to style guide
Date: Mon, 11 Aug 2025 07:02:32 +0000
Message-ID: <430180.rc2265852209@nixpkgs.nixlore.dev>
In-Reply-To: <430180.patch.a4e756ed03b1@nixpkgs.nixlore.dev>
References: <430180@nixpkgs.nixlore.dev> <430180.patch.a4e756ed03b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430180#discussion_r2265852209
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/janestreet/0.16.nix b/pkgs/development/ocaml-modules/janestreet/0.16.nix
> @@ -1150,7 +1150,7 @@ with self;
>    ppx_hash = janePackage {
>      pname = "ppx_hash";
>      hash = "sha256-ZmdW+q7fak8iG42jRQgZ6chmjHHwrDSy9wg7pq/6zwk=";
> -    meta.description = "A ppx rewriter that generates hash functions from type expressions and definitions";
> +    meta.description = "Ppx rewriter that generates hash functions from type expressions and definitions";

```suggestion
    meta.description = "PPX rewriter that generates hash functions from type expressions and definitions";
```
