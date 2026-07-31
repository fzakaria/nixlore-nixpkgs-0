From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rio-tiler: 9.4.0 -> 9.4.2
Date: Fri, 31 Jul 2026 08:25:35 +0000
Message-ID: <544839.c5140883882@nixpkgs.nixlore.dev>
In-Reply-To: <544839@nixpkgs.nixlore.dev>
References: <544839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544839#issuecomment-5140883882
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-544839-to-release-26.05 origin/release-26.05
cd .worktree/backport-544839-to-release-26.05
git switch --create backport-544839-to-release-26.05
git cherry-pick -x 6d5c548236fccc5a597a8edcfa51acac7269e4d5
```
