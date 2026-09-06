From: "rjpcasalino" <rjpcasalino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iortcw: 1.51c -> 1.51d
Date: Sun, 06 Sep 2026 05:23:00 +0000
Message-ID: <518405.r5124270675@nixpkgs.nixlore.dev>
In-Reply-To: <518405@nixpkgs.nixlore.dev>
References: <518405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518405#pullrequestreview-5124270675
X-GitHub-Login: rjpcasalino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

actually I get an error building MP (this was in dev env direct via `make` so nothing wrong with actual nix package)
```
In file included from code/tools/lcc/src/alloc.c:1:
code/tools/lcc/src/c.h:648:1: error: ‘constexpr’ used with ‘extern’
  648 | extern Tree constexpr(int);
      | ^~~~~~
code/tools/lcc/src/c.h:648:23: error: expected identifier or ‘(’ before ‘int’
  648 | extern Tree constexpr(int);
      |                       ^~~
make[2]: *** [Makefile:1681: build/release-linux-x86_64/tools/rcc/alloc.o] Error 1
```
