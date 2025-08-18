From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_h2o:_2.3.0.20250717_=E2=86=92_2.3.0-untagged-20?= =?utf-8?q?25-08-14?=
Date: Mon, 18 Aug 2025 20:35:07 +0000
Message-ID: <433400.c3198339238@nixpkgs.nixlore.dev>
In-Reply-To: <433400@nixpkgs.nixlore.dev>
References: <433400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433400#issuecomment-3198339238
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-433400-to-release-25.05 origin/release-25.05
cd .worktree/backport-433400-to-release-25.05
git switch --create backport-433400-to-release-25.05
git cherry-pick -x dc5539cb9f7a70ab79c2cc7eefe69fd6677ef6c0 03e079da8e7ac9e046bb15e95b25a1e793c3598c b9192b4dc310aa0b8b1e6bfd88345de54e2ca964
```
