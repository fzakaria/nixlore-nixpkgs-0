From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python314: 3.14.6 -> 3.14.7; python313: 3.13.14 -> 3.13.15
Date: Wed, 05 Aug 2026 22:28:28 +0000
Message-ID: <549583.c5198118899@nixpkgs.nixlore.dev>
In-Reply-To: <549583@nixpkgs.nixlore.dev>
References: <549583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549583#issuecomment-5198118899
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-549583-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-549583-to-staging-26.05
git switch --create backport-549583-to-staging-26.05
git cherry-pick -x 0ef9e3a24027db909c89c6df6b14366dadd736e3 f392f19a940905d33402d498ed578ec0d6320694
```
