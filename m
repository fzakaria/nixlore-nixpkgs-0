From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.qtile: 0.37.0 -> 0.37.1
Date: Sun, 20 Sep 2026 23:03:36 +0000
Message-ID: <565230.c5753313508@nixpkgs.nixlore.dev>
In-Reply-To: <565230@nixpkgs.nixlore.dev>
References: <565230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565230#issuecomment-5753313508
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-565230-to-release-26.05 origin/release-26.05
cd .worktree/backport-565230-to-release-26.05
git switch --create backport-565230-to-release-26.05
git cherry-pick -x ce2c0b681ad4c55deeedddd2d91a5d229b9b196c cddbaca6374bdfb38843f34f01946e175e1ecf17 8ebc2966aefc7e102cd6f87bd6ec2f5a7ba93de3
```
