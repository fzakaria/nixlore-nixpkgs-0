From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_LibreSSL:_4.2.1_=E2=86=92_4.2.3;_4.3.2_?= =?utf-8?q?=E2=86=92_4.3.4,_add_4.4.0?=
Date: Fri, 06 Nov 2026 20:56:58 +0000
Message-ID: <583345.c6695338525@nixpkgs.nixlore.dev>
In-Reply-To: <583345@nixpkgs.nixlore.dev>
References: <583345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583345#issuecomment-6695338525
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-583345-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-583345-to-staging-26.05
git switch --create backport-583345-to-staging-26.05
git cherry-pick -x 13e6cdc2cbc9c0e1d13a424c6bb2e62f72da0ab1 1c770c2ecfdd8098acb091f8bca334ead05e7128 e30be9b427c2e050f0b7e7a07c8166521743e929
```
