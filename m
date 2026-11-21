From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {sdl3-,SDL2_}image: fix CVE-2026-117557
Date: Sat, 21 Nov 2026 21:39:35 +0000
Message-ID: <591411.c7069628783@nixpkgs.nixlore.dev>
In-Reply-To: <591411@nixpkgs.nixlore.dev>
References: <591411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591411#issuecomment-7069628783
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-591411-to-release-26.05 origin/release-26.05
cd .worktree/backport-591411-to-release-26.05
git switch --create backport-591411-to-release-26.05
git cherry-pick -x 7b556b533e8da8487a1b5b69c1e69902e0fdc78f 9def2611b43ddddf1ad09bf5e78bcfac62615349
```
