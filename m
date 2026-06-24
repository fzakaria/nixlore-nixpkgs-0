From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhcpcd: 10.3.1 -> 10.3.2
Date: Wed, 24 Jun 2026 12:23:36 +0000
Message-ID: <515127.c4789243145@nixpkgs.nixlore.dev>
In-Reply-To: <515127@nixpkgs.nixlore.dev>
References: <515127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515127#issuecomment-4789243145
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-nixos-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-nixos-25.11
git worktree add -d .worktree/backport-515127-to-staging-nixos-25.11 origin/staging-nixos-25.11
cd .worktree/backport-515127-to-staging-nixos-25.11
git switch --create backport-515127-to-staging-nixos-25.11
git cherry-pick -x 7086284f14d654d452f439e3968ee5964a1272b5
```
