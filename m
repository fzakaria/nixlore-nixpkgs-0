From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fluxcd: 2.8.5 -> 2.8.6
Date: Wed, 29 Apr 2026 15:39:26 +0000
Message-ID: <514702.c4345246301@nixpkgs.nixlore.dev>
In-Reply-To: <514702@nixpkgs.nixlore.dev>
References: <514702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514702#issuecomment-4345246301
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-514702-to-release-25.11 origin/release-25.11
cd .worktree/backport-514702-to-release-25.11
git switch --create backport-514702-to-release-25.11
git cherry-pick -x 4919a520eebfdc0d821152a0ab03b4b8e6b303a7 054bcd40ada56e3b53e0b6e378774e6ca00e6334
```
