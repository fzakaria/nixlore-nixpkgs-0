From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.nvim-treesitter-legacy: init
Date: Fri, 19 Dec 2025 15:05:09 +0000
Message-ID: <472119.rc2635383580@nixpkgs.nixlore.dev>
In-Reply-To: <472119.rc2632400991@nixpkgs.nixlore.dev>
References: <472119@nixpkgs.nixlore.dev> <472119.rc2632400991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472119#discussion_r2635383580
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -1514,7 +1514,7 @@ assertNoAdditions {
>    indent-tools-nvim = super.indent-tools-nvim.overrideAttrs {
>      dependencies = with self; [
>        arshlib-nvim
> -      nvim-treesitter
> +      nvim-treesitter-legacy

Removed in https://github.com/NixOS/nixpkgs/pull/472194
