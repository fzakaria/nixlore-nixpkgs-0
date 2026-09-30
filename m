From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] _1password-cli: 2.34.1 -> 2.38.1
Date: Wed, 30 Sep 2026 21:30:23 +0000
Message-ID: <551326.c5920075269@nixpkgs.nixlore.dev>
In-Reply-To: <551326@nixpkgs.nixlore.dev>
References: <551326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551326#issuecomment-5920075269
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-551326-to-release-26.05 origin/release-26.05
cd .worktree/backport-551326-to-release-26.05
git switch --create backport-551326-to-release-26.05
git cherry-pick -x b0879b5ee1dd34a42d24a60529d37a5bed453e0f 8c280ec3325194becbd3acb37f549d09d59b78f5
```
