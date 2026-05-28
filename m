From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pnpm: 11.1.0 -> 11.1.1
Date: Thu, 28 May 2026 16:21:46 +0000
Message-ID: <519536.c4566103887@nixpkgs.nixlore.dev>
In-Reply-To: <519536@nixpkgs.nixlore.dev>
References: <519536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519536#issuecomment-4566103887
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-519536-to-release-26.05 origin/release-26.05
cd .worktree/backport-519536-to-release-26.05
git switch --create backport-519536-to-release-26.05
git cherry-pick -x 67d127c7214a32727f6620e49a81a1481c97f632 342203f139529d3154d819687a4c074ef6965ea0
```
