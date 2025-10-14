From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_lixPackageSets.git:_2.94.0-pre-20251001=5Ff1ef9?= =?utf-8?q?94f120a_->_2.94.0-pre-20=E2=80=A6?=
Date: Tue, 14 Oct 2025 08:29:51 +0000
Message-ID: <450956.c3400702591@nixpkgs.nixlore.dev>
In-Reply-To: <450956@nixpkgs.nixlore.dev>
References: <450956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450956#issuecomment-3400702591
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-450956-to-release-25.05 origin/release-25.05
cd .worktree/backport-450956-to-release-25.05
git switch --create backport-450956-to-release-25.05
git cherry-pick -x 4c62609f6927e894944a200050f8ac2e8598047f
```
