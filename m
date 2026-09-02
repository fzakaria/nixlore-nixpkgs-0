From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] expat: 2.8.3 -> 2.8.4
Date: Wed, 02 Sep 2026 13:47:14 +0000
Message-ID: <558484.c5510557539@nixpkgs.nixlore.dev>
In-Reply-To: <558484@nixpkgs.nixlore.dev>
References: <558484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558484#issuecomment-5510557539
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-558484-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-558484-to-staging-26.05
git switch --create backport-558484-to-staging-26.05
git cherry-pick -x 28b73bb5f539323cef267d3d69c02ac59a73ce31
```
