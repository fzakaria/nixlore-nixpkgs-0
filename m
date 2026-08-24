From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iptvnator: electron_41 -> electron_43
Date: Mon, 24 Aug 2026 06:31:05 +0000
Message-ID: <555320.c5391559274@nixpkgs.nixlore.dev>
In-Reply-To: <555320@nixpkgs.nixlore.dev>
References: <555320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555320#issuecomment-5391559274
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-555320-to-release-26.05 origin/release-26.05
cd .worktree/backport-555320-to-release-26.05
git switch --create backport-555320-to-release-26.05
git cherry-pick -x 11f9e8792a93b37fefcce523c0b6fe916966f432
```
