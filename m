From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter-textobjects: 0-unstable-2025-10-31 -> 0-unstable-2025-12-27
Date: Wed, 31 Dec 2025 14:38:01 +0000
Message-ID: <475611.rc2655489965@nixpkgs.nixlore.dev>
In-Reply-To: <475611.patch.94617c5739d5@nixpkgs.nixlore.dev>
References: <475611@nixpkgs.nixlore.dev> <475611.patch.94617c5739d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475611#discussion_r2655489965
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
> @@ -928,7 +928,7 @@ https://github.com/theHamsta/nvim-treesitter-pairs/,HEAD,
>  https://github.com/eddiebergman/nvim-treesitter-pyfold/,,
>  https://github.com/nvim-treesitter/nvim-treesitter-refactor/,,
>  https://github.com/PaterJason/nvim-treesitter-sexp/,HEAD,
> -https://github.com/nvim-treesitter/nvim-treesitter-textobjects/,,
> +https://github.com/nvim-treesitter/nvim-treesitter-textobjects/,main,

Can you do `vim-plugins-updater add 'https://github.com/nvim-treesitter/nvim-treesitter-textobjects as nvim-treesitter-textobjects-legacy'` please?
