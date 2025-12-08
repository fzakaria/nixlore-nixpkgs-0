From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perfect_dark: 0-unstable-2025-11-23 -> 0-unstable-2025-12-07
Date: Mon, 08 Dec 2025 13:35:28 +0000
Message-ID: <468966.c3626981689@nixpkgs.nixlore.dev>
In-Reply-To: <468966@nixpkgs.nixlore.dev>
References: <468966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468966#issuecomment-3626981689
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-468966-to-release-25.11 origin/release-25.11
cd .worktree/backport-468966-to-release-25.11
git switch --create backport-468966-to-release-25.11
git cherry-pick -x 51c45818cab59c058a662a0bdbd884c1519ef856
```
