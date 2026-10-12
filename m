From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] traccar: 6.15.3 -> 6.16.0
Date: Mon, 12 Oct 2026 20:25:28 +0000
Message-ID: <570971.c6132020495@nixpkgs.nixlore.dev>
In-Reply-To: <570971@nixpkgs.nixlore.dev>
References: <570971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570971#issuecomment-6132020495
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-570971-to-release-26.05 origin/release-26.05
cd .worktree/backport-570971-to-release-26.05
git switch --create backport-570971-to-release-26.05
git cherry-pick -x 3558c2a3644fe8c212785dd613315d9eb4d96153
```
