From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.hurl-nvim: install grammar
Date: Thu, 11 Dec 2025 16:58:37 +0000
Message-ID: <469912.rc2611359923@nixpkgs.nixlore.dev>
In-Reply-To: <469912.rc2611315301@nixpkgs.nixlore.dev>
References: <469912@nixpkgs.nixlore.dev> <469912.rc2611315301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469912#discussion_r2611359923
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -1481,7 +1481,7 @@ assertNoAdditions {
>    hurl-nvim = super.hurl-nvim.overrideAttrs {
>      dependencies = with self; [
>        nui-nvim
> -      nvim-treesitter
> +      (nvim-treesitter.withPlugins (p: [ p.hurl ]))

I also remember something about that, but I cannot find any commit using git blame related to this. Both of the approaches happen equally frequently in our `overrides.nix`
