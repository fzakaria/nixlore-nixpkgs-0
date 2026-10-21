From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tabularis: 0.22.0 -> 0.28.0
Date: Wed, 21 Oct 2026 08:20:08 +0000
Message-ID: <574195.c6311419775@nixpkgs.nixlore.dev>
In-Reply-To: <574195@nixpkgs.nixlore.dev>
References: <574195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574195#issuecomment-6311419775
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-574195-to-release-26.05 origin/release-26.05
cd .worktree/backport-574195-to-release-26.05
git switch --create backport-574195-to-release-26.05
git cherry-pick -x b67ec07c334c8377a8f58a2c6718997aef8e6531
```
