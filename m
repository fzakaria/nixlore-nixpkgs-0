From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci: add llakala as codeowner of performance-critical files
Date: Tue, 15 Sep 2026 01:14:11 +0000
Message-ID: <535031.c5673166880@nixpkgs.nixlore.dev>
In-Reply-To: <535031@nixpkgs.nixlore.dev>
References: <535031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535031#issuecomment-5673166880
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-535031-to-release-26.05 origin/release-26.05
cd .worktree/backport-535031-to-release-26.05
git switch --create backport-535031-to-release-26.05
git cherry-pick -x 92a06e9bbaf8bfb8e2e3da9f3cbfa4c546dd1183 03dfff6fc20940d24bb63f67f4136762a32fd7c0
```
