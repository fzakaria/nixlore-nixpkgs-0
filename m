From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.lsp-tree-sitter: 0.0.18 -> 0.1.1
Date: Sun, 09 Nov 2025 17:47:48 +0000
Message-ID: <459340.rc2508217921@nixpkgs.nixlore.dev>
In-Reply-To: <459340.rc2508154054@nixpkgs.nixlore.dev>
References: <459340@nixpkgs.nixlore.dev> <459340.rc2508154054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459340#discussion_r2508217921
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-lsp/default.nix b/pkgs/development/python-modules/pytest-lsp/default.nix
> @@ -3,28 +3,28 @@
> [...]
>  
>    build-system = [
>      hatchling
>    ];
>  
>    dependencies = [
> -    pygls
> +    pygls_2

in `pytest-lsp.src` the `pyproject.toml` file includes `packaging`, and from some reason our ecosystem doesn't detect that and it builds just fine. I'd like to understand why, and similarly understand the same case we had with `cattrs` and `pydantic` in `jedi-language-server`.
