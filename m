From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter-legacy: use parsers from main branch
Date: Wed, 07 Jan 2026 09:12:06 +0000
Message-ID: <477675.rc2667630462@nixpkgs.nixlore.dev>
In-Reply-To: <477675.patch.5401813d6a23@nixpkgs.nixlore.dev>
References: <477675@nixpkgs.nixlore.dev> <477675.patch.5401813d6a23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477675#discussion_r2667630462
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/nvim-treesitter-legacy-parsers/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/nvim-treesitter-legacy-parsers/default.nix

I don't think there is a need for `nvim-treesitter-legacy-parsers` if it is an alias for `nvim-treesitter-parsers`

Also, #472119 has not yet landed in nixos-unstable, so no one should rely on it yet
