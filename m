From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/bot: fix permission in test workflow
Date: Sat, 01 Nov 2025 18:02:18 +0000
Message-ID: <457575.c3476630560@nixpkgs.nixlore.dev>
In-Reply-To: <457575@nixpkgs.nixlore.dev>
References: <457575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457575#issuecomment-3476630560
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-457575-to-release-25.05 origin/release-25.05
cd .worktree/backport-457575-to-release-25.05
git switch --create backport-457575-to-release-25.05
git cherry-pick -x 77a3b006cd6154ab2c3590c1d8229669e9f66265 421974863f031fef03690906c2897483f60eccec
```
