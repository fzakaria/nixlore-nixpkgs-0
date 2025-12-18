From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] surrealdb: 2.3.7 -> 2.3.8
Date: Thu, 18 Dec 2025 15:31:30 +0000
Message-ID: <442247.c3670865712@nixpkgs.nixlore.dev>
In-Reply-To: <442247@nixpkgs.nixlore.dev>
References: <442247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442247#issuecomment-3670865712
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-442247-to-release-25.05 origin/release-25.05
cd .worktree/backport-442247-to-release-25.05
git switch --create backport-442247-to-release-25.05
git cherry-pick -x 7c60d162cb543129f8d280ccb99cfd4986bc5704
```
