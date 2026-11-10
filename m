From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.joserfc: 1.7.4 -> 1.7.7
Date: Tue, 10 Nov 2026 21:14:30 +0000
Message-ID: <584157.c6779436322@nixpkgs.nixlore.dev>
In-Reply-To: <584157@nixpkgs.nixlore.dev>
References: <584157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584157#issuecomment-6779436322
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-584157-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-584157-to-staging-26.05
git switch --create backport-584157-to-staging-26.05
git cherry-pick -x a6f369efd71ab10fe3a81e83af7cef5b1d7046df
```
