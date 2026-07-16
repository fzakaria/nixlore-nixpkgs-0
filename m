From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gomuks-web: 26.06 -> 26.07
Date: Thu, 16 Jul 2026 12:56:49 +0000
Message-ID: <542555.c4992120368@nixpkgs.nixlore.dev>
In-Reply-To: <542555@nixpkgs.nixlore.dev>
References: <542555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542555#issuecomment-4992120368
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-542555-to-release-26.05 origin/release-26.05
cd .worktree/backport-542555-to-release-26.05
git switch --create backport-542555-to-release-26.05
git cherry-pick -x 1fe86fe8067ac9218d46aaf85ce72178413d9b6b
```
