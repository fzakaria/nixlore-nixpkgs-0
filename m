From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ananicy-rules-cachyos: 0-unstable-2025-07-06 -> 0-unstable-2025-08-06
Date: Thu, 07 Aug 2025 13:24:24 +0000
Message-ID: <431608.c3164198060@nixpkgs.nixlore.dev>
In-Reply-To: <431608@nixpkgs.nixlore.dev>
References: <431608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431608#issuecomment-3164198060
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-431608-to-release-25.05 origin/release-25.05
cd .worktree/backport-431608-to-release-25.05
git switch --create backport-431608-to-release-25.05
git cherry-pick -x 5db8ee9dbd4d2b394a408c74527968e7a09b0747
```
