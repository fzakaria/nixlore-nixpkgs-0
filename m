From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] llvmPackages_git: 24.0.0-unstable-2026-08-23 -> 24.0.0-unstable-2026-09-20
Date: Mon, 21 Sep 2026 18:48:49 +0000
Message-ID: <558234.c5765744024@nixpkgs.nixlore.dev>
In-Reply-To: <558234@nixpkgs.nixlore.dev>
References: <558234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558234#issuecomment-5765744024
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-558234-to-release-26.05 origin/release-26.05
cd .worktree/backport-558234-to-release-26.05
git switch --create backport-558234-to-release-26.05
git cherry-pick -x 8f88f1812303c03ab5bb36660c3e573b6c4e2907 0ae4f2c3528563279db6cdf3d7c6fa7f92b6672d 3d881f8836475754bc54df966fb0108918ff0463 44a4253082f935750fdcda5917a028515ab9c2fc
```
