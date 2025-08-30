From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/vim: fix instructions on vim-plugins-updater update
Date: Sat, 30 Aug 2025 22:59:42 +0000
Message-ID: <438307.rc2312142783@nixpkgs.nixlore.dev>
In-Reply-To: <438307.patch.a116c18dd87b@nixpkgs.nixlore.dev>
References: <438307@nixpkgs.nixlore.dev> <438307.patch.a116c18dd87b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438307#discussion_r2312142783
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/vim.section.md b/doc/languages-frameworks/vim.section.md
> @@ -186,12 +186,17 @@ Alternatively, set the number of processes to a lower count to avoid rate-limiti
> [...]
>  ```
>  
> -If you want to update only certain plugins, you can specify them after the `update` command. Note that you must use the same plugin names as the `pkgs/applications/editors/vim/plugins/vim-plugin-names` file.
> +To update only specific plugins, list them after the `update` command:
>  
>  ```sh
> -nix-shell -p vimPluginsUpdater --run 'vim-plugins-updater update "nvim-treesitter" "LazyVim"'
> +nix-shell -p vimPluginsUpdater --run 'vim-plugins-updater update "nvim-treesitter" "LazyVim" "mini.nvim" "mini-nvim"'

`LazyVim` is probably not needed anymore
