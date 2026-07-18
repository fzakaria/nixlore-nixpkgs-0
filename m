From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qpwgraph: 1.0.2 -> 1.0.3
Date: Sat, 18 Jul 2026 08:39:06 +0000
Message-ID: <542012.c5010615257@nixpkgs.nixlore.dev>
In-Reply-To: <542012@nixpkgs.nixlore.dev>
References: <542012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542012#issuecomment-5010615257
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-542012-to-release-26.05 origin/release-26.05
cd .worktree/backport-542012-to-release-26.05
git switch --create backport-542012-to-release-26.05
git cherry-pick -x 72cda5d985e5ad32b2a02471122d884c8702c791
```
