From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_22: init 22.1.0-rc1; llvmPackages_git: 22.0.0-unstable-2026-01-11 -> 23.0.0-unstable-2026-01-18
Date: Thu, 22 Jan 2026 14:06:08 +0000
Message-ID: <481543.c3784600864@nixpkgs.nixlore.dev>
In-Reply-To: <481543@nixpkgs.nixlore.dev>
References: <481543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481543#issuecomment-3784600864
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-481543-to-release-25.11 origin/release-25.11
cd .worktree/backport-481543-to-release-25.11
git switch --create backport-481543-to-release-25.11
git cherry-pick -x d82b9e69d905aca2a8e1e8f54e7a1e195d16def1 68098c20d0b75869139b5ececec4bf3a6b24b685
```
