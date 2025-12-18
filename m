From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.nvim-treesitter-legacy: init
Date: Thu, 18 Dec 2025 20:11:33 +0000
Message-ID: <472119.rc2632489866@nixpkgs.nixlore.dev>
In-Reply-To: <472119.patch.1ba246a93fa6@nixpkgs.nixlore.dev>
References: <472119@nixpkgs.nixlore.dev> <472119.patch.1ba246a93fa6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472119#discussion_r2632489866
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -2175,7 +2175,7 @@ assertNoAdditions {
>        neotest
>        nvim-nio
>        plenary-nvim
> -      nvim-treesitter-parsers.cpp
> +      nvim-treesitter-legacy-parsers.cpp

Doesn't depend on `nvim-treesitter` was updated to use `vim.treesitter` api. https://github.com/alfaix/neotest-gtest/commit/b66f1d33cbf3b37b9803e6bc7ef47ac60eba86b1
