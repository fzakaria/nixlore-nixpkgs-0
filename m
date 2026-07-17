From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.beets: 2.11.0 -> 2.12.0
Date: Fri, 17 Jul 2026 11:17:55 +0000
Message-ID: <534285.c5002666507@nixpkgs.nixlore.dev>
In-Reply-To: <534285@nixpkgs.nixlore.dev>
References: <534285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534285#issuecomment-5002666507
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-534285-to-release-26.05 origin/release-26.05
cd .worktree/backport-534285-to-release-26.05
git switch --create backport-534285-to-release-26.05
git cherry-pick -x 59a92f1a19522afa0086ddeb74f883bde4e74b6f bc081a146c5e78a621812fd60fbb8562b797abf4 5f925d54e34935056037595ce8abbd7c0f90a7d7 9247d13ebfb15eed582dc49a7ae168aedb66fb06
```
