From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vampire: allow z3 override and add update script
Date: Thu, 05 Feb 2026 23:41:20 +0000
Message-ID: <487238.c3857000723@nixpkgs.nixlore.dev>
In-Reply-To: <487238@nixpkgs.nixlore.dev>
References: <487238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487238#issuecomment-3857000723
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-487238-to-release-25.11 origin/release-25.11
cd .worktree/backport-487238-to-release-25.11
git switch --create backport-487238-to-release-25.11
git cherry-pick -x c8167fca350c79c61ac79dbd379302fa3c49dabb 03613923463aae5be24cd58a3d9cfe45771f0e27 1c1bf1b8dabacac016819661592ea756b41453c5 ee06439c43fdcafbecf098e7d7f8ce1e06da09ac
```
