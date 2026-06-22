From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: fix-build on musl
Date: Mon, 22 Jun 2026 10:36:16 +0000
Message-ID: <533444.c4767384348@nixpkgs.nixlore.dev>
In-Reply-To: <533444@nixpkgs.nixlore.dev>
References: <533444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533444#issuecomment-4767384348
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> realize a future for musl

I don't know about that, all I'm doing is keeping track of it, and doing small patches to core things that allow you to build NixOS with musl. The real barrier to getting this done is the fact that people don't upstream these patches. If they did, Nixpkgs would not need to do anything other than bump the Firefox version.

I think accepting this kind of patch, for applications and not core system utilities that are part of the default NixOS closure crosses a barrier, since it's not just about keeping the NixOS core building fine with musl, and as Hexa points out, just creates a maintenance burden for someone that is not worth it.

It's possible that a fragile patch series could be contributed to an overlay repository like my https://github.com/MatthewCroughan/nixos-musl, where people could consume it if they want, and that wouldn't incur a maintenance burden on Nixpkgs, whilst these patches are upstreamed.
