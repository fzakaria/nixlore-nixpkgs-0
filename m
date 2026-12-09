From: "polyfloyd" <polyfloyd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mako: 1.4.1 -> 1.4.3 (#569074)
Date: Wed, 09 Dec 2026 21:58:23 +0000
Message-ID: <600030.c7567154766@nixpkgs.nixlore.dev>
In-Reply-To: <600030@nixpkgs.nixlore.dev>
References: <600030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600030#issuecomment-7567154766
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review), on `master`: the commit of this PR (b84044a76de6) cherry-picked onto `master` as 64c17a9a9e75, since most of the ~25k rebuilds are not in the cache on `staging`.

This is a partial review. It covers gobject-introspection, mesa, libgbm and the Python packages that depend directly on mako. litestar and nikola were skipped because their test dependencies need openjdk, ffmpeg and ghostscript rebuilt. The other direct dependents (e.g. intel-graphics-compiler, gnuradio, uhd, piglit) were not built either.

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- python3Packages.osxphotos (already fails on `master` without this PR: `wrapt&lt;2.0.0,&gt;=1.14.1 not satisfied by version 2.2.2`)

  ✅ 19 packages built:

- gobject-introspection
- libgbm
- mesa
- python3Packages.aiohttp-utils
- python3Packages.alembic
- python3Packages.bundlewrap
- python3Packages.cppimport
- python3Packages.dogpile-cache
- python3Packages.loopy
- python3Packages.oic
- python3Packages.pdoc3
- python3Packages.pecan
- python3Packages.pwntools
- python3Packages.pycuda
- python3Packages.pyopencl
- python3Packages.pypugjs
- python3Packages.pyramid-mako
- python3Packages.pytest-bdd
- python3Packages.reikna

---
Assisted by Claude Code (Claude Opus 5.5).
