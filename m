From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.yara-x: 1.6.0 -> 1.7.1
Date: Thu, 25 Sep 2025 16:00:43 +0000
Message-ID: <444514.c3334878168@nixpkgs.nixlore.dev>
In-Reply-To: <444514@nixpkgs.nixlore.dev>
References: <444514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444514#issuecomment-3334878168
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-444514-to-release-25.05 origin/release-25.05
cd .worktree/backport-444514-to-release-25.05
git switch --create backport-444514-to-release-25.05
git cherry-pick -x 627b79c1d3cd85488ad4ba34e1e24e0168b02ac3
```
