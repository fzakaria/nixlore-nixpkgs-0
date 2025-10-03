From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_h2o:_2.3.0-rolling-2025-09-20_=E2=86=92_2.3.0-r?= =?utf-8?q?olling-2025-09-24?=
Date: Fri, 03 Oct 2025 11:27:13 +0000
Message-ID: <445205.c3365337884@nixpkgs.nixlore.dev>
In-Reply-To: <445205@nixpkgs.nixlore.dev>
References: <445205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445205#issuecomment-3365337884
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-445205-to-release-25.05 origin/release-25.05
cd .worktree/backport-445205-to-release-25.05
git switch --create backport-445205-to-release-25.05
git cherry-pick -x a72101810adf611ec8a6eb9620ee14ed9a442f0d 5fe3d787dc9ada718c3f283152a6131bd847e2a8
```
