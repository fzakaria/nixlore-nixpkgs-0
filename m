From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] immich: 1.137.3 -> 1.138.0
Date: Fri, 15 Aug 2025 19:38:38 +0000
Message-ID: <433868.c3192538729@nixpkgs.nixlore.dev>
In-Reply-To: <433868@nixpkgs.nixlore.dev>
References: <433868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433868#issuecomment-3192538729
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-433868-to-release-25.05 origin/release-25.05
cd .worktree/backport-433868-to-release-25.05
git switch --create backport-433868-to-release-25.05
git cherry-pick -x 3c9ef41380d654357f84d4d466585c7517eb88d0 c11ccf7f1a612ba6e74123f5484a215311f23e0d
```
