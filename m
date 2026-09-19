From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus: fix crashes with latest gtk
Date: Sat, 19 Sep 2026 15:44:07 +0000
Message-ID: <562818.c5743187778@nixpkgs.nixlore.dev>
In-Reply-To: <562818@nixpkgs.nixlore.dev>
References: <562818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562818#issuecomment-5743187778
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-562818-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-562818-to-staging-26.05
git switch --create backport-562818-to-staging-26.05
git cherry-pick -x 2fbdf98fbc09900ecc2526e8c0aa134e43745de2
```
