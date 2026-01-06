From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.go-nvim: add guihua-lua to dependencies
Date: Tue, 06 Jan 2026 21:30:10 +0000
Message-ID: <477519.rc2666360425@nixpkgs.nixlore.dev>
In-Reply-To: <477519.patch.b07fb014ea5b@nixpkgs.nixlore.dev>
References: <477519@nixpkgs.nixlore.dev> <477519.patch.b07fb014ea5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477519#discussion_r2666360425
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -4272,5 +4272,15 @@ assertNoAdditions {
> [...]
> +
> +  guihua-lua = super.guihua-lua.overrideAttrs {
> +    dependencies = with self; [
> +      nvim-treesitter
> +    ];
> +    nvimSkipModules = [
> +      "fzy.fzy-lua-native"
> +      "fzy.native"

Can you add a comment stating why we are skipping those modules?
