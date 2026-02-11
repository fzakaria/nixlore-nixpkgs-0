From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/neovim: update treesitter section
Date: Wed, 11 Feb 2026 19:50:34 +0000
Message-ID: <489421.rc2795183494@nixpkgs.nixlore.dev>
In-Reply-To: <489421.patch.5ad3a9556252@nixpkgs.nixlore.dev>
References: <489421@nixpkgs.nixlore.dev> <489421.patch.5ad3a9556252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489421#discussion_r2795183494
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/neovim.section.md b/doc/languages-frameworks/neovim.section.md
> @@ -148,6 +174,122 @@ of precompiled grammars, you can use the `nvim-treesitter.withPlugins` function:
> [...]
> +      nvim-treesitter-parsers.nix
> +    ];
> +  };
> +}
> +```
> +
> +::: {.caution}
> +`nvim-treesitter-legacy` exists for the purpose of easing transition and will be removed in the future.

I think we can commit and write `removed in  26.11` ?
