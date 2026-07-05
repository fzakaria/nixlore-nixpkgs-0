From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rmapi: add wamserma to maintainers
Date: Sun, 05 Jul 2026 08:07:35 +0000
Message-ID: <535517.c4885335718@nixpkgs.nixlore.dev>
In-Reply-To: <535517@nixpkgs.nixlore.dev>
References: <535517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535517#issuecomment-4885335718
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-535517-to-release-26.05 origin/release-26.05
cd .worktree/backport-535517-to-release-26.05
git switch --create backport-535517-to-release-26.05
git cherry-pick -x fb6701387038bae58d90d02cfb3238413f66f758
```
