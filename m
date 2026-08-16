From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyarrow: use pure tzdata in tests
Date: Sun, 16 Aug 2026 16:26:00 +0000
Message-ID: <553144.c5308438248@nixpkgs.nixlore.dev>
In-Reply-To: <553144@nixpkgs.nixlore.dev>
References: <553144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553144#issuecomment-5308438248
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-553144-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-553144-to-staging-26.05
git switch --create backport-553144-to-staging-26.05
git cherry-pick -x e119515fbb4b58ffaa3239bac5450d542a60b297
```
