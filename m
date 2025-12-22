From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_llvmPackages=5Fgit:_22.0.0-unstable-2025-12-14_?= =?utf-8?q?->_22.0.0-unstable-2025-=E2=80=A6?=
Date: Mon, 22 Dec 2025 16:59:41 +0000
Message-ID: <473161.c3682928029@nixpkgs.nixlore.dev>
In-Reply-To: <473161@nixpkgs.nixlore.dev>
References: <473161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473161#issuecomment-3682928029
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-473161-to-release-25.05 origin/release-25.05
cd .worktree/backport-473161-to-release-25.05
git switch --create backport-473161-to-release-25.05
git cherry-pick -x 1f0c5e638b7c2031aa8c51b0ea2ad8bbd4bbf0e6
```
