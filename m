From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: disable failing test on darwin
Date: Sat, 18 Oct 2025 07:37:03 +0000
Message-ID: <451788.c3417944032@nixpkgs.nixlore.dev>
In-Reply-To: <451788@nixpkgs.nixlore.dev>
References: <451788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451788#issuecomment-3417944032
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.05
git worktree add -d .worktree/backport-451788-to-staging-25.05 origin/staging-25.05
cd .worktree/backport-451788-to-staging-25.05
git switch --create backport-451788-to-staging-25.05
git cherry-pick -x b97f76c701b695802bda50fc65fb9f04bf08c37c
```
