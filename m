From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cups: 2.4.20 -> 2.4.21
Date: Wed, 09 Dec 2026 22:41:06 +0000
Message-ID: <599600.c7568270009@nixpkgs.nixlore.dev>
In-Reply-To: <599600@nixpkgs.nixlore.dev>
References: <599600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599600#issuecomment-7568270009
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-nixos-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-nixos-26.05
git worktree add -d .worktree/backport-599600-to-staging-nixos-26.05 origin/staging-nixos-26.05
cd .worktree/backport-599600-to-staging-nixos-26.05
git switch --create backport-599600-to-staging-nixos-26.05
git cherry-pick -x 65ec1abce5c2d14db8e011200b5f5f27417299c2 1b7c8fa0cb775233ad0316f3e50320fd34df898e 84f8cabf7aeff6f996cb3d18c28cb8a0b8aba692 2abc4c13627745729ec51105a40c6446d13a12e9 a7e8b8436d939f458c5995a24cfce35d1275b178
```
