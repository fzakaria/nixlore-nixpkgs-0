From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orion-browser: 149 -> 151
Date: Sat, 22 Aug 2026 14:17:04 +0000
Message-ID: <554601.c5380858573@nixpkgs.nixlore.dev>
In-Reply-To: <554601@nixpkgs.nixlore.dev>
References: <554601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554601#issuecomment-5380858573
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-554601-to-release-26.05 origin/release-26.05
cd .worktree/backport-554601-to-release-26.05
git switch --create backport-554601-to-release-26.05
git cherry-pick -x 218e1998760221f551df5da730cc862ccaf7a7c1
```
