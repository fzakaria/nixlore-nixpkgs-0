From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] saga: 9.9.0 -> 9.9.1
Date: Thu, 24 Jul 2025 15:00:58 +0000
Message-ID: <428040.c3113814376@nixpkgs.nixlore.dev>
In-Reply-To: <428040@nixpkgs.nixlore.dev>
References: <428040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428040#issuecomment-3113814376
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-428040-to-release-25.05 origin/release-25.05
cd .worktree/backport-428040-to-release-25.05
git switch --create backport-428040-to-release-25.05
git cherry-pick -x fd46b00d17d25e9859f7c8e1c1ff2c2f6b419c21
```
