From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tinytag: 2.2.0 -> 2.2.1
Date: Wed, 01 Apr 2026 00:28:39 +0000
Message-ID: <502375.c4166581738@nixpkgs.nixlore.dev>
In-Reply-To: <502375@nixpkgs.nixlore.dev>
References: <502375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502375#issuecomment-4166581738
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.11
git worktree add -d .worktree/backport-502375-to-staging-25.11 origin/staging-25.11
cd .worktree/backport-502375-to-staging-25.11
git switch --create backport-502375-to-staging-25.11
git cherry-pick -x 37e849af60195e8c9c1f8f12cba0882154803a20
```
