From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minefair: init at 1.5.0
Date: Tue, 19 Aug 2025 17:05:29 +0000
Message-ID: <435044.rc2285845822@nixpkgs.nixlore.dev>
In-Reply-To: <435044.patch.47fd2277580b@nixpkgs.nixlore.dev>
References: <435044@nixpkgs.nixlore.dev> <435044.patch.47fd2277580b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435044#discussion_r2285845822
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/minefair/package.nix b/pkgs/by-name/mi/minefair/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +    repo = finalAttrs.pname;
> +    rev = finalAttrs.version;
> +    hash = "sha256-r2gsP5AbGzpxh9QNmnqgjD2dPFiK0T+CayqCA50a2YU=";
> +  };
> +  cargoHash = "sha256-m7G3CjwoQn1uQ9bdRwEUphWN7aosh3IqkyOF42UYcoU=";
> +
> +  meta = {
> +    description = "A fair and infinite implementation of Minesweeper";

```suggestion
    description = "Fair and infinite implementation of Minesweeper";
```
Not start with the definite or an indefinite article.
