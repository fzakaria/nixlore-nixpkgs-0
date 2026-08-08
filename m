From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sub-store-frontend: 2.28.6 -> 2.29.8
Date: Sat, 08 Aug 2026 17:53:27 +0000
Message-ID: <547011.c5227371991@nixpkgs.nixlore.dev>
In-Reply-To: <547011@nixpkgs.nixlore.dev>
References: <547011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547011#issuecomment-5227371991
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-547011-to-release-26.05 origin/release-26.05
cd .worktree/backport-547011-to-release-26.05
git switch --create backport-547011-to-release-26.05
git cherry-pick -x 899216d88a972a2dd57aa0b6f6ab578903f8e0f3
```
