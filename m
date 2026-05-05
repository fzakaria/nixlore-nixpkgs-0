From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nordic-nvim: 0-unstable-2024-06-16 -> 0.2.0
Date: Tue, 05 May 2026 16:56:05 +0000
Message-ID: <516919.rc3190183650@nixpkgs.nixlore.dev>
In-Reply-To: <516919.patch.c0419bde3817@nixpkgs.nixlore.dev>
References: <516919@nixpkgs.nixlore.dev> <516919.patch.c0419bde3817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516919#discussion_r3190183650
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
> @@ -852,6 +852,7 @@ https://github.com/nvimtools/none-ls.nvim/,,
>  https://github.com/nordtheme/vim/,,nord-vim
>  https://github.com/shaunsingh/nord.nvim/,,
>  https://github.com/andersevenrud/nordic.nvim/,,

```suggestion
https://github.com/alexvzyl/nordic.nvim/,,
```

After that, please revert changes to `generated.nix` and just run updater on one plugin:
```sh
git reset --hard HEAD~1
# apply suggestion above
nix-build -A vimPluginsUpdater
./result/bin/vim-plugins-updater update nordic-nvim
```
