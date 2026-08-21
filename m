From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams-for-linux: Electron 41 -> 42
Date: Fri, 21 Aug 2026 19:47:43 +0000
Message-ID: <555121.c5374587462@nixpkgs.nixlore.dev>
In-Reply-To: <555121@nixpkgs.nixlore.dev>
References: <555121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555121#issuecomment-5374587462
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-555121-to-release-26.05 origin/release-26.05
cd .worktree/backport-555121-to-release-26.05
git switch --create backport-555121-to-release-26.05
git cherry-pick -x 6d31c123d47c41b210e400e00b73c34290e76d9a
```
