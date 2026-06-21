From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.joserfc: 1.6.1 -> 1.6.9
Date: Sun, 21 Jun 2026 02:14:01 +0000
Message-ID: <517993.c4760640710@nixpkgs.nixlore.dev>
In-Reply-To: <517993@nixpkgs.nixlore.dev>
References: <517993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517993#issuecomment-4760640710
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.11
git worktree add -d .worktree/backport-517993-to-staging-25.11 origin/staging-25.11
cd .worktree/backport-517993-to-staging-25.11
git switch --create backport-517993-to-staging-25.11
git cherry-pick -x 75f331ec360b55cb4793836ff1ded77b58fcd98c
```
