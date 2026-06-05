From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nono: 0.57.0 -> 0.61.1
Date: Fri, 05 Jun 2026 14:02:33 +0000
Message-ID: <527191.c4632413223@nixpkgs.nixlore.dev>
In-Reply-To: <527191@nixpkgs.nixlore.dev>
References: <527191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527191#issuecomment-4632413223
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-527191-to-release-26.05 origin/release-26.05
cd .worktree/backport-527191-to-release-26.05
git switch --create backport-527191-to-release-26.05
git cherry-pick -x 3d0d00e2e14f7fb489fa6ec8aab459a6288cb290
```
