From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: master -> main update
Date: Wed, 24 Dec 2025 07:02:47 +0000
Message-ID: <470883.rc2644969084@nixpkgs.nixlore.dev>
In-Reply-To: <470883.patch.71f1b82b973b@nixpkgs.nixlore.dev>
References: <470883@nixpkgs.nixlore.dev> <470883.patch.71f1b82b973b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470883#discussion_r2644969084
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/nvim-treesitter-parsers/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/nvim-treesitter-parsers/default.nix
> @@ -2,4 +2,4 @@
>    lib,
>    vimPlugins,
>  }:
> -lib.recurseIntoAttrs vimPlugins.nvim-treesitter.grammarPlugins
> +lib.recurseIntoAttrs vimPlugins.nvim-treesitter.parsers

[`grammarPlugins`](https://github.com/NixOS/nixpkgs/blob/edd5b38be54d222c74caf60810cf9f47598183a6/pkgs/applications/editors/neovim/utils.nix#L216-L277) != `parsers`. This should break configs
