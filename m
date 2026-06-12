From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.exllamav3: 0.0.39 -> 0.0.42
Date: Fri, 12 Jun 2026 22:54:31 +0000
Message-ID: <528897.c4696139958@nixpkgs.nixlore.dev>
In-Reply-To: <528897@nixpkgs.nixlore.dev>
References: <528897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528897#issuecomment-4696139958
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-528897-to-release-26.05 origin/release-26.05
cd .worktree/backport-528897-to-release-26.05
git switch --create backport-528897-to-release-26.05
git cherry-pick -x ee6663c2b1bada743b102c27a678cc636eaa8617
```
