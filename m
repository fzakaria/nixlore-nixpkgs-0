From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] super-productivity: 16.5.5 -> 16.6.1
Date: Thu, 18 Dec 2025 16:53:58 +0000
Message-ID: <471988.c3671210521@nixpkgs.nixlore.dev>
In-Reply-To: <471988@nixpkgs.nixlore.dev>
References: <471988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471988#issuecomment-3671210521
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-471988-to-release-25.11 origin/release-25.11
cd .worktree/backport-471988-to-release-25.11
git switch --create backport-471988-to-release-25.11
git cherry-pick -x 88ff2708cd4cf6d8e864a0d100dfa15f03971cbc
```
