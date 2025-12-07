From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xrootd: 5.8.1 -> 5.8.4
Date: Sun, 07 Dec 2025 21:32:12 +0000
Message-ID: <437710.c3623459661@nixpkgs.nixlore.dev>
In-Reply-To: <437710@nixpkgs.nixlore.dev>
References: <437710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437710#issuecomment-3623459661
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-437710-to-release-25.05 origin/release-25.05
cd .worktree/backport-437710-to-release-25.05
git switch --create backport-437710-to-release-25.05
git cherry-pick -x 02f79d8431fb433b15540b332ba3a5c9f9656241 dc473d50203936f0ec0c76d38385b14dd9ca4116
```
