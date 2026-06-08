From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpPackages.composer: 2.10.0 -> 2.10.1
Date: Mon, 08 Jun 2026 20:57:40 +0000
Message-ID: <528026.c4653477862@nixpkgs.nixlore.dev>
In-Reply-To: <528026@nixpkgs.nixlore.dev>
References: <528026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528026#issuecomment-4653477862
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-528026-to-release-25.11 origin/release-25.11
cd .worktree/backport-528026-to-release-25.11
git switch --create backport-528026-to-release-25.11
git cherry-pick -x 4736e5e55f1130d80547d5049d8d835034f3a404
```
