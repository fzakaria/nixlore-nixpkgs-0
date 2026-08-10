From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cronet-go, sing-box: 1.13.16 -> 1.13.18
Date: Mon, 10 Aug 2026 13:07:34 +0000
Message-ID: <550727.c5240703490@nixpkgs.nixlore.dev>
In-Reply-To: <550727@nixpkgs.nixlore.dev>
References: <550727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550727#issuecomment-5240703490
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-550727-to-release-26.05 origin/release-26.05
cd .worktree/backport-550727-to-release-26.05
git switch --create backport-550727-to-release-26.05
git cherry-pick -x 66e8778bbf49756c8d9d98c6fcefb034433550ee ccdbd5b50807aabe826266481ec8be192d3ff2c5
```
