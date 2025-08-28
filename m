From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newsflash: fix cross compilation
Date: Thu, 28 Aug 2025 21:34:08 +0000
Message-ID: <437702.c3235006035@nixpkgs.nixlore.dev>
In-Reply-To: <437702@nixpkgs.nixlore.dev>
References: <437702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437702#issuecomment-3235006035
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-437702-to-release-25.05 origin/release-25.05
cd .worktree/backport-437702-to-release-25.05
git switch --create backport-437702-to-release-25.05
git cherry-pick -x 0453c58e9acf42c4ba52f3fda21d7e51139c0141
```
