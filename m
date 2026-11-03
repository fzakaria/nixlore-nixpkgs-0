From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blockbench: 5.1.5 -> 5.1.6
Date: Tue, 03 Nov 2026 14:01:15 +0000
Message-ID: <547910.c6605808123@nixpkgs.nixlore.dev>
In-Reply-To: <547910@nixpkgs.nixlore.dev>
References: <547910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547910#issuecomment-6605808123
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-547910-to-release-26.05 origin/release-26.05
cd .worktree/backport-547910-to-release-26.05
git switch --create backport-547910-to-release-26.05
git cherry-pick -x 4523547408d91845bb484a513c1769de1d407520
```
