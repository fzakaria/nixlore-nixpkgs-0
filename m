From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lixPackageSets.git.lix: 2.95.0-pre-20260103 -> 2.96.0-pre-20260317
Date: Fri, 20 Mar 2026 10:39:54 +0000
Message-ID: <498762.c4097146894@nixpkgs.nixlore.dev>
In-Reply-To: <498762@nixpkgs.nixlore.dev>
References: <498762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498762#issuecomment-4097146894
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-498762-to-release-25.11 origin/release-25.11
cd .worktree/backport-498762-to-release-25.11
git switch --create backport-498762-to-release-25.11
git cherry-pick -x 97031ddcc55f78de7adac2bd8429126deab6e97e
```
