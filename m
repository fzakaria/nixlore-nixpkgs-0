From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.nvim-treesitter-legacy: init
Date: Thu, 18 Dec 2025 20:10:18 +0000
Message-ID: <472119.rc2632486436@nixpkgs.nixlore.dev>
In-Reply-To: <472119.patch.1ba246a93fa6@nixpkgs.nixlore.dev>
References: <472119@nixpkgs.nixlore.dev> <472119.patch.1ba246a93fa6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472119#discussion_r2632486436
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -2157,7 +2157,7 @@ assertNoAdditions {
>        neotest
>        nvim-nio
>        nvim-dap-go
> -      nvim-treesitter
> +      nvim-treesitter-legacy

This plugin was already updated to support `main` branch https://github.com/fredrikaverpil/neotest-golang/blob/37e400cfe9d193e508b1a512e96cbef83b08deb6/README.md?plain=1#L9-L13
