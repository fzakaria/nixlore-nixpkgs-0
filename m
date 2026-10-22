From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm_10: 10.34.5 -> 10.34.7
Date: Thu, 22 Oct 2026 15:31:24 +0000
Message-ID: <575999.c6344613750@nixpkgs.nixlore.dev>
In-Reply-To: <575999@nixpkgs.nixlore.dev>
References: <575999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575999#issuecomment-6344613750
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-575999-to-release-26.05 origin/release-26.05
cd .worktree/backport-575999-to-release-26.05
git switch --create backport-575999-to-release-26.05
git cherry-pick -x 33d21c91ad21a90944b912afb8a2073644363515
```
