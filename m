From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] panoply: 5.10.4 -> 5.10.5
Date: Mon, 07 Dec 2026 14:07:22 +0000
Message-ID: <598742.c7484553999@nixpkgs.nixlore.dev>
In-Reply-To: <598742@nixpkgs.nixlore.dev>
References: <598742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598742#issuecomment-7484553999
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-598742-to-release-26.11 origin/release-26.11
cd .worktree/backport-598742-to-release-26.11
git switch --create backport-598742-to-release-26.11
git cherry-pick -x 88d814baed3ada84d7dc68329b39324603564983
```
