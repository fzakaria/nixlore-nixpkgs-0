From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boringssl: 0.20260327.0 -> 0.20260413.0
Date: Sat, 18 Apr 2026 15:59:20 +0000
Message-ID: <510828.c4274052907@nixpkgs.nixlore.dev>
In-Reply-To: <510828@nixpkgs.nixlore.dev>
References: <510828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510828#issuecomment-4274052907
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-510828-to-release-25.11 origin/release-25.11
cd .worktree/backport-510828-to-release-25.11
git switch --create backport-510828-to-release-25.11
git cherry-pick -x 3c6388f43c1644d02ab5eb44831c61d94772ff74
```
