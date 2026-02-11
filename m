From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/neovim: update treesitter section
Date: Wed, 11 Feb 2026 21:47:58 +0000
Message-ID: <489421.rc2795690475@nixpkgs.nixlore.dev>
In-Reply-To: <489421.rc2794417431@nixpkgs.nixlore.dev>
References: <489421@nixpkgs.nixlore.dev> <489421.rc2794417431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489421#discussion_r2795690475
X-GitHub-Login: mrcjkb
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

I've inlined the tree-sitter features list, but I don't think the other lists need to be indented as it would be inconsistent with existing lists on this page.

Various things look a bit off in the result file (for example, the `::: {.important}` block has a white background with white text). I wouldn't see those as a blocker for this PR - that's a different issue (if it affects the nixpkgs manual that gets published).
