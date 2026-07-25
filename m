From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgsStatic.lua.pkgs.libluv: fix build
Date: Sat, 25 Jul 2026 10:48:14 +0000
Message-ID: <545270.c5078205977@nixpkgs.nixlore.dev>
In-Reply-To: <545270@nixpkgs.nixlore.dev>
References: <545270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545270#issuecomment-5078205977
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Neovim uses `libluv` for its Lua API.
Based on [a search](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+libluv&type=code), it isn't used outside of the Lua/Neovim ecosystem, so `lua.pkgs` is the right place for it to live.

> As of "dynamically linked modules", I think it should be possible to have "withPackages" to pack all sources together and produce a binary with shared library functionality compiled in. Just a thought.

That would be out of scope for nixpkgs.
