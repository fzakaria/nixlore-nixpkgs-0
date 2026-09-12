From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headscale: 0.29.2 -> 0.29.3
Date: Sat, 12 Sep 2026 02:49:59 +0000
Message-ID: <547112.c5642970247@nixpkgs.nixlore.dev>
In-Reply-To: <547112@nixpkgs.nixlore.dev>
References: <547112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547112#issuecomment-5642970247
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-547112-to-release-26.05 origin/release-26.05
cd .worktree/backport-547112-to-release-26.05
git switch --create backport-547112-to-release-26.05
git cherry-pick -x 6e137121bea1b8468f8bafd71e4eddef093808c5
```
