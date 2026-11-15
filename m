From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcbor: 0.14.0 -> 0.14.1
Date: Sun, 15 Nov 2026 18:25:09 +0000
Message-ID: <588335.c6899144870@nixpkgs.nixlore.dev>
In-Reply-To: <588335@nixpkgs.nixlore.dev>
References: <588335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588335#issuecomment-6899144870
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-588335-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-588335-to-staging-26.05
git switch --create backport-588335-to-staging-26.05
git cherry-pick -x d6e9db5eb55311c6c29d92428fdc21b0ee4dc244
```
