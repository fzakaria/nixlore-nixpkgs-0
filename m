From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_martin:_1.12.0_=E2=86=92_1.13.0?=
Date: Tue, 28 Jul 2026 09:08:46 +0000
Message-ID: <545662.c5102158077@nixpkgs.nixlore.dev>
In-Reply-To: <545662@nixpkgs.nixlore.dev>
References: <545662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545662#issuecomment-5102158077
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-545662-to-release-26.05 origin/release-26.05
cd .worktree/backport-545662-to-release-26.05
git switch --create backport-545662-to-release-26.05
git cherry-pick -x 44aeea380f4493655ec95013ea495e02c5a56b49
```
