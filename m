From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freecad: 1.1.3 -> 1.1.4
Date: Wed, 30 Sep 2026 12:06:24 +0000
Message-ID: <568610.c5910960608@nixpkgs.nixlore.dev>
In-Reply-To: <568610@nixpkgs.nixlore.dev>
References: <568610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568610#issuecomment-5910960608
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-568610-to-release-26.05 origin/release-26.05
cd .worktree/backport-568610-to-release-26.05
git switch --create backport-568610-to-release-26.05
git cherry-pick -x 2f8d6e82f3fc15bc5af85c4bf4f41327e77dc74f
```
