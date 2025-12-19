From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.nvim-treesitter-legacy: init
Date: Fri, 19 Dec 2025 15:02:22 +0000
Message-ID: <472119.rc2635375927@nixpkgs.nixlore.dev>
In-Reply-To: <472119.rc2632543355@nixpkgs.nixlore.dev>
References: <472119@nixpkgs.nixlore.dev> <472119.rc2632543355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472119#discussion_r2635375927
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -2968,7 +2973,7 @@ assertNoAdditions {
>      dependencies = with self; [
>        nvim-parinfer
>        nvim-paredit
> -      nvim-treesitter
> +      nvim-treesitter-legacy

Removed in https://github.com/NixOS/nixpkgs/pull/472194
