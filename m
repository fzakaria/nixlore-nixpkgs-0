From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liferea: 1.16.12 -> 1.16.14
Date: Thu, 20 Aug 2026 13:37:17 +0000
Message-ID: <549985.c5356650951@nixpkgs.nixlore.dev>
In-Reply-To: <549985@nixpkgs.nixlore.dev>
References: <549985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549985#issuecomment-5356650951
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-549985-to-release-26.05 origin/release-26.05
cd .worktree/backport-549985-to-release-26.05
git switch --create backport-549985-to-release-26.05
git cherry-pick -x dca58b1b83a0c751a113f70ce868c24524d71c65
```
