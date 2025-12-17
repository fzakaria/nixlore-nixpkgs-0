From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPythonPackage: chore: remove unnecessary set update for `passthru` value
Date: Wed, 17 Dec 2025 22:08:09 +0000
Message-ID: <471681.c3667401610@nixpkgs.nixlore.dev>
In-Reply-To: <471681@nixpkgs.nixlore.dev>
References: <471681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471681#issuecomment-3667401610
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-471681-to-release-25.05 origin/release-25.05
cd .worktree/backport-471681-to-release-25.05
git switch --create backport-471681-to-release-25.05
git cherry-pick -x 353eec600b300fa8e6b67bf8ff14d7f38ab1cdf5
```
