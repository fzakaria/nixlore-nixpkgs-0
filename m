From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/neovim: update treesitter section
Date: Wed, 11 Feb 2026 22:33:44 +0000
Message-ID: <489421.c3887596997@nixpkgs.nixlore.dev>
In-Reply-To: <489421@nixpkgs.nixlore.dev>
References: <489421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489421#issuecomment-3887596997
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have a last request before merging. I built this locally and noticed the treesitter bits dont appear in the neovim TOC (table of content). It's true on master https://nixos.org/manual/nixpkgs/unstable/#neovim . It makes the subcategories more hidden than they should so I suggest that you use `h2` title level (or whatever it's called), ie `#### Treesitter {#neovim-plugin-treesitter}` should become `## Treesitter`, likewise for the other sections.

Sure. I've added a second commit.
