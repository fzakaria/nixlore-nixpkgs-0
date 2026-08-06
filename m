From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mcp: 1.27.1 -> 1.29.0
Date: Thu, 06 Aug 2026 23:33:29 +0000
Message-ID: <549359.c5209953702@nixpkgs.nixlore.dev>
In-Reply-To: <549359@nixpkgs.nixlore.dev>
References: <549359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549359#issuecomment-5209953702
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-549359-to-release-26.05 origin/release-26.05
cd .worktree/backport-549359-to-release-26.05
git switch --create backport-549359-to-release-26.05
git cherry-pick -x 28c95d393d821210e6dde5a4e6e44b53d54f2e19
```
