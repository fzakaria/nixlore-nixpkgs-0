From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.authlib: 1.7.2 -> 1.8.0
Date: Fri, 23 Oct 2026 13:28:58 +0000
Message-ID: <568038.c6366013718@nixpkgs.nixlore.dev>
In-Reply-To: <568038@nixpkgs.nixlore.dev>
References: <568038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568038#issuecomment-6366013718
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-568038-to-release-26.05 origin/release-26.05
cd .worktree/backport-568038-to-release-26.05
git switch --create backport-568038-to-release-26.05
git cherry-pick -x 1a9ba8d7e0453bce35f153cbaa26120d79bdcb2e 7867ab22de0d4d2d1e384635171455f8a08dc2c4
```
