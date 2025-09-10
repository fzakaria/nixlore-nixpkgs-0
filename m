From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tautulli: 2.15.3 -> 2.16.0
Date: Wed, 10 Sep 2025 16:34:10 +0000
Message-ID: <441598.c3275694821@nixpkgs.nixlore.dev>
In-Reply-To: <441598@nixpkgs.nixlore.dev>
References: <441598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441598#issuecomment-3275694821
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-441598-to-release-25.05 origin/release-25.05
cd .worktree/backport-441598-to-release-25.05
git switch --create backport-441598-to-release-25.05
git cherry-pick -x 79a89d5f721a18a15fb99960674db45736b118c0
```
