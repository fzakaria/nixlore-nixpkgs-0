From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter-endwise: remove unused dependency
Date: Sun, 11 Jan 2026 12:35:36 +0000
Message-ID: <479005.rc2679504249@nixpkgs.nixlore.dev>
In-Reply-To: <479005.patch.c8a38beda59e@nixpkgs.nixlore.dev>
References: <479005@nixpkgs.nixlore.dev> <479005.patch.c8a38beda59e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479005#discussion_r2679504249
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -2789,7 +2789,7 @@ assertNoAdditions {
>    };
>  
>    nvim-treesitter-endwise = super.nvim-treesitter-endwise.overrideAttrs {
> -    dependencies = [ self.nvim-treesitter-legacy ];
> +    dependencies = [ self.nvim-treesitter ];

issue: It doesn't actually depend on nvim-treesitter anymore..We can remove the override.
