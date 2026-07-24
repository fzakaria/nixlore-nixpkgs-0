From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpstan: 2.1.56 -> 2.2.1
Date: Fri, 24 Jul 2026 12:39:51 +0000
Message-ID: <528232.c5069937821@nixpkgs.nixlore.dev>
In-Reply-To: <528232@nixpkgs.nixlore.dev>
References: <528232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528232#issuecomment-5069937821
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-528232-to-release-26.05 origin/release-26.05
cd .worktree/backport-528232-to-release-26.05
git switch --create backport-528232-to-release-26.05
git cherry-pick -x 4df285e6f43cb9a78a49fb380f0c2ae83992dd6a
```
