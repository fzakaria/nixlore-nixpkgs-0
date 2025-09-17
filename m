From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_coqPackages.jasmin:_2025.02.0_=E2=86=92_2025.06?= =?utf-8?q?.1?=
Date: Wed, 17 Sep 2025 06:41:03 +0000
Message-ID: <443549.c3301535418@nixpkgs.nixlore.dev>
In-Reply-To: <443549@nixpkgs.nixlore.dev>
References: <443549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443549#issuecomment-3301535418
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-443549-to-release-25.05 origin/release-25.05
cd .worktree/backport-443549-to-release-25.05
git switch --create backport-443549-to-release-25.05
git cherry-pick -x 52b2713487fa59d74c2940c52875ef89a8c2db8c
```
