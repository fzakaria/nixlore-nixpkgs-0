From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flyway: 12.11.0 -> 13.0.0
Date: Wed, 22 Jul 2026 22:06:02 +0000
Message-ID: <543799.c5052108533@nixpkgs.nixlore.dev>
In-Reply-To: <543799@nixpkgs.nixlore.dev>
References: <543799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543799#issuecomment-5052108533
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-543799-to-release-26.05 origin/release-26.05
cd .worktree/backport-543799-to-release-26.05
git switch --create backport-543799-to-release-26.05
git cherry-pick -x d73a035db12d6482d46774d62db47d66c666cb78
```
