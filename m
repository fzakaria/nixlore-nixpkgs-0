From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustPlatform.fetchCargoVendor: de-duplicate git sources by selector
Date: Fri, 05 Jun 2026 21:28:26 +0000
Message-ID: <501979.c4635661757@nixpkgs.nixlore.dev>
In-Reply-To: <501979@nixpkgs.nixlore.dev>
References: <501979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501979#issuecomment-4635661757
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-501979-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-501979-to-staging-26.05
git switch --create backport-501979-to-staging-26.05
git cherry-pick -x 55b813b5d77c96dce549930e1449e902839a1bad 100e23324c871a3b9210bd50c59d4f22e6cc452c
```
