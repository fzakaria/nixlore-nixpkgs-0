From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] leanify: 0.4.3-unstable-2025-12-12 -> 0.4.3-unstable-2026-06-05
Date: Sun, 07 Jun 2026 23:12:16 +0000
Message-ID: <528789.c4644385275@nixpkgs.nixlore.dev>
In-Reply-To: <528789@nixpkgs.nixlore.dev>
References: <528789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528789#issuecomment-4644385275
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-528789-to-release-26.05 origin/release-26.05
cd .worktree/backport-528789-to-release-26.05
git switch --create backport-528789-to-release-26.05
git cherry-pick -x aa5bfc912568458c8bf879ebfaf8e5e8856e700c
```
