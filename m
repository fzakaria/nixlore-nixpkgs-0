From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.nvim-treesitter-legacy: init
Date: Fri, 19 Dec 2025 21:46:34 +0000
Message-ID: <472119.rc2636391238@nixpkgs.nixlore.dev>
In-Reply-To: <472119.rc2632429098@nixpkgs.nixlore.dev>
References: <472119@nixpkgs.nixlore.dev> <472119.rc2632429098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472119#discussion_r2636391238
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -1658,7 +1658,7 @@ assertNoAdditions {
>    leap-ast-nvim = super.leap-ast-nvim.overrideAttrs {
>      dependencies = with self; [
>        leap-nvim
> -      nvim-treesitter
> +      nvim-treesitter-legacy

Should we drop it?
