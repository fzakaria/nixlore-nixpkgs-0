From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm.fetchDeps: assert fetcherVersion to only allow supported values
Date: Sun, 03 Aug 2025 12:19:48 +0000
Message-ID: <427828.c3148385073@nixpkgs.nixlore.dev>
In-Reply-To: <427828@nixpkgs.nixlore.dev>
References: <427828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427828#issuecomment-3148385073
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-427828-to-release-25.05 origin/release-25.05
cd .worktree/backport-427828-to-release-25.05
git switch --create backport-427828-to-release-25.05
git cherry-pick -x aeaaf47524d9eaf7bb524f6a534f057f83c4835e
```
