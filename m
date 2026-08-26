From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spade: 0.19.0 -> 0.20.0
Date: Wed, 26 Aug 2026 10:39:15 +0000
Message-ID: <555880.c5424116648@nixpkgs.nixlore.dev>
In-Reply-To: <555880@nixpkgs.nixlore.dev>
References: <555880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555880#issuecomment-5424116648
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-555880-to-release-26.05 origin/release-26.05
cd .worktree/backport-555880-to-release-26.05
git switch --create backport-555880-to-release-26.05
git cherry-pick -x 2de58f2ed27cd63b16b97bb3c9d8fde04b3525a8 038c640e7abca63731eccd8b1061a78ba3f3ee62
```
