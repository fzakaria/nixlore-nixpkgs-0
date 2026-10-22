From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.aiohttp: 3.14.3 -> 3.14.5
Date: Thu, 22 Oct 2026 17:16:06 +0000
Message-ID: <572937.c6346758860@nixpkgs.nixlore.dev>
In-Reply-To: <572937@nixpkgs.nixlore.dev>
References: <572937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572937#issuecomment-6346758860
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-572937-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-572937-to-staging-26.05
git switch --create backport-572937-to-staging-26.05
git cherry-pick -x ebc35d0f070037d97b056c26e63913f6987093b3 e479c0576b5f9c8c3a8a0d7e770845515ccdfe05 c6d3418c766e8c616768c516d772400b5f718de2
```
