From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mlx: skip flaky test on darwin
Date: Sun, 09 Aug 2026 13:41:43 +0000
Message-ID: <547973.c5231821155@nixpkgs.nixlore.dev>
In-Reply-To: <547973@nixpkgs.nixlore.dev>
References: <547973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547973#issuecomment-5231821155
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-547973-to-release-26.05 origin/release-26.05
cd .worktree/backport-547973-to-release-26.05
git switch --create backport-547973-to-release-26.05
git cherry-pick -x 6f699c28af531efe2b29a3f7efc31cee6a0205a7
```
