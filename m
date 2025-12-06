From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.peewee: 3.18.2 -> 3.18.3
Date: Sat, 06 Dec 2025 20:16:34 +0000
Message-ID: <459632.c3621076512@nixpkgs.nixlore.dev>
In-Reply-To: <459632@nixpkgs.nixlore.dev>
References: <459632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459632#issuecomment-3621076512
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-459632-to-release-25.05 origin/release-25.05
cd .worktree/backport-459632-to-release-25.05
git switch --create backport-459632-to-release-25.05
git cherry-pick -x 88d4697005371f3111423430b0a8950d466cdc66
```
