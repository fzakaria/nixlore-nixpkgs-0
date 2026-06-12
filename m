From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_prometheus:_3.11.3_=E2=86=92_3.12.0?=
Date: Fri, 12 Jun 2026 18:43:22 +0000
Message-ID: <530387.c4694228811@nixpkgs.nixlore.dev>
In-Reply-To: <530387@nixpkgs.nixlore.dev>
References: <530387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530387#issuecomment-4694228811
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-530387-to-release-25.11 origin/release-25.11
cd .worktree/backport-530387-to-release-25.11
git switch --create backport-530387-to-release-25.11
git cherry-pick -x d1d438c8dd6d6713882bfcc0da42bca6616c05cb
```
