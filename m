From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python314: 3.14.5 -> 3.14.6; python313: 3.13.13 -> 3.13.14
Date: Sat, 13 Jun 2026 18:47:27 +0000
Message-ID: <530773.c4699451162@nixpkgs.nixlore.dev>
In-Reply-To: <530773@nixpkgs.nixlore.dev>
References: <530773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530773#issuecomment-4699451162
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-530773-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-530773-to-staging-26.05
git switch --create backport-530773-to-staging-26.05
git cherry-pick -x 2c67d1303cc3b0d3afe90549d169c1ded72d5e2d 584d8c9e355d66259bc5d6627e8d8d034bee8897 efeb755073b9b5f58a34d9a3b609d9f178c9affb
```
