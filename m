From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.mat2: fix tests
Date: Wed, 05 Nov 2025 06:25:37 +0000
Message-ID: <458657.c3489568722@nixpkgs.nixlore.dev>
In-Reply-To: <458657@nixpkgs.nixlore.dev>
References: <458657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458657#issuecomment-3489568722
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-458657-to-release-25.05 origin/release-25.05
cd .worktree/backport-458657-to-release-25.05
git switch --create backport-458657-to-release-25.05
git cherry-pick -x e7e92a1a28f20365a8a513d640e549940dc95fcf
```
