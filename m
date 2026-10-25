From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.isFunction, lib.functionArgs: fix correctness when taking nested functors
Date: Sun, 25 Oct 2026 15:01:18 +0000
Message-ID: <574597.c6399226822@nixpkgs.nixlore.dev>
In-Reply-To: <574597@nixpkgs.nixlore.dev>
References: <574597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574597#issuecomment-6399226822
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-574597-to-release-26.05 origin/release-26.05
cd .worktree/backport-574597-to-release-26.05
git switch --create backport-574597-to-release-26.05
git cherry-pick -x 85effadebf5e54101ad8dde09358d970b3758741 653dd12f1ca0cea9557bdf1fddb01d2fbf534248
```
