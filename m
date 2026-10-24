From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_distro-info-data:_0.70_=E2=86=92_2026.10.12-1;_?= =?utf-8?q?python3Packages.distro-info:_1.14_=E2=86=92_1.20?=
Date: Sat, 24 Oct 2026 01:43:22 +0000
Message-ID: <577743.c6378322413@nixpkgs.nixlore.dev>
In-Reply-To: <577743@nixpkgs.nixlore.dev>
References: <577743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577743#issuecomment-6378322413
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-577743-to-release-26.05 origin/release-26.05
cd .worktree/backport-577743-to-release-26.05
git switch --create backport-577743-to-release-26.05
git cherry-pick -x c586c82da017b491f4f4830334aea6d31d9a308e 2ae443049894921294736ec4efc3b3bdb38dbee7
```
