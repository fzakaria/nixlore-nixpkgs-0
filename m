From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nsd: 4.15.0 -> 4.15.2
Date: Sun, 06 Sep 2026 18:17:02 +0000
Message-ID: <559204.c5561190470@nixpkgs.nixlore.dev>
In-Reply-To: <559204@nixpkgs.nixlore.dev>
References: <559204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559204#issuecomment-5561190470
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-559204-to-release-26.05 origin/release-26.05
cd .worktree/backport-559204-to-release-26.05
git switch --create backport-559204-to-release-26.05
git cherry-pick -x e7abad2faa3e5bfd7f66889949196add1236362a 0d0730957ee66aae508c884c63fa96e869631a5c
```
