From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] models-dev: 0-unstable-2025-07-14 -> 0-unstable-2025-07-16
Date: Sat, 19 Jul 2025 10:42:28 +0000
Message-ID: <426050.c3092269894@nixpkgs.nixlore.dev>
In-Reply-To: <426050@nixpkgs.nixlore.dev>
References: <426050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426050#issuecomment-3092269894
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-426050-to-release-25.05 origin/release-25.05
cd .worktree/backport-426050-to-release-25.05
git switch --create backport-426050-to-release-25.05
git cherry-pick -x 30f54df56cd4521753c8c10edb423b0714fdc574
```
