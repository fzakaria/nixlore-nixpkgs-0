From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] crates-tui, vimPlugins.vim-clap, vimPlugins.kenjutu-nvim: fix build with system libraries
Date: Wed, 11 Nov 2026 14:26:05 +0000
Message-ID: <586736.rc4539077384@nixpkgs.nixlore.dev>
In-Reply-To: <586736@nixpkgs.nixlore.dev>
References: <586736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586736#discussion_r4539077384
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/avante-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/avante-nvim/default.nix
> @@ -32,6 +34,8 @@ let
>      ];
>  
>      buildInputs = [
> +      aws-lc
> +      oniguruma

can pull this out https://github.com/NixOS/nixpkgs/pull/586430/changes#diff-1ec5ce8ae8acedae9eefcb4a2813145c132f26ce22a214d273dc72fbd90995d8R3 already handles this
