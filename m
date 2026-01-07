From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.go-nvim: add guihua-lua to dependencies
Date: Wed, 07 Jan 2026 20:23:39 +0000
Message-ID: <477519.rc2669964727@nixpkgs.nixlore.dev>
In-Reply-To: <477519.rc2669959515@nixpkgs.nixlore.dev>
References: <477519@nixpkgs.nixlore.dev> <477519.rc2669959515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477519#discussion_r2669964727
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -1399,6 +1402,25 @@ assertNoAdditions {
> [...]
> +    dependencies = [ self.nvim-treesitter ];
> +
> +    buildPhase = ''
> +      runHook preBuild
> +
> +      pushd lua/fzy
> +      make
> +      popd

LGTM, thanks for remembering the build hooks
