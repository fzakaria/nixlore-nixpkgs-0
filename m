From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ci/commits:_CJS_`=5F=5Fdirname`_=E2=86=92_ESM?=
Date: Tue, 01 Sep 2026 01:35:53 +0000
Message-ID: <558642.c5487357218@nixpkgs.nixlore.dev>
In-Reply-To: <558642@nixpkgs.nixlore.dev>
References: <558642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558642#issuecomment-5487357218
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-558642-to-release-26.05 origin/release-26.05
cd .worktree/backport-558642-to-release-26.05
git switch --create backport-558642-to-release-26.05
git cherry-pick -x 05e7795a4a1850605274eb1f382523e3c4850c12
```
