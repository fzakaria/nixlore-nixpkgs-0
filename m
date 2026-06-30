From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clash-verge-rev: pnpm_9 -> pnpm_10
Date: Tue, 30 Jun 2026 12:10:15 +0000
Message-ID: <536515.c4843236116@nixpkgs.nixlore.dev>
In-Reply-To: <536515@nixpkgs.nixlore.dev>
References: <536515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536515#issuecomment-4843236116
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-536515-to-release-26.05 origin/release-26.05
cd .worktree/backport-536515-to-release-26.05
git switch --create backport-536515-to-release-26.05
git cherry-pick -x 54cb2d597e01ed4fcad8ae2053db87931c6295da
```
