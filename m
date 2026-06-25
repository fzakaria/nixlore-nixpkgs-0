From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protonplus: 0.5.20 -> 0.5.21
Date: Thu, 25 Jun 2026 19:55:13 +0000
Message-ID: <535020.c4803628277@nixpkgs.nixlore.dev>
In-Reply-To: <535020@nixpkgs.nixlore.dev>
References: <535020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535020#issuecomment-4803628277
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-535020-to-release-26.05 origin/release-26.05
cd .worktree/backport-535020-to-release-26.05
git switch --create backport-535020-to-release-26.05
git cherry-pick -x 68b91ba417c1781b0ac707c295b273b12ea861fe
```
