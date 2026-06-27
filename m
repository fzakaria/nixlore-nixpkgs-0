From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rura: 1.5.0 -> 1.7.0
Date: Sat, 27 Jun 2026 22:00:41 +0000
Message-ID: <535841.c4822225228@nixpkgs.nixlore.dev>
In-Reply-To: <535841@nixpkgs.nixlore.dev>
References: <535841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535841#issuecomment-4822225228
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-535841-to-release-26.05 origin/release-26.05
cd .worktree/backport-535841-to-release-26.05
git switch --create backport-535841-to-release-26.05
git cherry-pick -x 4be720f49b6e8ec51f2e9c7fd992d0ade1ce7749
```
