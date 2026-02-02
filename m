From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_llvmPackages=5Fgit:_23.0.0-unstable-2026-01-25_?= =?utf-8?q?->_23.0.0-unstable-2026-=E2=80=A6?=
Date: Mon, 02 Feb 2026 11:36:25 +0000
Message-ID: <486159.c3834599573@nixpkgs.nixlore.dev>
In-Reply-To: <486159@nixpkgs.nixlore.dev>
References: <486159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486159#issuecomment-3834599573
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-486159-to-release-25.11 origin/release-25.11
cd .worktree/backport-486159-to-release-25.11
git switch --create backport-486159-to-release-25.11
git cherry-pick -x c93ed7837c7bef65ca8c85d0c2f65429a6a9f75a
```
