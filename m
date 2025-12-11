From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ipython: 9.5.0 -> 9.7.0
Date: Thu, 11 Dec 2025 13:18:40 +0000
Message-ID: <466975.c3641888056@nixpkgs.nixlore.dev>
In-Reply-To: <466975@nixpkgs.nixlore.dev>
References: <466975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466975#issuecomment-3641888056
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.11
git worktree add -d .worktree/backport-466975-to-staging-25.11 origin/staging-25.11
cd .worktree/backport-466975-to-staging-25.11
git switch --create backport-466975-to-staging-25.11
git cherry-pick -x 42cd179abeb7e1ed053d64f89fffa89c11249b72
```
