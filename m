From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libde265: 1.0.19 -> 1.1.0
Date: Thu, 04 Jun 2026 21:40:17 +0000
Message-ID: <526984.c4626308987@nixpkgs.nixlore.dev>
In-Reply-To: <526984@nixpkgs.nixlore.dev>
References: <526984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526984#issuecomment-4626308987
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-526984-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-526984-to-staging-26.05
git switch --create backport-526984-to-staging-26.05
git cherry-pick -x eb64ffdbce253915ec1e43f6f055cfbbab87d586
```
