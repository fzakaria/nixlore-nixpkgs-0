From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.fastapi: remove strictDeps already set by default
Date: Thu, 09 Jul 2026 22:32:01 +0000
Message-ID: <540126.c4930139860@nixpkgs.nixlore.dev>
In-Reply-To: <540126@nixpkgs.nixlore.dev>
References: <540126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540126#issuecomment-4930139860
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I took branch `master`, at commit f41139487b988aa845507fccba5e9f5037057ef5, and took the same `fastapi/default.nix` file from this PR, and from current `staging` and they both compiled successfully - no need for https://github.com/NixOS/nixpkgs/commit/51a78ab3e1e36ff14e6cfe560f1a65f6fc74a06a (which you didn't push to any branch?), and the tests pass with either `httpx` or `httpx2`.
