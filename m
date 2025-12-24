From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: master -> main update
Date: Wed, 24 Dec 2025 08:28:15 +0000
Message-ID: <470883.rc2645123357@nixpkgs.nixlore.dev>
In-Reply-To: <470883.rc2645006652@nixpkgs.nixlore.dev>
References: <470883@nixpkgs.nixlore.dev> <470883.rc2645006652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470883#discussion_r2645123357
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
> @@ -47,38 +70,54 @@ let
> [...]
>  
>    withAllGrammars = withPlugins (_: allGrammars);
>  in
>  
>  {
> -  postPatch = ''
> -    rm -r parser
> -  '';

No. I'm pretty sure it'll be possible for nix users to use nvim-treesitter to install parsers and queries after this PR.

`runtime/` is not on Neovim's runtimepath, so keeping the directory doesn't do any harm.
