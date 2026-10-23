From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openclaw: 2026.10.3 -> 2026.10.5
Date: Fri, 23 Oct 2026 22:37:21 +0000
Message-ID: <576574.c6376119524@nixpkgs.nixlore.dev>
In-Reply-To: <576574@nixpkgs.nixlore.dev>
References: <576574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576574#issuecomment-6376119524
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-576574-to-release-26.05 origin/release-26.05
cd .worktree/backport-576574-to-release-26.05
git switch --create backport-576574-to-release-26.05
git cherry-pick -x 8db5f0f6e82c4f92fadb2d92632467b954d6d757
```
