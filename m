From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django: 5.2.19 -> 5.2.20
Date: Wed, 02 Dec 2026 16:03:02 +0000
Message-ID: <596675.c7351360962@nixpkgs.nixlore.dev>
In-Reply-To: <596675@nixpkgs.nixlore.dev>
References: <596675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596675#issuecomment-7351360962
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-596675-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-596675-to-staging-26.05
git switch --create backport-596675-to-staging-26.05
git cherry-pick -x 1508f7feffc07b80ee503812dba92b6ea76e69dd
```
