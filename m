From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: check for pnames when asserting if two treesitters are installed
Date: Wed, 22 Apr 2026 01:13:36 +0000
Message-ID: <512097.rc3121067663@nixpkgs.nixlore.dev>
In-Reply-To: <512097.rc3118080304@nixpkgs.nixlore.dev>
References: <512097@nixpkgs.nixlore.dev> <512097.rc3118080304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512097#discussion_r3121067663
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/utils/vim-utils.nix b/pkgs/applications/editors/vim/plugins/utils/vim-utils.nix
> @@ -218,6 +218,8 @@ let
>              paths = allGrammars;
>            };
>  
> +          allAndOptPluginNames = map (plugin: plugin.pname) (allPlugins ++ opt);

Yeah, this is fine.
