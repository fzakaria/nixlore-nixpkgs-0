From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.nvim-treesitter-legacy: init
Date: Fri, 19 Dec 2025 15:03:55 +0000
Message-ID: <472119.rc2635380308@nixpkgs.nixlore.dev>
In-Reply-To: <472119.rc2632504330@nixpkgs.nixlore.dev>
References: <472119@nixpkgs.nixlore.dev> <472119.rc2632504330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472119#discussion_r2635380308
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -2219,7 +2219,7 @@ assertNoAdditions {
>      dependencies = with self; [
>        neotest
>        nvim-nio
> -      nvim-treesitter
> +      nvim-treesitter-legacy

Removed in https://github.com/NixOS/nixpkgs/pull/472194
