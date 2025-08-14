From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_radicle-node:_1.2.1_=E2=86=92_1.3.0?=
Date: Thu, 14 Aug 2025 23:46:04 +0000
Message-ID: <433065.c3190217204@nixpkgs.nixlore.dev>
In-Reply-To: <433065@nixpkgs.nixlore.dev>
References: <433065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433065#issuecomment-3190217204
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-433065-to-release-25.05 origin/release-25.05
cd .worktree/backport-433065-to-release-25.05
git switch --create backport-433065-to-release-25.05
git cherry-pick -x 1197976ba64a0bc0734471445fc22a1ab2d53def
```
