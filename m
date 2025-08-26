From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nightfox-gtk-theme: 0-unstable-2025-07-28 -> 0-unstable-2025-08-21
Date: Tue, 26 Aug 2025 18:24:38 +0000
Message-ID: <437007.c3225253737@nixpkgs.nixlore.dev>
In-Reply-To: <437007@nixpkgs.nixlore.dev>
References: <437007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437007#issuecomment-3225253737
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-437007-to-release-25.05 origin/release-25.05
cd .worktree/backport-437007-to-release-25.05
git switch --create backport-437007-to-release-25.05
git cherry-pick -x 5b7cc7296b07259aac5d0aca6dd00c27551192c4
```
