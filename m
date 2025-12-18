From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.nvim-treesitter-legacy: init
Date: Thu, 18 Dec 2025 19:15:07 +0000
Message-ID: <472119.rc2632341696@nixpkgs.nixlore.dev>
In-Reply-To: <472119.rc2632066991@nixpkgs.nixlore.dev>
References: <472119@nixpkgs.nixlore.dev> <472119.rc2632066991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472119#discussion_r2632341696
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -778,7 +778,7 @@ assertNoAdditions {
>      };
>  
>    codewindow-nvim = super.codewindow-nvim.overrideAttrs {
> -    dependencies = [ self.nvim-treesitter ];
> +    dependencies = [ self.nvim-treesitter-legacy ];

> The nvim-treesitter have been communicating the upcoming breaking changes for over 2 years now. Plugin authors have had plenty of time to migrate.

This is kinda what I was getting at with "Do all of the plugins fail to build/run with the new plugin ? Or are you just assuming they aren't compatible?" most of the ones I have checked so far are updated or don't actually depend on it.
