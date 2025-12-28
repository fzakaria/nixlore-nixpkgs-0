From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pydo: 0.22.0 -> 0.23.0
Date: Sun, 28 Dec 2025 13:21:52 +0000
Message-ID: <472982.c3694743766@nixpkgs.nixlore.dev>
In-Reply-To: <472982@nixpkgs.nixlore.dev>
References: <472982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472982#issuecomment-3694743766
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-472982-to-release-25.11 origin/release-25.11
cd .worktree/backport-472982-to-release-25.11
git switch --create backport-472982-to-release-25.11
git cherry-pick -x 6e861871ffe5b87d839bb90e96267accdc38d597
```
