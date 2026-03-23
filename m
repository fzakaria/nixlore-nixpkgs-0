From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pocket-casts: 0.11.1 -> 0.12.0
Date: Mon, 23 Mar 2026 10:42:00 +0000
Message-ID: <501994.c4109645170@nixpkgs.nixlore.dev>
In-Reply-To: <501994@nixpkgs.nixlore.dev>
References: <501994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501994#issuecomment-4109645170
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-501994-to-release-25.11 origin/release-25.11
cd .worktree/backport-501994-to-release-25.11
git switch --create backport-501994-to-release-25.11
git cherry-pick -x 3bfdb64f2c11f52177c4dacb378e31c3a7a5318f
```
