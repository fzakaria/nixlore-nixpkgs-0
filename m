From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_24: 24.22.3 -> 24.23.0
Date: Mon, 30 Nov 2026 23:44:29 +0000
Message-ID: <595837.c7295472717@nixpkgs.nixlore.dev>
In-Reply-To: <595837@nixpkgs.nixlore.dev>
References: <595837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595837#issuecomment-7295472717
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-595837-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-595837-to-staging-26.05
git switch --create backport-595837-to-staging-26.05
git cherry-pick -x 76415f4c8b23464200f5d14561a0f695a12515d2
```
