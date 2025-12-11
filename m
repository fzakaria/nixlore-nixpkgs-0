From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.hurl-nvim: install grammar
Date: Thu, 11 Dec 2025 17:00:50 +0000
Message-ID: <469912.rc2611367069@nixpkgs.nixlore.dev>
In-Reply-To: <469912.rc2611315301@nixpkgs.nixlore.dev>
References: <469912@nixpkgs.nixlore.dev> <469912.rc2611315301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469912#discussion_r2611367069
X-GitHub-Login: khaneliman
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

Yeah... I was very confused trying to git blame back and find it.. I swear we had an issue or a PR related to this... maybe it was someone working on a specific plugin to address it instead of a package set wide change?
