From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.starlette-admin: 0.17.1 -> 1.0.1
Date: Wed, 16 Sep 2026 20:40:26 +0000
Message-ID: <562924.c5704191369@nixpkgs.nixlore.dev>
In-Reply-To: <562924@nixpkgs.nixlore.dev>
References: <562924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562924#issuecomment-5704191369
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-562924-to-release-26.05 origin/release-26.05
cd .worktree/backport-562924-to-release-26.05
git switch --create backport-562924-to-release-26.05
git cherry-pick -x d9ec84a6d1dbee9e0ad247ed378a297dfcc43807
```
