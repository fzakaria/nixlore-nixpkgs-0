From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] win-pvdrivers: drop
Date: Fri, 29 Aug 2025 20:53:09 +0000
Message-ID: <438007.c3238250096@nixpkgs.nixlore.dev>
In-Reply-To: <438007@nixpkgs.nixlore.dev>
References: <438007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438007#issuecomment-3238250096
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-438007-to-release-25.05 origin/release-25.05
cd .worktree/backport-438007-to-release-25.05
git switch --create backport-438007-to-release-25.05
git cherry-pick -x 15e895181bc06d58268e265500b3aeb5c8444374
```
