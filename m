From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python314: 3.14.10 -> 3.14.11; python315: 3.15.2 -> 3.15.3
Date: Wed, 09 Dec 2026 09:31:28 +0000
Message-ID: <599539.c7546601052@nixpkgs.nixlore.dev>
In-Reply-To: <599539@nixpkgs.nixlore.dev>
References: <599539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599539#issuecomment-7546601052
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-599539-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-599539-to-staging-26.05
git switch --create backport-599539-to-staging-26.05
git cherry-pick -x 05c4409a16a31c807ff32e3c17b09a724ffc7c7f d6382c476c3dc20ef0578f2da164202c507b263a
```
