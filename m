From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: master -> main update
Date: Mon, 29 Dec 2025 15:08:37 +0000
Message-ID: <470883.c3696775788@nixpkgs.nixlore.dev>
In-Reply-To: <470883@nixpkgs.nixlore.dev>
References: <470883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470883#issuecomment-3696775788
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Editing large Nix files like the generated vim plugins and Lua package sets has always been slow and painful for me - and I'm still using nvim-treesitter on nixpkgs-unstable.

Are you talking about syntax highlighting or LSP/auto-formatting/etc? The latter is expected to be slow

> Just check the file size and don't enable syntax highlighting for large files:

My colorscheme (catppuccin) doesn't even bother setting colors for non-treesitter highlighting :( (or sets it incorrectly)

Anyway, thanks for the work on those queries!
