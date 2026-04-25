From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pygments: 2.19.2 -> 2.20.0
Date: Sat, 25 Apr 2026 01:15:08 +0000
Message-ID: <504914.c4317329982@nixpkgs.nixlore.dev>
In-Reply-To: <504914@nixpkgs.nixlore.dev>
References: <504914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504914#issuecomment-4317329982
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.11
git worktree add -d .worktree/backport-504914-to-staging-25.11 origin/staging-25.11
cd .worktree/backport-504914-to-staging-25.11
git switch --create backport-504914-to-staging-25.11
git cherry-pick -x fb7d51fc8529d4f4b813a222e0e4494ab5964a28
```
