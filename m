From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_h2o:_2.3.0-untagged-2025-08-14_=E2=86=92_2.3.0-?= =?utf-8?q?rolling-2025-08-22?=
Date: Fri, 22 Aug 2025 08:12:29 +0000
Message-ID: <435772.c3213493142@nixpkgs.nixlore.dev>
In-Reply-To: <435772@nixpkgs.nixlore.dev>
References: <435772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435772#issuecomment-3213493142
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-435772-to-release-25.05 origin/release-25.05
cd .worktree/backport-435772-to-release-25.05
git switch --create backport-435772-to-release-25.05
git cherry-pick -x 37cb69ecdcceacd8588f5085622521c90e5c9386
```
