From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/eval: fix compare job not running
Date: Tue, 12 Aug 2025 09:06:48 +0000
Message-ID: <433043.c3178426050@nixpkgs.nixlore.dev>
In-Reply-To: <433043@nixpkgs.nixlore.dev>
References: <433043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433043#issuecomment-3178426050
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-433043-to-release-25.05 origin/release-25.05
cd .worktree/backport-433043-to-release-25.05
git switch --create backport-433043-to-release-25.05
git cherry-pick -x 267d5cdf64d05e22e8357a8971c44c94cc872aed
```
