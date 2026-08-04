From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: 1.0.146 -> 1.0.152
Date: Tue, 04 Aug 2026 18:37:47 +0000
Message-ID: <542608.c5183142671@nixpkgs.nixlore.dev>
In-Reply-To: <542608@nixpkgs.nixlore.dev>
References: <542608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542608#issuecomment-5183142671
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-542608-to-release-26.05 origin/release-26.05
cd .worktree/backport-542608-to-release-26.05
git switch --create backport-542608-to-release-26.05
git cherry-pick -x c62a8ae7df9a2ad7866f5e4b3172f1bd29946bfe
```
