From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovimUtils.makeVimPackageInfo: to help deal with plugin dependencies
Date: Tue, 30 Dec 2025 23:31:22 +0000
Message-ID: <474920.rc2654306695@nixpkgs.nixlore.dev>
In-Reply-To: <474920.patch.84c982d44783@nixpkgs.nixlore.dev>
References: <474920@nixpkgs.nixlore.dev> <474920.patch.84c982d44783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474920#discussion_r2654306695
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/utils.nix b/pkgs/applications/editors/neovim/utils.nix
> @@ -59,6 +59,70 @@ let
> [...]
> +    - plugin dependencies (vim plugins, python deps)
> +  */
> +  makeVimPackageInfo =
> +    # a list of neovim plugin derivations, for instance
> +    #  plugins = [
> +    # { plugin=vimPlugins.far-vim; config = "let g:far#source='rg'"; optional = false; }
> +    # vimPlugins.vim-fugitive
> +    # ]

```suggestion
    # plugins = [
    #   {
    #     plugin = vimPlugins.far-vim;
    #     config = "let g:far#source='rg'";
    #     optional = false;
    #   }
    #   vimPlugins.vim-fugitive
    # ];
```
