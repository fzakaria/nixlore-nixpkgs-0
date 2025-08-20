From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tor-browser: 14.5.5 -> 14.5.6
Date: Wed, 20 Aug 2025 16:50:59 +0000
Message-ID: <435144.c3207250882@nixpkgs.nixlore.dev>
In-Reply-To: <435144@nixpkgs.nixlore.dev>
References: <435144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435144#issuecomment-3207250882
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-435144-to-release-25.05 origin/release-25.05
cd .worktree/backport-435144-to-release-25.05
git switch --create backport-435144-to-release-25.05
git cherry-pick -x e41e1aea02539bb2d87c101ef5d4bd354702e6d3 187240e2841d80329ed292322651d4c1a45773a9
```
