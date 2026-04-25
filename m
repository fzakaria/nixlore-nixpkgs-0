From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deezer-desktop: 7.1.150 -> 7.1.170
Date: Sat, 25 Apr 2026 23:20:45 +0000
Message-ID: <513505.c4320789823@nixpkgs.nixlore.dev>
In-Reply-To: <513505@nixpkgs.nixlore.dev>
References: <513505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513505#issuecomment-4320789823
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-513505-to-release-25.11 origin/release-25.11
cd .worktree/backport-513505-to-release-25.11
git switch --create backport-513505-to-release-25.11
git cherry-pick -x 76ed5b15d6e707a4e1a7c210258b4be19f98bfa8
```
