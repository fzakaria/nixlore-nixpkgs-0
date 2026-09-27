From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cockpit-machines: 355 -> 357
Date: Sun, 27 Sep 2026 11:40:49 +0000
Message-ID: <560112.c5855506734@nixpkgs.nixlore.dev>
In-Reply-To: <560112@nixpkgs.nixlore.dev>
References: <560112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560112#issuecomment-5855506734
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-560112-to-release-26.05 origin/release-26.05
cd .worktree/backport-560112-to-release-26.05
git switch --create backport-560112-to-release-26.05
git cherry-pick -x cd7c88460db40f6ca6245d3515857090295ff015
```
