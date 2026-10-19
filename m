From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: 8.29.0 -> 8.31.0
Date: Mon, 19 Oct 2026 14:38:36 +0000
Message-ID: <574866.c6269855564@nixpkgs.nixlore.dev>
In-Reply-To: <574866@nixpkgs.nixlore.dev>
References: <574866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574866#issuecomment-6269855564
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-574866-to-release-26.05 origin/release-26.05
cd .worktree/backport-574866-to-release-26.05
git switch --create backport-574866-to-release-26.05
git cherry-pick -x fc72135e07745a3bb63fbe85c2c8a4a41519d327
```
