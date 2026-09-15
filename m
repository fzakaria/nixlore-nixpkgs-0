From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ente-desktop: 1.7.24 -> 1.7.27
Date: Tue, 15 Sep 2026 11:33:53 +0000
Message-ID: <557792.c5679485926@nixpkgs.nixlore.dev>
In-Reply-To: <557792@nixpkgs.nixlore.dev>
References: <557792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557792#issuecomment-5679485926
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-557792-to-release-26.05 origin/release-26.05
cd .worktree/backport-557792-to-release-26.05
git switch --create backport-557792-to-release-26.05
git cherry-pick -x 5fadedaa1a5ed06375104807da097ee28d60603a 83010f8b19c540c9554fadcb138822fe3b36cd16 3f8437882da4181513e741f63fff50be7fdadeba cbe844f0262d3cc5a55cc1dba93044b4244615d5
```
