From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_h2o:_2.3.0-rolling-2026-06-25_=E2=86=92_2.3.0-r?= =?utf-8?q?olling-2026-06-29?=
Date: Thu, 16 Jul 2026 14:40:39 +0000
Message-ID: <535713.c4993188846@nixpkgs.nixlore.dev>
In-Reply-To: <535713@nixpkgs.nixlore.dev>
References: <535713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535713#issuecomment-4993188846
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-535713-to-release-26.05 origin/release-26.05
cd .worktree/backport-535713-to-release-26.05
git switch --create backport-535713-to-release-26.05
git cherry-pick -x 789715ba5b2f432b70aaab1bc56ee2d15b43e204 58db73c1953898286aa270e417e0388b0cd68cd6 2546ae0b2440b1b56586cd6bc72dfe7b053af730
```
