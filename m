From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _20kly: 1.5.0 -> 1.5.2
Date: Sun, 29 Mar 2026 11:18:20 +0000
Message-ID: <504612.c4149935395@nixpkgs.nixlore.dev>
In-Reply-To: <504612@nixpkgs.nixlore.dev>
References: <504612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504612#issuecomment-4149935395
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-504612-to-release-25.11 origin/release-25.11
cd .worktree/backport-504612-to-release-25.11
git switch --create backport-504612-to-release-25.11
git cherry-pick -x 72f9a11b6fc2a96cf42ef54bc8a4409092110a13
```
