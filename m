From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] img4tool: init at 217
Date: Thu, 21 Aug 2025 12:40:41 +0000
Message-ID: <426901.c3210439475@nixpkgs.nixlore.dev>
In-Reply-To: <426901@nixpkgs.nixlore.dev>
References: <426901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426901#issuecomment-3210439475
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-426901-to-release-25.05 origin/release-25.05
cd .worktree/backport-426901-to-release-25.05
git switch --create backport-426901-to-release-25.05
git cherry-pick -x 6ec037c83bf233e4212ca810638f25e4f1c1ee7c 42b7c0db9d42bca58aaf5e704966928338985a38 be94d3f8bfb17c7906915c494940820cb8d32d17
```
