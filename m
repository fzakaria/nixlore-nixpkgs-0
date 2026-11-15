From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tpm2-tss: 4.2.1 -> 4.2.2
Date: Sun, 15 Nov 2026 18:23:32 +0000
Message-ID: <588420.c6899124569@nixpkgs.nixlore.dev>
In-Reply-To: <588420@nixpkgs.nixlore.dev>
References: <588420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588420#issuecomment-6899124569
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-588420-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-588420-to-staging-26.05
git switch --create backport-588420-to-staging-26.05
git cherry-pick -x 47b35989832c134a1d79a64587c2f04f1bcf7e5a 77816dbc8bf63be6ec06f5092d7b5e58ceca2173
```
