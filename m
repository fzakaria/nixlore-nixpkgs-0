From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django_5: 5.2.18 -> 5.2.19
Date: Wed, 04 Nov 2026 09:52:49 +0000
Message-ID: <582887.c6627835830@nixpkgs.nixlore.dev>
In-Reply-To: <582887@nixpkgs.nixlore.dev>
References: <582887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582887#issuecomment-6627835830
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-582887-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-582887-to-staging-26.05
git switch --create backport-582887-to-staging-26.05
git cherry-pick -x 39b3e4ef581647d7e8430c6fdb457f4b1f742642
```
