From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_llvmPackages=5Fgit:_23.0.0-unstable-2026-01-18_?= =?utf-8?q?->_23.0.0-unstable-2026-=E2=80=A6?=
Date: Mon, 26 Jan 2026 13:16:39 +0000
Message-ID: <483887.c3799561007@nixpkgs.nixlore.dev>
In-Reply-To: <483887@nixpkgs.nixlore.dev>
References: <483887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483887#issuecomment-3799561007
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-483887-to-release-25.11 origin/release-25.11
cd .worktree/backport-483887-to-release-25.11
git switch --create backport-483887-to-release-25.11
git cherry-pick -x 101348b8208a3a7282659a7eafae7ae859cbf43c
```
