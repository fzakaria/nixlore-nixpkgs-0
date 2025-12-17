From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lctime: 0.0.26 -> 0.0.27
Date: Wed, 17 Dec 2025 13:29:46 +0000
Message-ID: <471226.c3665369020@nixpkgs.nixlore.dev>
In-Reply-To: <471226@nixpkgs.nixlore.dev>
References: <471226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471226#issuecomment-3665369020
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.05
git worktree add -d .worktree/backport-471226-to-staging-25.05 origin/staging-25.05
cd .worktree/backport-471226-to-staging-25.05
git switch --create backport-471226-to-staging-25.05
git cherry-pick -x e67ae02b83681a17601d639a45f4c7f96b168ebe
```
