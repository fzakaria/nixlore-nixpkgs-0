From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] publicsuffix-list: 0-unstable-2026-06-24 -> 0-unstable-2026-07-25
Date: Sat, 01 Aug 2026 17:34:47 +0000
Message-ID: <546580.c5152577603@nixpkgs.nixlore.dev>
In-Reply-To: <546580@nixpkgs.nixlore.dev>
References: <546580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546580#issuecomment-5152577603
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-546580-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-546580-to-staging-26.05
git switch --create backport-546580-to-staging-26.05
git cherry-pick -x 6d89c1789da4b13f29fc590e2a33e2979b1889ac
```
