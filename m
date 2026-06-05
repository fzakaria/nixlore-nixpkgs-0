From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perl: backport security fixes
Date: Fri, 05 Jun 2026 11:39:37 +0000
Message-ID: <528021.c4631229913@nixpkgs.nixlore.dev>
In-Reply-To: <528021@nixpkgs.nixlore.dev>
References: <528021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528021#issuecomment-4631229913
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.11
git worktree add -d .worktree/backport-528021-to-staging-25.11 origin/staging-25.11
cd .worktree/backport-528021-to-staging-25.11
git switch --create backport-528021-to-staging-25.11
git cherry-pick -x d59aeb80e50481c69e9535b6421c84a4a398531f
```
