From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: fix to allow overlay changes to affect queries packages
Date: Wed, 06 May 2026 15:37:06 +0000
Message-ID: <516929.rc3196459965@nixpkgs.nixlore.dev>
In-Reply-To: <516929.rc3194412253@nixpkgs.nixlore.dev>
References: <516929@nixpkgs.nixlore.dev> <516929.rc3194412253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516929#discussion_r3196459965
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix

Can this use case be solved by overriding the individual query derivations instead of nvim-treesitter?
The [example in the blog post](https://sitr.us/2026/05/03/embedded-sql-highlighting-in-neovim/#finally-applying-the-nvim-treesitter-patch) (`# from <URL>` in code snippet) applies the patch to `nvim-treesitter.src` (maybe it has been updated?).
