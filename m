From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linphonePackages: revert to cached version
Date: Mon, 22 Dec 2025 11:25:48 +0000
Message-ID: <472359.c3681656949@nixpkgs.nixlore.dev>
In-Reply-To: <472359@nixpkgs.nixlore.dev>
References: <472359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472359#issuecomment-3681656949
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-472359-to-release-25.11 origin/release-25.11
cd .worktree/backport-472359-to-release-25.11
git switch --create backport-472359-to-release-25.11
git cherry-pick -x 0f5fc4be05a0ef59b6d72e50c507661cb5ec493d 526c0df8234ec5d570cbadf9172959c079e6eccb
```
