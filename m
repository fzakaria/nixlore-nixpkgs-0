From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snes9x: patch CVE-2026-134856; libretro.snes9x: 0-unstable-2026-09-24 -> 0-unstable-2026-12-04
Date: Sat, 05 Dec 2026 00:42:37 +0000
Message-ID: <593317.c7428551969@nixpkgs.nixlore.dev>
In-Reply-To: <593317@nixpkgs.nixlore.dev>
References: <593317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593317#issuecomment-7428551969
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-593317-to-release-26.05 origin/release-26.05
cd .worktree/backport-593317-to-release-26.05
git switch --create backport-593317-to-release-26.05
git cherry-pick -x 68f5bae2196025dfd1a2a24afea67c0687d3c107 cd9fde8a305c7c580337cf6bddfe183011791778
```
