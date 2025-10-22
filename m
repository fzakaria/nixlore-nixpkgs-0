From: "DrTeagle" <DrTeagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vimPlugins.rust-tools-nvim: deprecated by upstream (will be broken with nvim-lspconfig v3)
Date: Wed, 22 Oct 2025 18:04:24 +0000
Message-ID: <454172.c3433574550@nixpkgs.nixlore.dev>
In-Reply-To: <454172@nixpkgs.nixlore.dev>
References: <454172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454172#issuecomment-3433574550
X-GitHub-Login: DrTeagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are right sorry. I saw the line with the nix garbledy goop and assumed it was in your config. One could argue that we should just drop rust-tools? I think rustaceanvim is a drop in replacement, so it shouldn't be too hard to migrate. Perhaps the maintainer(NOT ME BTW) should issue a warning saying exactly this, though it is possible it already does. I dont manage my config through nix as I want to avoid writing in nix b/c of the lacking documentation capabilities/ autocomplete of nixd, and in general injected lsp's. That is another can of worms tho.
