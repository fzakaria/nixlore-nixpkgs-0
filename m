From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.rtw88: 0-unstable-2025-07-13 -> 0-unstable-2025-08-09
Date: Thu, 14 Aug 2025 13:55:17 +0000
Message-ID: <429895.c3188549480@nixpkgs.nixlore.dev>
In-Reply-To: <429895@nixpkgs.nixlore.dev>
References: <429895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429895#issuecomment-3188549480
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-429895-to-release-25.05 origin/release-25.05
cd .worktree/backport-429895-to-release-25.05
git switch --create backport-429895-to-release-25.05
git cherry-pick -x 533f8105e16eb346916de5e2f8ebf5bd74531cf5
```
