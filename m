From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zennotes-desktop: 2.31.0 -> 2.35.0, electron 41 -> 42
Date: Sat, 22 Aug 2026 21:35:24 +0000
Message-ID: <555166.c5382721156@nixpkgs.nixlore.dev>
In-Reply-To: <555166@nixpkgs.nixlore.dev>
References: <555166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555166#issuecomment-5382721156
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-555166-to-release-26.05 origin/release-26.05
cd .worktree/backport-555166-to-release-26.05
git switch --create backport-555166-to-release-26.05
git cherry-pick -x fe1adbe6cf953f1dc38efead4f0e79ac77bac53c
```
