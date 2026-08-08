From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lighthouse-steamvr: fix hash, target cli
Date: Sat, 08 Aug 2026 20:14:42 +0000
Message-ID: <549474.c5227928816@nixpkgs.nixlore.dev>
In-Reply-To: <549474@nixpkgs.nixlore.dev>
References: <549474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549474#issuecomment-5227928816
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-549474-to-release-26.05 origin/release-26.05
cd .worktree/backport-549474-to-release-26.05
git switch --create backport-549474-to-release-26.05
git cherry-pick -x 7f689b4d63446892a36ea320bc0e9fc5fc2fdf65
```
