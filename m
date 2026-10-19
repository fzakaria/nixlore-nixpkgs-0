From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sogo: 5.12.11 -> 5.12.12
Date: Mon, 19 Oct 2026 22:22:23 +0000
Message-ID: <574511.c6278664358@nixpkgs.nixlore.dev>
In-Reply-To: <574511@nixpkgs.nixlore.dev>
References: <574511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574511#issuecomment-6278664358
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-574511-to-release-26.05 origin/release-26.05
cd .worktree/backport-574511-to-release-26.05
git switch --create backport-574511-to-release-26.05
git cherry-pick -x 126d5550f9d986fda0a642cb0fb11e61bf6be21c
```
