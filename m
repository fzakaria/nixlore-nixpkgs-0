From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hoomd-blue: 2.3.4 -> 6.0.0, unbreak
Date: Wed, 17 Dec 2025 16:48:19 +0000
Message-ID: <448353.c3666231102@nixpkgs.nixlore.dev>
In-Reply-To: <448353@nixpkgs.nixlore.dev>
References: <448353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448353#issuecomment-3666231102
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-448353-to-release-25.05 origin/release-25.05
cd .worktree/backport-448353-to-release-25.05
git switch --create backport-448353-to-release-25.05
git cherry-pick -x 126d5152ba4356b8653ad065ebe268a787474937
```
