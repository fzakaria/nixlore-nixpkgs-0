From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_llvmPackages=5Fgit:_22.0.0-unstable-2025-11-30_?= =?utf-8?q?->_22.0.0-unstable-2025-=E2=80=A6?=
Date: Thu, 11 Dec 2025 16:03:17 +0000
Message-ID: <468865.c3642620179@nixpkgs.nixlore.dev>
In-Reply-To: <468865@nixpkgs.nixlore.dev>
References: <468865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468865#issuecomment-3642620179
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-468865-to-release-25.11 origin/release-25.11
cd .worktree/backport-468865-to-release-25.11
git switch --create backport-468865-to-release-25.11
git cherry-pick -x e237f3ede830b054c8d1788aa12c3980de9b3366
```
