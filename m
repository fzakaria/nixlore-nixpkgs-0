From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taze: bump to pnpm 11
Date: Sat, 11 Jul 2026 23:22:06 +0000
Message-ID: <529578.c4949129235@nixpkgs.nixlore.dev>
In-Reply-To: <529578@nixpkgs.nixlore.dev>
References: <529578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529578#issuecomment-4949129235
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-529578-to-release-26.05 origin/release-26.05
cd .worktree/backport-529578-to-release-26.05
git switch --create backport-529578-to-release-26.05
git cherry-pick -x 54d9241d9a142e11dca58ecb44d1bdbaf2929e9e
```
