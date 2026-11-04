From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsoup_3: 3.8.0 -> 3.8.1
Date: Wed, 04 Nov 2026 16:09:16 +0000
Message-ID: <581993.c6635596402@nixpkgs.nixlore.dev>
In-Reply-To: <581993@nixpkgs.nixlore.dev>
References: <581993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581993#issuecomment-6635596402
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-581993-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-581993-to-staging-26.05
git switch --create backport-581993-to-staging-26.05
git cherry-pick -x 71207071a0ea821bf1569d4bbe031f397e215ae3
```
