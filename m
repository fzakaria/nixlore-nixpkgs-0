From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heisenbridge: 1.15.3 -> 1.15.4
Date: Sun, 05 Oct 2025 15:18:10 +0000
Message-ID: <448584.c3369126378@nixpkgs.nixlore.dev>
In-Reply-To: <448584@nixpkgs.nixlore.dev>
References: <448584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448584#issuecomment-3369126378
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-448584-to-release-25.05 origin/release-25.05
cd .worktree/backport-448584-to-release-25.05
git switch --create backport-448584-to-release-25.05
git cherry-pick -x 9449d16bf6fc91cfcc6b0eef0cf94072dbfd82d2
```
