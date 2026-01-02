From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.nvim-treesitter-legacy: init
Date: Fri, 02 Jan 2026 13:31:53 +0000
Message-ID: <472119.rc2657723485@nixpkgs.nixlore.dev>
In-Reply-To: <472119.rc2657603091@nixpkgs.nixlore.dev>
References: <472119@nixpkgs.nixlore.dev> <472119.rc2657603091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472119#discussion_r2657723485
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/nvim-treesitter-legacy/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/nvim-treesitter-legacy/default.nix
> @@ -0,0 +1,13 @@
> +{ vimUtils, fetchFromGitHub }:
> +vimUtils.buildVimPlugin {

There is a check if two different versions of nvim-treesitter are installed
https://github.com/NixOS/nixpkgs/pull/472119/commits/31d10c15b58241a1b7c6c15864e899555308595b

Also, even if someone tries to install a plugin with a parser from nvim-treesitter main, but has `nvim-treesitter.withAllPlugins`, the parsers should still be compatible, as we used the list of those from main branch long before release
