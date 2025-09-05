From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zenergy: 0-unstable-2025-04-15 -> 0-unstable-2025-08-31
Date: Fri, 05 Sep 2025 11:41:51 +0000
Message-ID: <439329.c3258054639@nixpkgs.nixlore.dev>
In-Reply-To: <439329@nixpkgs.nixlore.dev>
References: <439329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439329#issuecomment-3258054639
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-439329-to-release-25.05 origin/release-25.05
cd .worktree/backport-439329-to-release-25.05
git switch --create backport-439329-to-release-25.05
git cherry-pick -x fd11ad3d9b92a899c3bf4855f42dfba6fb120f71
```
