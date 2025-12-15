From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] ci/github-script/bot: skip mergeability checks temporarily
Date: Mon, 15 Dec 2025 19:51:12 +0000
Message-ID: <471090.c3657333290@nixpkgs.nixlore.dev>
In-Reply-To: <471090@nixpkgs.nixlore.dev>
References: <471090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471090#issuecomment-3657333290
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-471090-to-release-25.05 origin/release-25.05
cd .worktree/backport-471090-to-release-25.05
git switch --create backport-471090-to-release-25.05
git cherry-pick -x 43b0f2cc95f90bba5fec88234b2c9cb5cf3b1cfa
```
