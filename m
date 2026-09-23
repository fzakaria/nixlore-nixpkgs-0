From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minikube: use tag as COMMIT, add bddvlpr as maintainer
Date: Wed, 23 Sep 2026 14:35:11 +0000
Message-ID: <562550.c5796796202@nixpkgs.nixlore.dev>
In-Reply-To: <562550@nixpkgs.nixlore.dev>
References: <562550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562550#issuecomment-5796796202
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-562550-to-release-26.05 origin/release-26.05
cd .worktree/backport-562550-to-release-26.05
git switch --create backport-562550-to-release-26.05
git cherry-pick -x 278b389e322cd7acf24066bf4c6f2d4bd1480806 089348a34297cba7cc1a4136b34b0f3ca28dfd80
```
