From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codex-acp: fix eval on unsupported systems
Date: Tue, 18 Aug 2026 21:07:31 +0000
Message-ID: <553787.c5334071763@nixpkgs.nixlore.dev>
In-Reply-To: <553787@nixpkgs.nixlore.dev>
References: <553787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553787#issuecomment-5334071763
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-553787-to-release-26.05 origin/release-26.05
cd .worktree/backport-553787-to-release-26.05
git switch --create backport-553787-to-release-26.05
git cherry-pick -x 5f6485cac4cfadc7787de6a7c1d9c2f8bd7f65b5
```
