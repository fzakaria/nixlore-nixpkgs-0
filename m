From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] talosctl: 1.13.8 -> 1.13.9
Date: Sat, 19 Sep 2026 08:36:22 +0000
Message-ID: <557597.c5740526024@nixpkgs.nixlore.dev>
In-Reply-To: <557597@nixpkgs.nixlore.dev>
References: <557597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557597#issuecomment-5740526024
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-557597-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-557597-to-staging-26.05
git switch --create backport-557597-to-staging-26.05
git cherry-pick -x 93d692653558285e225d3b577e02e7c019b75caf
```
