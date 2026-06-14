From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiohttp: 3.14.0 -> 3.14.1
Date: Sun, 14 Jun 2026 00:58:33 +0000
Message-ID: <529580.c4700280932@nixpkgs.nixlore.dev>
In-Reply-To: <529580@nixpkgs.nixlore.dev>
References: <529580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529580#issuecomment-4700280932
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.11
git worktree add -d .worktree/backport-529580-to-staging-25.11 origin/staging-25.11
cd .worktree/backport-529580-to-staging-25.11
git switch --create backport-529580-to-staging-25.11
git cherry-pick -x 2bb71590023462a801b3f3a6dab783b2556acbed
```
