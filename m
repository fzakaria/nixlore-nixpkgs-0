From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ols: fix missing builtin directory
Date: Wed, 15 Apr 2026 05:34:46 +0000
Message-ID: <509482.c4249506986@nixpkgs.nixlore.dev>
In-Reply-To: <509482@nixpkgs.nixlore.dev>
References: <509482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509482#issuecomment-4249506986
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

drafting, ols now crashes, sometimes with
```
[ERROR][2026-04-15 07:33:25] ...-unwrapped-0.12.1/share/nvim/runtime/lua/vim/lsp/log.lua:151	"rpc"	"/nix/store/gr0y0gwmsnrnra0979rq2xfhkyij3q7j-ols-dev-2026-03/bin/ols"	"stderr"	"/nix/store/jl0vc8kh9wxhzr7084ca9b8masw8l3p8-odin-dev-2026-04/share/core/odin/ast/walk.odin(435:3) panic: ast.walk: unexpected node type Any_Node\n"
```
when it encounters a builtin function (so far I managed to narrow it down to dynamic array functions)
