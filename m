From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_7_1: init at 7.1
Date: Sun, 14 Jun 2026 19:20:21 +0000
Message-ID: <531752.c4702786626@nixpkgs.nixlore.dev>
In-Reply-To: <531752@nixpkgs.nixlore.dev>
References: <531752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531752#issuecomment-4702786626
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-nixos-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-nixos-25.11
git worktree add -d .worktree/backport-531752-to-staging-nixos-25.11 origin/staging-nixos-25.11
cd .worktree/backport-531752-to-staging-nixos-25.11
git switch --create backport-531752-to-staging-nixos-25.11
git cherry-pick -x fe36669082caaefa96b0d9b67b7f4e22097bcb42
```
