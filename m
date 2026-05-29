From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wivrn: wrap dashboard with adb for wired functions
Date: Fri, 29 May 2026 06:16:53 +0000
Message-ID: <509067.c4571406302@nixpkgs.nixlore.dev>
In-Reply-To: <509067@nixpkgs.nixlore.dev>
References: <509067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509067#issuecomment-4571406302
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-509067-to-release-26.05 origin/release-26.05
cd .worktree/backport-509067-to-release-26.05
git switch --create backport-509067-to-release-26.05
git cherry-pick -x c1b7cc0456ef1b7a162c279fa0a15dec3bc3a436
```
