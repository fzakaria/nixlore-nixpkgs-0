From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llvmPackages_22.libclc: fix eval + build
Date: Tue, 07 Jul 2026 13:34:22 +0000
Message-ID: <535109.c4904386345@nixpkgs.nixlore.dev>
In-Reply-To: <535109@nixpkgs.nixlore.dev>
References: <535109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535109#issuecomment-4904386345
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-535109-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-535109-to-staging-26.05
git switch --create backport-535109-to-staging-26.05
git cherry-pick -x 2ce8cee0973ed577b01d688ae41c3a5eee280e5c 3605cd7b4275c84e56f9ce67c20dcc969f9d226d 4da4d4bc7bcb17ec91c2ab318ec8175bdf942ae6
```
