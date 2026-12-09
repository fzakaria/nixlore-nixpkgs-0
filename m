From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.filelock: 4.2.6 -> 4.3.3
Date: Wed, 09 Dec 2026 16:48:07 +0000
Message-ID: <599549.c7558796345@nixpkgs.nixlore.dev>
In-Reply-To: <599549@nixpkgs.nixlore.dev>
References: <599549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599549#issuecomment-7558796345
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-599549-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-599549-to-staging-26.05
git switch --create backport-599549-to-staging-26.05
git cherry-pick -x 29b9e06315723d5c025119c46fcfb59e12a4197f
```
