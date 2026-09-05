From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_vintagestory:_1.22.5_=E2=86=92_1.22.6?=
Date: Sat, 05 Sep 2026 13:13:09 +0000
Message-ID: <547815.c5552057195@nixpkgs.nixlore.dev>
In-Reply-To: <547815@nixpkgs.nixlore.dev>
References: <547815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547815#issuecomment-5552057195
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-547815-to-release-26.05 origin/release-26.05
cd .worktree/backport-547815-to-release-26.05
git switch --create backport-547815-to-release-26.05
git cherry-pick -x 13f693e65bc8de342c2679a16be76cf5a3b6da13
```
