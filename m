From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use callPackage instead of python3Packages.callPackage
Date: Tue, 09 Jun 2026 07:40:44 +0000
Message-ID: <428097.c4657357681@nixpkgs.nixlore.dev>
In-Reply-To: <428097@nixpkgs.nixlore.dev>
References: <428097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428097#issuecomment-4657357681
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-428097-to-release-26.05 origin/release-26.05
cd .worktree/backport-428097-to-release-26.05
git switch --create backport-428097-to-release-26.05
git cherry-pick -x ec490ec3bafd4914dc141202fce7db2d49ab9c38
```
