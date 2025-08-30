From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/vim: fix instructions on vim-plugins-updater update
Date: Sat, 30 Aug 2025 22:59:25 +0000
Message-ID: <438307.rc2312142705@nixpkgs.nixlore.dev>
In-Reply-To: <438307.patch.a116c18dd87b@nixpkgs.nixlore.dev>
References: <438307@nixpkgs.nixlore.dev> <438307.patch.a116c18dd87b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438307#discussion_r2312142705
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/vim.section.md b/doc/languages-frameworks/vim.section.md
> @@ -186,12 +186,17 @@ Alternatively, set the number of processes to a lower count to avoid rate-limiti
> [...]
> -nix-shell -p vimPluginsUpdater --run 'vim-plugins-updater update "nvim-treesitter" "LazyVim"'
> +nix-shell -p vimPluginsUpdater --run 'vim-plugins-updater update "nvim-treesitter" "LazyVim" "mini.nvim" "mini-nvim"'
>  ```
>  
> +The updater script accepts plugin arguments in different formats:
> +
> +- `"mini.nvim"` := The GitHub repository name, the raw plugin name, or the alias defined in `vim-plugin-names`.
> +- `"mini-nvim"` := The normalized plugin name, which matches the attribute name generated in `generated.nix`

What's `:=`?
