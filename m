From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.pyxdg: migrate to pyproject, enable __structuredAttrs, use finalAttrs, enable tests, adopt
Date: Sat, 13 Jun 2026 17:06:17 +0000
Message-ID: <529901.rc3408296561@nixpkgs.nixlore.dev>
In-Reply-To: <529901.patch.6e4274b2d5a8@nixpkgs.nixlore.dev>
References: <529901@nixpkgs.nixlore.dev> <529901.patch.6e4274b2d5a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529901#discussion_r3408296561
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyxdg/default.nix b/pkgs/development/python-modules/pyxdg/default.nix
> @@ -2,30 +2,70 @@
> [...]
> +      name = "python314-ast.diff";
> +      url = "https://gitlab.freedesktop.org/xdg/pyxdg/-/commit/9291d419017263c922869d79ac1fe8d423e5f929.diff";
> +      sha256 = "sha256-sFChDLwBvJWkZES7mZszVChmwCuc9+oAi9fMUcwF298=";
> +    })
> +    (fetchpatch2 {
> +      name = "python315-ast.diff";
> +      url = "https://gitlab.freedesktop.org/xdg/pyxdg/-/commit/63033ac306aa26d32e1439417e59ae8f8a4c9820.diff";
> +      sha256 = "sha256-dK+d8DSCM9N9wzJHJssVkFElqutLkmBQvT1dg3v17MY=";

```suggestion
      hash = "sha256-dK+d8DSCM9N9wzJHJssVkFElqutLkmBQvT1dg3v17MY=";
```
