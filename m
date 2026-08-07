From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_at-spi2-core:_2.60.5_=E2=86=92_2.60.6?=
Date: Fri, 07 Aug 2026 07:44:39 +0000
Message-ID: <549705.c5214049995@nixpkgs.nixlore.dev>
In-Reply-To: <549705@nixpkgs.nixlore.dev>
References: <549705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549705#issuecomment-5214049995
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-549705-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-549705-to-staging-26.05
git switch --create backport-549705-to-staging-26.05
git cherry-pick -x 59cd134da0474d5361ca9fa8486bc7a49b67d39f
```
