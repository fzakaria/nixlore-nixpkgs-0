From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_llvmPackages=5Fgit:_22.0.0-unstable-2025-11-23_?= =?utf-8?q?->_22.0.0-unstable-2025-=E2=80=A6?=
Date: Mon, 01 Dec 2025 11:58:29 +0000
Message-ID: <466750.c3596139208@nixpkgs.nixlore.dev>
In-Reply-To: <466750@nixpkgs.nixlore.dev>
References: <466750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466750#issuecomment-3596139208
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-466750-to-release-25.05 origin/release-25.05
cd .worktree/backport-466750-to-release-25.05
git switch --create backport-466750-to-release-25.05
git cherry-pick -x b0e799a82c125e5b719caeaf63c3719c009c5a79
```
