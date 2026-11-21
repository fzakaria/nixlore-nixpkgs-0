From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dnspython: 2.9.0 -> 2.9.1
Date: Sat, 21 Nov 2026 05:28:27 +0000
Message-ID: <581860.c7057940669@nixpkgs.nixlore.dev>
In-Reply-To: <581860@nixpkgs.nixlore.dev>
References: <581860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581860#issuecomment-7057940669
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-581860-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-581860-to-staging-26.05
git switch --create backport-581860-to-staging-26.05
git cherry-pick -x 8fb7b3eace110935c3d762ec91ccd9c3bca5f069
```
