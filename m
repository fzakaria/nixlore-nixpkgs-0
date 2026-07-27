From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] llvmPackages_git: 23.0.0-unstable-2026-07-12 -> 24.0.0-unstable-2026-07-26
Date: Mon, 27 Jul 2026 13:49:28 +0000
Message-ID: <543715.c5092175128@nixpkgs.nixlore.dev>
In-Reply-To: <543715@nixpkgs.nixlore.dev>
References: <543715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543715#issuecomment-5092175128
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-543715-to-release-26.05 origin/release-26.05
cd .worktree/backport-543715-to-release-26.05
git switch --create backport-543715-to-release-26.05
git cherry-pick -x 90c2cdecb05a2e44bcd91901b9823ac05bbf8008 acccf0fdbf17421c9a940508114289362e788854 505ba675fe6d58b1b9c9d8e71bbbfb697def7806 f0f02fcf8f62a22c0e1afab54330693659e1a2d3
```
