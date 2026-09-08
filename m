From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove `optional cond [...]`
Date: Tue, 08 Sep 2026 23:58:31 +0000
Message-ID: <560097.c5593608231@nixpkgs.nixlore.dev>
In-Reply-To: <560097@nixpkgs.nixlore.dev>
References: <560097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560097#issuecomment-5593608231
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-560097-to-release-26.05 origin/release-26.05
cd .worktree/backport-560097-to-release-26.05
git switch --create backport-560097-to-release-26.05
git cherry-pick -x a6479a6e32120bf4c7ba38dc7dcac88f80527385
```
