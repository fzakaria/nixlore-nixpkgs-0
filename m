From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mistune: 3.2.0 -> 3.2.1
Date: Wed, 27 May 2026 18:34:46 +0000
Message-ID: <524933.c4557507299@nixpkgs.nixlore.dev>
In-Reply-To: <524933@nixpkgs.nixlore.dev>
References: <524933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524933#issuecomment-4557507299
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.11
git worktree add -d .worktree/backport-524933-to-staging-25.11 origin/staging-25.11
cd .worktree/backport-524933-to-staging-25.11
git switch --create backport-524933-to-staging-25.11
git cherry-pick -x efdf5458bd1bbff0bb38dba4b05ac1766ecd9590
```
