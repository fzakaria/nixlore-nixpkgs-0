From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_{18,19,20,21,22}.libllvm: backport Darwin triple parsing
Date: Mon, 24 Aug 2026 11:04:46 +0000
Message-ID: <552069.c5394322501@nixpkgs.nixlore.dev>
In-Reply-To: <552069@nixpkgs.nixlore.dev>
References: <552069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552069#issuecomment-5394322501
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-552069-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-552069-to-staging-26.05
git switch --create backport-552069-to-staging-26.05
git cherry-pick -x 6fb7a4dc0c9ba446ba0968bd046601a2e5903571 dca5964503eceb5695619b2ee84b94536e5028ee
```
