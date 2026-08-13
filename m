From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] karakeep: 0.32.0 -> 0.33.0
Date: Thu, 13 Aug 2026 00:32:05 +0000
Message-ID: <548307.c5274423595@nixpkgs.nixlore.dev>
In-Reply-To: <548307@nixpkgs.nixlore.dev>
References: <548307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548307#issuecomment-5274423595
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-548307-to-release-26.05 origin/release-26.05
cd .worktree/backport-548307-to-release-26.05
git switch --create backport-548307-to-release-26.05
git cherry-pick -x b14e7c409ce54a0d0b78eb98b3ce1cdf9ef50a56
```
