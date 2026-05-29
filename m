From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_clash-rs:_fix_build_with_Rust_=E2=89=A51.95?=
Date: Fri, 29 May 2026 07:15:03 +0000
Message-ID: <525081.c4571938070@nixpkgs.nixlore.dev>
In-Reply-To: <525081@nixpkgs.nixlore.dev>
References: <525081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525081#issuecomment-4571938070
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-525081-to-release-26.05 origin/release-26.05
cd .worktree/backport-525081-to-release-26.05
git switch --create backport-525081-to-release-26.05
git cherry-pick -x 90f40502b1824010eedfcc52565b2d1b35f66719
```
