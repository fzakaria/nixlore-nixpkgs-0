From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgsStatic.lua.pkgs.libluv: fix build
Date: Fri, 24 Jul 2026 20:03:43 +0000
Message-ID: <545270.r4776300091@nixpkgs.nixlore.dev>
In-Reply-To: <545270@nixpkgs.nixlore.dev>
References: <545270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545270#pullrequestreview-4776300091
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for your PR 🙏
Looks good to me. I'll wait for another @NixOS/lua maintainer to weigh in before merging.

This raises one question (non-blocking for this PR):
Normally, Lua packages are built as dynamic libs (to be loaded by Lua at runtime).
It looks like `luv` is a Lua package, but `libluv` isn't.
I assume `libluv` is used outside of Lua/`luaPackages.luv`. If that's the case, then it probably shouldn't be part of the Lua package set.

Reviewed-by: mrcjkb <mrcjkb@users.noreply.github.com>
