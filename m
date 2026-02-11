From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/neovim: update treesitter section
Date: Wed, 11 Feb 2026 16:58:24 +0000
Message-ID: <489421.rc2794417431@nixpkgs.nixlore.dev>
In-Reply-To: <489421.patch.5ad3a9556252@nixpkgs.nixlore.dev>
References: <489421@nixpkgs.nixlore.dev> <489421.patch.5ad3a9556252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489421#discussion_r2794417431
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/neovim.section.md b/doc/languages-frameworks/neovim.section.md
> @@ -124,10 +124,36 @@ To update these packages, you should use the lua updater rather than vim's.
> [...]
> -poorly on NixOS.  Instead, to install the `nvim-treesitter` plugins with a set
> -of precompiled grammars, you can use the `nvim-treesitter.withPlugins` function:
> +[Treesitter](https://tree-sitter.github.io/) provides syntax parsing for Neovim, enabling features like:
> +
> +- Advanced syntax highlighting
> +- Code folding
> +- Indentation
> +- ...and more

It doesn't look good in the result file, I'd avoid lists here

https://github.com/user-attachments/assets/d2220cb0-85ce-4a60-9ee7-23d5d2340845
```suggestion
[Treesitter](https://tree-sitter.github.io/) provides syntax parsing for Neovim, enabling features like: Advanced syntax highlighting, Code folding, Indentation and more
```
