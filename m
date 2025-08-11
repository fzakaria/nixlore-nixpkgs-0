From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: standardize descriptions according to style guide
Date: Mon, 11 Aug 2025 07:00:16 +0000
Message-ID: <430180.rc2265848492@nixpkgs.nixlore.dev>
In-Reply-To: <430180.patch.a4e756ed03b1@nixpkgs.nixlore.dev>
References: <430180@nixpkgs.nixlore.dev> <430180.patch.a4e756ed03b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430180#discussion_r2265848492
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/janestreet/0.12.nix b/pkgs/development/ocaml-modules/janestreet/0.12.nix
> @@ -309,14 +309,14 @@ with self;
>    ppx_pipebang = janePackage {
>      pname = "ppx_pipebang";
>      hash = "1p4pdpl8h2bblbhpn5nk17ri4rxpz0aih0gffg3cl1186irkj0xj";
> -    meta.description = "A ppx rewriter that inlines reverse application operators `|>` and `|!`";
> +    meta.description = "Ppx rewriter that inlines reverse application operators `|>` and `|!`";

```suggestion
    meta.description = "PPX rewriter that inlines reverse application operators `|>` and `|!`";
```
