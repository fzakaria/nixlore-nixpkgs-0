From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-unit: 2.35.0 -> 2.35.1
Date: Thu, 23 Jul 2026 13:11:04 +0000
Message-ID: <544852.c5058777813@nixpkgs.nixlore.dev>
In-Reply-To: <544852@nixpkgs.nixlore.dev>
References: <544852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544852#issuecomment-5058777813
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-544852-to-release-26.05 origin/release-26.05
cd .worktree/backport-544852-to-release-26.05
git switch --create backport-544852-to-release-26.05
git cherry-pick -x d73b733d20b0bc0386cb5aa368d908a06cc7f9fa
```
