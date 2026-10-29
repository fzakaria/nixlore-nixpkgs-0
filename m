From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: 8.31.0 -> 8.32.0
Date: Thu, 29 Oct 2026 22:02:06 +0000
Message-ID: <579907.c6509340707@nixpkgs.nixlore.dev>
In-Reply-To: <579907@nixpkgs.nixlore.dev>
References: <579907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579907#issuecomment-6509340707
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-579907-to-release-26.05 origin/release-26.05
cd .worktree/backport-579907-to-release-26.05
git switch --create backport-579907-to-release-26.05
git cherry-pick -x 6d59904453e14dee317371e3d2ccb43183a554e5
```
