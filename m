From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocqPackages.{mathcomp-word,ITree}: enable for recent versions of Rocq
Date: Tue, 25 Aug 2026 11:39:04 +0000
Message-ID: <556108.c5409815667@nixpkgs.nixlore.dev>
In-Reply-To: <556108@nixpkgs.nixlore.dev>
References: <556108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556108#issuecomment-5409815667
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-556108-to-release-26.05 origin/release-26.05
cd .worktree/backport-556108-to-release-26.05
git switch --create backport-556108-to-release-26.05
git cherry-pick -x 9ad1af907307f832a516caf0574545d0d90e7172 829bbb6005a033fe295dd679aaffba67bdfd575a
```
