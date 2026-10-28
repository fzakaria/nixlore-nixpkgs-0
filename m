From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_llvmPackages=5Fgit:_24.0.0-unstable-2026-10-11_?= =?utf-8?q?->_24.0.0-unstable-2026-=E2=80=A6?=
Date: Wed, 28 Oct 2026 23:30:16 +0000
Message-ID: <575700.c6483442603@nixpkgs.nixlore.dev>
In-Reply-To: <575700@nixpkgs.nixlore.dev>
References: <575700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575700#issuecomment-6483442603
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-575700-to-release-26.05 origin/release-26.05
cd .worktree/backport-575700-to-release-26.05
git switch --create backport-575700-to-release-26.05
git cherry-pick -x df63b7ce7906ed9773071cb503c1f652dbf61ed4 ad90f2ed7eea21fb2855ec4302710b5ad939f45f
```
