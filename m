From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: update on 2026-04-15
Date: Wed, 15 Apr 2026 17:35:09 +0000
Message-ID: <510357.rc3088274405@nixpkgs.nixlore.dev>
In-Reply-To: <510357.patch.e6c4cf710334@nixpkgs.nixlore.dev>
References: <510357@nixpkgs.nixlore.dev> <510357.patch.e6c4cf710334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510357#discussion_r3088274405
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
> @@ -12388,20 +12388,20 @@ final: prev: {
> [...]
>      meta.homepage = "https://github.com/chrisgrieser/nvim-tinygit/";
>      meta.hydraPlatforms = [ ];
>    };
>  
>    nvim-tree-lua = buildVimPlugin {
>      pname = "nvim-tree.lua";
> -    version = "1.17.0-unstable-2026-04-07";
> +    version = "0-unstable-2026-04-07";

revert
