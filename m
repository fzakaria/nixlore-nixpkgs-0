From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webkitgtk_6_0: 2.54.0 -> 2.54.1
Date: Sat, 03 Oct 2026 12:12:52 +0000
Message-ID: <569723.c5969042275@nixpkgs.nixlore.dev>
In-Reply-To: <569723@nixpkgs.nixlore.dev>
References: <569723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569723#issuecomment-5969042275
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-569723-to-release-26.05 origin/release-26.05
cd .worktree/backport-569723-to-release-26.05
git switch --create backport-569723-to-release-26.05
git cherry-pick -x 6184046353357233a1bfa23168d09eef5c7caea6 03c321ac5653650b2d2c1f25fa510cd7802ff72d
```
