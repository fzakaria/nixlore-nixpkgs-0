From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] warp-plus: 1.2.6 -> 1.2.6-unstable-2025-08-13
Date: Tue, 02 Sep 2025 04:13:53 +0000
Message-ID: <437862.c3243721100@nixpkgs.nixlore.dev>
In-Reply-To: <437862@nixpkgs.nixlore.dev>
References: <437862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437862#issuecomment-3243721100
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-437862-to-release-25.05 origin/release-25.05
cd .worktree/backport-437862-to-release-25.05
git switch --create backport-437862-to-release-25.05
git cherry-pick -x 943d380f81967b1c11a58e5eb400e21ab7c0a079 34a54d92acc74220e033e69234c0ee728ab0d667
```
