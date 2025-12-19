From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.nvim-treesitter-legacy: init
Date: Fri, 19 Dec 2025 15:05:29 +0000
Message-ID: <472119.rc2635384545@nixpkgs.nixlore.dev>
In-Reply-To: <472119.rc2632318347@nixpkgs.nixlore.dev>
References: <472119@nixpkgs.nixlore.dev> <472119.rc2632318347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472119#discussion_r2635384545
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -1433,7 +1433,7 @@ assertNoAdditions {
>    };
>  
>    haskell-scope-highlighting-nvim = super.haskell-scope-highlighting-nvim.overrideAttrs {
> -    dependencies = [ self.nvim-treesitter ];
> +    dependencies = [ self.nvim-treesitter-legacy ];

Removed in https://github.com/NixOS/nixpkgs/pull/472194
