From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] angie: 1.11.3 -> 1.11.5
Date: Mon, 25 May 2026 01:15:28 +0000
Message-ID: <503732.c4530816623@nixpkgs.nixlore.dev>
In-Reply-To: <503732@nixpkgs.nixlore.dev>
References: <503732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503732#issuecomment-4530816623
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-503732-to-release-26.05 origin/release-26.05
cd .worktree/backport-503732-to-release-26.05
git switch --create backport-503732-to-release-26.05
git cherry-pick -x f1edd9ca124230187361286122e1becca17e6d51
```
