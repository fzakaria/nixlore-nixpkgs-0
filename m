From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.nvim-treesitter-legacy: init
Date: Thu, 18 Dec 2025 20:29:34 +0000
Message-ID: <472119.rc2632533294@nixpkgs.nixlore.dev>
In-Reply-To: <472119.patch.1ba246a93fa6@nixpkgs.nixlore.dev>
References: <472119@nixpkgs.nixlore.dev> <472119.patch.1ba246a93fa6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472119#discussion_r2632533294
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -2731,41 +2731,46 @@ assertNoAdditions {
> [...]
> +  );
> +
>    nvim-treesitter-context = super.nvim-treesitter-context.overrideAttrs {
>      # Meant for CI installing parsers
>      nvimSkipModules = [ "install_parsers" ];
>    };
>  
>    nvim-treesitter-endwise = super.nvim-treesitter-endwise.overrideAttrs {

Has NOT been updated to work with `main`
