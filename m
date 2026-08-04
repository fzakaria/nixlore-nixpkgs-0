From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gitpython: 3.1.51 -> 3.1.57
Date: Tue, 04 Aug 2026 19:51:11 +0000
Message-ID: <548847.c5183875007@nixpkgs.nixlore.dev>
In-Reply-To: <548847@nixpkgs.nixlore.dev>
References: <548847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548847#issuecomment-5183875007
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-548847-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-548847-to-staging-26.05
git switch --create backport-548847-to-staging-26.05
git cherry-pick -x 1371c6fc0f0c877b25a19d7ae1a35d95ebc7df27
```
