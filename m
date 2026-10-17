From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepassxc: fix CVE-2026-69150
Date: Sat, 17 Oct 2026 08:22:01 +0000
Message-ID: <575169.c6231684558@nixpkgs.nixlore.dev>
In-Reply-To: <575169@nixpkgs.nixlore.dev>
References: <575169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575169#issuecomment-6231684558
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-575169-to-release-26.05 origin/release-26.05
cd .worktree/backport-575169-to-release-26.05
git switch --create backport-575169-to-release-26.05
git cherry-pick -x 1b2cf585dabdd27a02bfde2b1bba2194b6bb3f53
```
