From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.fastapi: remove strictDeps already set by default
Date: Sun, 12 Jul 2026 10:43:09 +0000
Message-ID: <540126.c4950884523@nixpkgs.nixlore.dev>
In-Reply-To: <540126@nixpkgs.nixlore.dev>
References: <540126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540126#issuecomment-4950884523
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am still a bit perplexed as to why does using `httpx2` doesn't trigger an install error for `fastapi` - it does explicitly require `httpx` and not `httpx2`.

cause it's only an optional dependency

> I removed the `httpx2 -> httpx` commit

Please add it back.

> I got these test failures

Cherry-picking https://github.com/NixOS/nixpkgs/commit/51a78ab3e1e36ff14e6cfe560f1a65f6fc74a06a should help, though I'm not sure postPatch is still needed.
