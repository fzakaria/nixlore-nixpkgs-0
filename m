From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: standardize descriptions according to style guide
Date: Mon, 11 Aug 2025 07:03:43 +0000
Message-ID: <430180.rc2265854096@nixpkgs.nixlore.dev>
In-Reply-To: <430180.patch.a4e756ed03b1@nixpkgs.nixlore.dev>
References: <430180@nixpkgs.nixlore.dev> <430180.patch.a4e756ed03b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430180#discussion_r2265854096
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/janestreet/0.17.nix b/pkgs/development/ocaml-modules/janestreet/0.17.nix
> @@ -1413,21 +1413,21 @@ with self;
>    ppx_pattern_bind = janePackage {
>      pname = "ppx_pattern_bind";
>      hash = "sha256-IVDvFU9ERB2YFJOgP/glYcO4KhEH5VdQ7wCCfreboqA=";
> -    meta.description = "A ppx for writing fast incremental bind nodes in a pattern match";
> +    meta.description = "Ppx for writing fast incremental bind nodes in a pattern match";

```suggestion
    meta.description = "PPX for writing fast incremental bind nodes in a pattern match";
```
