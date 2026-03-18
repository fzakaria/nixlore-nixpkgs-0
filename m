From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] splix: modernize
Date: Wed, 18 Mar 2026 14:32:32 +0000
Message-ID: <471596.c4083009448@nixpkgs.nixlore.dev>
In-Reply-To: <471596@nixpkgs.nixlore.dev>
References: <471596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471596#issuecomment-4083009448
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-471596-to-release-25.11 origin/release-25.11
cd .worktree/backport-471596-to-release-25.11
git switch --create backport-471596-to-release-25.11
git cherry-pick -x fcd3b1087725703bf5e3d82280cad4a25d633682
```
