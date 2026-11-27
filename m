From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.mbp2018-bridge-drv: drop
Date: Fri, 27 Nov 2026 17:40:18 +0000
Message-ID: <593962.c7224660872@nixpkgs.nixlore.dev>
In-Reply-To: <593962@nixpkgs.nixlore.dev>
References: <593962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593962#issuecomment-7224660872
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-593962-to-release-26.05 origin/release-26.05
cd .worktree/backport-593962-to-release-26.05
git switch --create backport-593962-to-release-26.05
git cherry-pick -x 7bfb082fa691771120c8e60582a59657637d596d
```
