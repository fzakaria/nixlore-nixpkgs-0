From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux_xanmod, linux_xanmod_latest: 2025-12-18
Date: Sun, 28 Dec 2025 12:48:28 +0000
Message-ID: <472459.c3694722614@nixpkgs.nixlore.dev>
In-Reply-To: <472459@nixpkgs.nixlore.dev>
References: <472459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472459#issuecomment-3694722614
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-472459-to-release-25.05 origin/release-25.05
cd .worktree/backport-472459-to-release-25.05
git switch --create backport-472459-to-release-25.05
git cherry-pick -x 19298c32f004c2f31f803bf0c760c900abac56ce 76032e38a09ffddf006ca0dd7bff20d80441a246 723ea2adf21fca75215bbcb7d28063cdd5115f34
```
