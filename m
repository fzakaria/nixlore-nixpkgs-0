From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpg123: 1.33.6 -> 1.33.7
Date: Wed, 05 Aug 2026 20:31:43 +0000
Message-ID: <549313.c5197004507@nixpkgs.nixlore.dev>
In-Reply-To: <549313@nixpkgs.nixlore.dev>
References: <549313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549313#issuecomment-5197004507
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-549313-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-549313-to-staging-26.05
git switch --create backport-549313-to-staging-26.05
git cherry-pick -x 9e51429113d08bca9d502cb45bd010eaa29483a3
```
