From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages.luafilesystem: 1.8.0 -> 1.9.0
Date: Wed, 28 Jan 2026 09:14:43 +0000
Message-ID: <484662.c3810003726@nixpkgs.nixlore.dev>
In-Reply-To: <484662@nixpkgs.nixlore.dev>
References: <484662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484662#issuecomment-3810003726
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- `rocks.nvim` failure is a flaky test.
- `lua55Packages.fzy` fails with a confusing error message: `pl.path requires LuaFileSystem`.
  This is because `penlight` uses `pcall` to require `lfs`, so the real error message is hidden.
  This will need some more investigation.
- `mudlet` needs some investigation (cc maintainers: @wyvie @pstn @felixalbrightsen)
