From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptomator: 1.19.2 -> 1.19.6
Date: Fri, 30 Oct 2026 22:49:19 +0000
Message-ID: <548135.c6535146497@nixpkgs.nixlore.dev>
In-Reply-To: <548135@nixpkgs.nixlore.dev>
References: <548135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548135#issuecomment-6535146497
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-548135-to-release-26.05 origin/release-26.05
cd .worktree/backport-548135-to-release-26.05
git switch --create backport-548135-to-release-26.05
git cherry-pick -x 5cf09cbb22f339d93e8d2d2262f3e87feeb33bed
```
