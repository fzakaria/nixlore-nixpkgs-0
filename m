From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-continuwuity: 0.5.0-rc.8.1 -> 0.5.0, nixos/matrix-continuwuity: set TimeoutStartSec to account for database migrations
Date: Wed, 31 Dec 2025 10:39:56 +0000
Message-ID: <473790.c3701952036@nixpkgs.nixlore.dev>
In-Reply-To: <473790@nixpkgs.nixlore.dev>
References: <473790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473790#issuecomment-3701952036
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-473790-to-release-25.05 origin/release-25.05
cd .worktree/backport-473790-to-release-25.05
git switch --create backport-473790-to-release-25.05
git cherry-pick -x d7030cb579163b70a2da200fa37ebf52baa24bde d6d60e38e48691d689bb0e4089b0133370538905
```
