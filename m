From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.xone: 0.3.4 -> 0.3.5
Date: Sat, 02 Aug 2025 10:43:28 +0000
Message-ID: <429499.c3146427462@nixpkgs.nixlore.dev>
In-Reply-To: <429499@nixpkgs.nixlore.dev>
References: <429499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429499#issuecomment-3146427462
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-429499-to-release-25.05 origin/release-25.05
cd .worktree/backport-429499-to-release-25.05
git switch --create backport-429499-to-release-25.05
git cherry-pick -x d75913ae61b1600fc7ecac382f82f3d45fc0f7aa
```
