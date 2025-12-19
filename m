From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.nvim-treesitter-legacy: init
Date: Fri, 19 Dec 2025 15:05:20 +0000
Message-ID: <472119.rc2635384058@nixpkgs.nixlore.dev>
In-Reply-To: <472119.rc2632323883@nixpkgs.nixlore.dev>
References: <472119@nixpkgs.nixlore.dev> <472119.rc2632323883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472119#discussion_r2635384058
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -1481,8 +1481,8 @@ assertNoAdditions {
>    hurl-nvim = super.hurl-nvim.overrideAttrs {
>      dependencies = with self; [
>        nui-nvim
> -      nvim-treesitter
> -      nvim-treesitter-parsers.hurl
> +      nvim-treesitter-legacy
> +      nvim-treesitter-legacy-parsers.hurl

Removed in https://github.com/NixOS/nixpkgs/pull/472194
