From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: add parser and query dependencies
Date: Sun, 18 Jan 2026 20:45:03 +0000
Message-ID: <480516.r3675759604@nixpkgs.nixlore.dev>
In-Reply-To: <480516@nixpkgs.nixlore.dev>
References: <480516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480516#pullrequestreview-3675759604
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

So much for the easy route... We should probably move that `generated.nix` to a separate derivation list, so it would be easy to override (I have no idea how to override parsers and queries at this point)

Reviewed-by: PerchunPak <PerchunPak@users.noreply.github.com>
