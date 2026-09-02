From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm_11: 11.22.0 -> 11.25.0
Date: Wed, 02 Sep 2026 19:04:02 +0000
Message-ID: <556837.c5514842698@nixpkgs.nixlore.dev>
In-Reply-To: <556837@nixpkgs.nixlore.dev>
References: <556837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556837#issuecomment-5514842698
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-556837-to-release-26.05 origin/release-26.05
cd .worktree/backport-556837-to-release-26.05
git switch --create backport-556837-to-release-26.05
git cherry-pick -x cc5a6df10e79b66e0b4ec51b6001b5e43a32b6c0
```
