From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prisma_7, prisma-engines_7: 7.2.0 -> 7.3.0
Date: Fri, 20 Feb 2026 11:54:45 +0000
Message-ID: <482372.c3933602464@nixpkgs.nixlore.dev>
In-Reply-To: <482372@nixpkgs.nixlore.dev>
References: <482372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482372#issuecomment-3933602464
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-482372-to-release-25.11 origin/release-25.11
cd .worktree/backport-482372-to-release-25.11
git switch --create backport-482372-to-release-25.11
git cherry-pick -x 815c8133078f8125200e4d0ef25ba1dc94bc73c8
```
