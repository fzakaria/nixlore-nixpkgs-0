From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide(java-users): clean callPackage overrides, by-name some
Date: Sat, 27 Sep 2025 10:05:30 +0000
Message-ID: <443954.c3341468657@nixpkgs.nixlore.dev>
In-Reply-To: <443954@nixpkgs.nixlore.dev>
References: <443954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443954#issuecomment-3341468657
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-443954-to-release-25.05 origin/release-25.05
cd .worktree/backport-443954-to-release-25.05
git switch --create backport-443954-to-release-25.05
git cherry-pick -x a4dd7db0dc40f13289806c91c67a8bdd6f38ce96
```
