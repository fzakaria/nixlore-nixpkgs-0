From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_h2o:_2.3.0-rolling-2025-09-05_=E2=86=92_2.3.0-r?= =?utf-8?q?olling-2025-09-20?=
Date: Sat, 20 Sep 2025 21:12:37 +0000
Message-ID: <442363.c3315262025@nixpkgs.nixlore.dev>
In-Reply-To: <442363@nixpkgs.nixlore.dev>
References: <442363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442363#issuecomment-3315262025
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-442363-to-release-25.05 origin/release-25.05
cd .worktree/backport-442363-to-release-25.05
git switch --create backport-442363-to-release-25.05
git cherry-pick -x 8260f049b96a3e911a50c9138e9e7a4eaffedbb2 c4775988acdb3a20bbd379fa197611b9898d4337
```
