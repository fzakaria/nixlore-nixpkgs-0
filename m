From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] iocaine: 3.5.1 -> 3.6.0; nam-shub-of-enki: 0-unstable-2026-08-16 -> 0-unstable-2026-11-13
Date: Mon, 30 Nov 2026 10:49:11 +0000
Message-ID: <594673.c7276121128@nixpkgs.nixlore.dev>
In-Reply-To: <594673@nixpkgs.nixlore.dev>
References: <594673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594673#issuecomment-7276121128
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-594673-to-release-26.05 origin/release-26.05
cd .worktree/backport-594673-to-release-26.05
git switch --create backport-594673-to-release-26.05
git cherry-pick -x 191d2c532e7434567a9b165a396763a77a652bf2 6d785ad1d0a1426caaaa91d354a5a41d1e28fa3a 948384ab3c182efcf1c9117710c0559c783f3d27 9f8a4dd9bb81d6a7648a2fc797cc9d6fffd1cd3b 60a533607cab40eb211fd373618803e341178e55 3cfa089bf5d4fac0dfba566dca5b014dc664f432
```
