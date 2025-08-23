From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs_unstable: 2.3.3 -> 2.4.0-rc1
Date: Sat, 23 Aug 2025 04:06:48 +0000
Message-ID: <436038.c3216221619@nixpkgs.nixlore.dev>
In-Reply-To: <436038@nixpkgs.nixlore.dev>
References: <436038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436038#issuecomment-3216221619
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-436038-to-release-25.05 origin/release-25.05
cd .worktree/backport-436038-to-release-25.05
git switch --create backport-436038-to-release-25.05
git cherry-pick -x 235059aa6abf7566ac816ba943483e4d290d6c53
```
