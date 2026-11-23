From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] kernel updates for 2026-11-23
Date: Mon, 23 Nov 2026 09:04:50 +0000
Message-ID: <592004.c7096192108@nixpkgs.nixlore.dev>
In-Reply-To: <592004@nixpkgs.nixlore.dev>
References: <592004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592004#issuecomment-7096192108
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-nixos-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-nixos-26.05
git worktree add -d .worktree/backport-592004-to-staging-nixos-26.05 origin/staging-nixos-26.05
cd .worktree/backport-592004-to-staging-nixos-26.05
git switch --create backport-592004-to-staging-nixos-26.05
git cherry-pick -x c137282f037cefed7dea04d740720ce424d7e942 4216582c421ba8e1cfaf56a96a3abeacc243178c 762afb4a6abdc8a8a432245442f3b9fd743b0d89 b922207247cf84eb63604040cabc6ab580f9e441 99ec7097d1b78e76c0670572c7be2f5bc59c9efa 3b42740944aa1b986d050b3899634590b00ad09e c2580771c4188b41bbc76651e16165e8cc1c8095
```
