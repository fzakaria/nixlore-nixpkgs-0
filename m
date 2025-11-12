From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.telescope-nvim: fix rockspec
Date: Wed, 12 Nov 2025 06:14:11 +0000
Message-ID: <460806.c3520218411@nixpkgs.nixlore.dev>
In-Reply-To: <460806@nixpkgs.nixlore.dev>
References: <460806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460806#issuecomment-3520218411
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @mrcjkb @teto how do we get their rockspec changes published to luarocks.org ? 

It looks like clason took over maintainership of the project and I think he may be a bit hostile towards the idea of publishing plugins to luarocks. [At least doesn't seem to want to maintain the rockspec going forward](https://github.com/nvim-telescope/telescope.nvim/pull/3559#issuecomment-3496101263). @teto what are your thoughts on this? Iirc, he gave you ownership of the luarocks related stuff in nvim-lspconfig?

If they're starting to publish releases again, maybe it's better to use the release rockspec now. But they may also drop the release workflow at some point 😔

Let's await a response to my questions in https://github.com/nvim-telescope/telescope.nvim/pull/3569.
