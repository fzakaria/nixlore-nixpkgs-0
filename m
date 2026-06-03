From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gmic: 3.6.3 -> 3.7.6
Date: Wed, 03 Jun 2026 10:14:20 +0000
Message-ID: <526547.c4611270399@nixpkgs.nixlore.dev>
In-Reply-To: <526547@nixpkgs.nixlore.dev>
References: <526547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526547#issuecomment-4611270399
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-526547-to-release-25.11 origin/release-25.11
cd .worktree/backport-526547-to-release-25.11
git switch --create backport-526547-to-release-25.11
git cherry-pick -x 42b75c879b895b41210ff517efeb1ef66582e3fa 303cc4174c55aa454744cbef482a5a685b082aa4
```
