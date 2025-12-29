From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: master -> main update
Date: Mon, 29 Dec 2025 15:26:05 +0000
Message-ID: <470883.c3696816882@nixpkgs.nixlore.dev>
In-Reply-To: <470883@nixpkgs.nixlore.dev>
References: <470883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470883#issuecomment-3696816882
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found the problematic query and opened a PR with a fix: 

- https://github.com/nvim-treesitter/nvim-treesitter/pull/8378

> Are you talking about syntax highlighting or LSP/auto-formatting/etc? The latter is expected to be slow

Tree-sitter related features in general.
For example, the `vim-matchup` plugin is really slow in large Nix files. But I have a noticeable performance degradation in large files without any plugins and tree-sitter based syntax highlighting enabled.

> My colorscheme (catppuccin) doesn't even bother setting colors for non-treesitter highlighting :( (or sets it incorrectly)

I use catppuccin too. I just disable all syntax highlighting and tree-sitter related things in large files.
