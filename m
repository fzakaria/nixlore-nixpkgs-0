From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taler-wallet-core: update pnpm & fetcher versions
Date: Tue, 09 Jun 2026 16:56:03 +0000
Message-ID: <529956.c4662026162@nixpkgs.nixlore.dev>
In-Reply-To: <529956@nixpkgs.nixlore.dev>
References: <529956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529956#issuecomment-4662026162
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-529956-to-release-26.05 origin/release-26.05
cd .worktree/backport-529956-to-release-26.05
git switch --create backport-529956-to-release-26.05
git cherry-pick -x c5059c32b6c014e9d03c12121768942f2641af28
```
