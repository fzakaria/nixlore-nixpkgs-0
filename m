From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.slowapi: backport starlette 1.0 compat
Date: Mon, 22 Jun 2026 13:03:41 +0000
Message-ID: <534243.c4768576585@nixpkgs.nixlore.dev>
In-Reply-To: <534243@nixpkgs.nixlore.dev>
References: <534243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534243#issuecomment-4768576585
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-534243-to-release-26.05 origin/release-26.05
cd .worktree/backport-534243-to-release-26.05
git switch --create backport-534243-to-release-26.05
git cherry-pick -x 3385604a842cf64eb946c2e4e224a26575865e47
```
