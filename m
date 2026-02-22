From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.telescope-nvim: add plenary-nvim dependency
Date: Sun, 22 Feb 2026 12:57:23 +0000
Message-ID: <492746.c3940895720@nixpkgs.nixlore.dev>
In-Reply-To: <492746@nixpkgs.nixlore.dev>
References: <492746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492746#issuecomment-3940895720
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just to clarify something: are vim overrides redundant for all/some lua based plugins? i.e. there are 2 routes to configuring buildInputs for these packages?

They are redundant for [luarocks-based plugins](https://nixos.org/manual/nixpkgs/unstable/#neovim-luarocks-based-plugins).
