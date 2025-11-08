From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] SDL_image: 1.2.12-unstable-2025-06-15 -> 1.2.12-unstable-2025-11-06
Date: Sat, 08 Nov 2025 12:55:18 +0000
Message-ID: <459728.c3506522940@nixpkgs.nixlore.dev>
In-Reply-To: <459728@nixpkgs.nixlore.dev>
References: <459728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459728#issuecomment-3506522940
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-459728-to-release-25.05 origin/release-25.05
cd .worktree/backport-459728-to-release-25.05
git switch --create backport-459728-to-release-25.05
git cherry-pick -x 16608c6329b6f52a29c801cb648adfa4ad5eff43 8dc52c844c5dcdf385a267f00ca422baeeeeacf5
```
