From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.httpx2: 2.16.2 -> 2.18.1
Date: Wed, 09 Dec 2026 16:48:16 +0000
Message-ID: <599541.c7558800660@nixpkgs.nixlore.dev>
In-Reply-To: <599541@nixpkgs.nixlore.dev>
References: <599541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599541#issuecomment-7558800660
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-599541-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-599541-to-staging-26.05
git switch --create backport-599541-to-staging-26.05
git cherry-pick -x 203a23ce6a70d79e3c94f0eaaca189397bd1afc3 07c0a734b7f78b6e1e730808fd514c749c777163
```
