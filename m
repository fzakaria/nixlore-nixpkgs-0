From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.wrapPython: use pkgsBuildTarget.makeWrapper by default
Date: Tue, 20 Jan 2026 21:23:11 +0000
Message-ID: <481907.c3775014768@nixpkgs.nixlore.dev>
In-Reply-To: <481907@nixpkgs.nixlore.dev>
References: <481907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481907#issuecomment-3775014768
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Doesn’t look right to me, we need the non‐bootstrap SDK even for static builds. I don’t immediately follow exactly what’s pulling in extra dependencies here, but this probably needs individual packages adjusted with bootstrap logic or handling in `pkgs/stdenv/darwin`. cc @NixOS/darwin-core

OK I understand. It may be that the solution proposed for `wrapLua` here:

- https://github.com/NixOS/nixpkgs/pull/481464

Can work for us too. You should know though that with this PR `pkgsStatic.bash` builds fine on `aarch64-darwin`. I didn't test it though.
