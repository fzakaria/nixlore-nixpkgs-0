From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins.{better-diagnostic-virtual-text,garbage-day-nvim,runner-nvim}: init
Date: Tue, 07 Apr 2026 16:07:59 +0000
Message-ID: <507562.rc3046332795@nixpkgs.nixlore.dev>
In-Reply-To: <507562.rc3045190966@nixpkgs.nixlore.dev>
References: <507562@nixpkgs.nixlore.dev> <507562.rc3045190966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507562#discussion_r3046332795
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
> @@ -442,6 +443,7 @@ https://github.com/monkoose/fzf-hoogle.vim/,HEAD,
>  https://github.com/gfanto/fzf-lsp.nvim/,,
>  https://github.com/junegunn/fzf.vim/,,
>  https://github.com/NTBBloodbath/galaxyline.nvim/,,
> +https://github.com/Zeioth/garbage-day.nvim/,HEAD,

And for next time, is it a thing I should verify myself? By seeing if there is some Releases and to remove HEAD if so or is there some args to pass to vimPluginsUpdater?
