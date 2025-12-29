From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_llvmPackages=5Fgit:_22.0.0-unstable-2025-12-21_?= =?utf-8?q?->_22.0.0-unstable-2025-=E2=80=A6?=
Date: Mon, 29 Dec 2025 12:21:55 +0000
Message-ID: <474960.c3696380861@nixpkgs.nixlore.dev>
In-Reply-To: <474960@nixpkgs.nixlore.dev>
References: <474960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474960#issuecomment-3696380861
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-474960-to-release-25.11 origin/release-25.11
cd .worktree/backport-474960-to-release-25.11
git switch --create backport-474960-to-release-25.11
git cherry-pick -x 75cf7d1764fe59788325e68cbc862bbb1943b841
```
