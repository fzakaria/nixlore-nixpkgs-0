From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atlantis: 0.48.2 -> 0.49.0
Date: Thu, 29 Oct 2026 22:28:15 +0000
Message-ID: <578813.c6509837628@nixpkgs.nixlore.dev>
In-Reply-To: <578813@nixpkgs.nixlore.dev>
References: <578813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578813#issuecomment-6509837628
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-578813-to-release-26.05 origin/release-26.05
cd .worktree/backport-578813-to-release-26.05
git switch --create backport-578813-to-release-26.05
git cherry-pick -x 3e100ffe12f80ce1badd2b47cc21e36bbfff100c
```
