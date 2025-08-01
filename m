From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nightfox-gtk-theme: 0-unstable-2025-07-21 -> 0-unstable-2025-07-28
Date: Fri, 01 Aug 2025 11:04:17 +0000
Message-ID: <429675.c3144183927@nixpkgs.nixlore.dev>
In-Reply-To: <429675@nixpkgs.nixlore.dev>
References: <429675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429675#issuecomment-3144183927
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-429675-to-release-25.05 origin/release-25.05
cd .worktree/backport-429675-to-release-25.05
git switch --create backport-429675-to-release-25.05
git cherry-pick -x ec248b82aa7bdd7a14690975fe58eaadb694185a
```
