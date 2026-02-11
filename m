From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/neovim: update treesitter section
Date: Wed, 11 Feb 2026 16:01:37 +0000
Message-ID: <489421.rc2794107190@nixpkgs.nixlore.dev>
In-Reply-To: <489421.patch.5ad3a9556252@nixpkgs.nixlore.dev>
References: <489421@nixpkgs.nixlore.dev> <489421.patch.5ad3a9556252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489421#discussion_r2794107190
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/neovim.section.md b/doc/languages-frameworks/neovim.section.md
> @@ -124,10 +124,36 @@ To update these packages, you should use the lua updater rather than vim's.
> [...]
> +
> +- You can use tree-sitter features **without** installing `nvim-treesitter`.
> +- You only need `nvim-treesitter` if you want its custom indentation implementation.
> +- Plugins that depend on grammars can reference them directly.
> +
> +##### Treesitter setup using `nvim-treesitter` {#neovim-plugin-nvim-treesitter}
> +
> +> [!TIP]

This is not a valid syntax. The only time it is in the docs is an entry about `yarn2nix` and `mkYarnPackages`

https://nixos.org/manual/nixpkgs/unstable/#javascript-yarn2nix
https://github.com/NixOS/nixpkgs/blob/8605a9be3795437e3717dab6c542d2d571369e70/doc/languages-frameworks/javascript.section.md?plain=1#L642-L642

The proper way to do this is

https://github.com/NixOS/nixpkgs/blob/8605a9be3795437e3717dab6c542d2d571369e70/doc/languages-frameworks/maven.section.md?plain=1#L58-L60
