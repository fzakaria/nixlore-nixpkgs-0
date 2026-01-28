From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages.luafilesystem: 1.8.0 -> 1.9.0
Date: Wed, 28 Jan 2026 17:41:15 +0000
Message-ID: <484662.c3812819774@nixpkgs.nixlore.dev>
In-Reply-To: <484662@nixpkgs.nixlore.dev>
References: <484662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484662#issuecomment-3812819774
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The pin was probably cargo-culted https://github.com/NixOS/nixpkgs/pull/197701/ and initally pinned it because updating the whole lua package set was just too hard at the time.

> pl.path requires LuaFileSystem

I've seen that before in other context. Not sure why. Maybe some transitive deps not propagated or hidden. Or maybe the CPATH is different for 5.5 and it can't find it (I dont believe it but there are some changes in LUA_(C)PATH defaults between the interpreters)
