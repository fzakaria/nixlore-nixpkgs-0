From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.fastapi: remove strictDeps already set by default
Date: Thu, 09 Jul 2026 22:54:28 +0000
Message-ID: <540126.c4930270801@nixpkgs.nixlore.dev>
In-Reply-To: <540126@nixpkgs.nixlore.dev>
References: <540126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540126#issuecomment-4930270801
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I agree that upstream officially declares it requires `httpx`, but evidently it works with `httpx2` - that's what I tried to say in my previous comment - I tested both this PR's `fastapi/default.nix` and `staging`'s `fastapi/default.nix` expression and they both pass when used on branch `master`.
