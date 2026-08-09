From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adminneo: 5.5.0 -> 5.5.1
Date: Sun, 09 Aug 2026 13:14:45 +0000
Message-ID: <550770.c5231706409@nixpkgs.nixlore.dev>
In-Reply-To: <550770@nixpkgs.nixlore.dev>
References: <550770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550770#issuecomment-5231706409
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-550770-to-release-26.05 origin/release-26.05
cd .worktree/backport-550770-to-release-26.05
git switch --create backport-550770-to-release-26.05
git cherry-pick -x 0bf60bde36c22463259f821e4702f56135d35e56
```
