From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fittrackee: 1.3.3 -> 1.3.4
Date: Mon, 10 Aug 2026 02:01:20 +0000
Message-ID: <550914.c5235092987@nixpkgs.nixlore.dev>
In-Reply-To: <550914@nixpkgs.nixlore.dev>
References: <550914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550914#issuecomment-5235092987
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-550914-to-release-26.05 origin/release-26.05
cd .worktree/backport-550914-to-release-26.05
git switch --create backport-550914-to-release-26.05
git cherry-pick -x 48a71f0ee6bc51ab87a4ccbaf616b1756478188d
```
