From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocaml:_5.5.1_=E2=86=92_5.5.2?=
Date: Fri, 30 Oct 2026 17:18:22 +0000
Message-ID: <579153.c6528874336@nixpkgs.nixlore.dev>
In-Reply-To: <579153@nixpkgs.nixlore.dev>
References: <579153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579153#issuecomment-6528874336
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-579153-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-579153-to-staging-26.05
git switch --create backport-579153-to-staging-26.05
git cherry-pick -x 2b2bf40de26b229db832339f0025c68ab4e1b7ad
```
