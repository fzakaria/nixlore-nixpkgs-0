From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uutils-coreutils: symlink multicall aliases to fix closure size
Date: Sat, 25 Apr 2026 06:17:36 +0000
Message-ID: <511356.c4318330246@nixpkgs.nixlore.dev>
In-Reply-To: <511356@nixpkgs.nixlore.dev>
References: <511356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511356#issuecomment-4318330246
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-511356-to-release-25.11 origin/release-25.11
cd .worktree/backport-511356-to-release-25.11
git switch --create backport-511356-to-release-25.11
git cherry-pick -x c0b1550760f07c15589f22b7eacdd4a1763434fe
```
