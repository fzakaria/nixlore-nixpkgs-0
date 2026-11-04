From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lerc: 4.2.0 -> 4.3.0
Date: Wed, 04 Nov 2026 23:10:47 +0000
Message-ID: <582003.c6644590443@nixpkgs.nixlore.dev>
In-Reply-To: <582003@nixpkgs.nixlore.dev>
References: <582003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582003#issuecomment-6644590443
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-582003-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-582003-to-staging-26.05
git switch --create backport-582003-to-staging-26.05
git cherry-pick -x c8db46b8bbe71ee3fef5b41d64b6961e61106d9b
```
