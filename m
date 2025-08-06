From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydra: 0-unstable-2025-07-17 -> 0-unstable-2025-08-05
Date: Wed, 06 Aug 2025 18:51:11 +0000
Message-ID: <431256.c3161232002@nixpkgs.nixlore.dev>
In-Reply-To: <431256@nixpkgs.nixlore.dev>
References: <431256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431256#issuecomment-3161232002
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-431256-to-release-25.05 origin/release-25.05
cd .worktree/backport-431256-to-release-25.05
git switch --create backport-431256-to-release-25.05
git cherry-pick -x 20f9c6e28d164583f65b5a310a02624143578263
```
