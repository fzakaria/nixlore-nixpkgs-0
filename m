From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] expat: 2.8.2 -> 2.8.3
Date: Tue, 11 Aug 2026 22:22:04 +0000
Message-ID: <551327.c5259528204@nixpkgs.nixlore.dev>
In-Reply-To: <551327@nixpkgs.nixlore.dev>
References: <551327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551327#issuecomment-5259528204
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-551327-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-551327-to-staging-26.05
git switch --create backport-551327-to-staging-26.05
git cherry-pick -x 49076b4ec84292406e66262a7ed7d028dcfe6a6c
```
