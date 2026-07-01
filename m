From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.{neovim-project,neovim-session-manager}: init
Date: Wed, 01 Jul 2026 22:03:55 +0000
Message-ID: <536100.rc3509291291@nixpkgs.nixlore.dev>
In-Reply-To: <536100.patch.88ef80234b81@nixpkgs.nixlore.dev>
References: <536100@nixpkgs.nixlore.dev> <536100.patch.88ef80234b81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536100#discussion_r3509291291
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -4054,8 +4060,7 @@ assertNoAdditions {
>      };
>    });
>  
> -  scretch-nvim = super.scretch-nvim.overrideAttrs {
> -  };
> +  scretch-nvim = super.scretch-nvim.overrideAttrs { };

Please remove these unrelated changes.
