From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spire: 1.15.0 -> 1.15.1
Date: Tue, 02 Jun 2026 10:40:51 +0000
Message-ID: <525637.c4601576541@nixpkgs.nixlore.dev>
In-Reply-To: <525637@nixpkgs.nixlore.dev>
References: <525637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525637#issuecomment-4601576541
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-525637-to-release-26.05 origin/release-26.05
cd .worktree/backport-525637-to-release-26.05
git switch --create backport-525637-to-release-26.05
git cherry-pick -x 5105500b167d2f6754cfa01dddc6aa060a4c9316
```
