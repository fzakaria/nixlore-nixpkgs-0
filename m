From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: add parser and query dependencies
Date: Fri, 16 Jan 2026 08:25:28 +0000
Message-ID: <480516.c3758739117@nixpkgs.nixlore.dev>
In-Reply-To: <480516@nixpkgs.nixlore.dev>
References: <480516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480516#issuecomment-3758739117
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why not just use `passthru.dependencies`, so the wrapper would resolve them, like I planned? We can then revert all changes to `overrides.nix` here

(After https://github.com/NixOS/nixpkgs/pull/479049, so the derivations would actually get to the wrapper)
