From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildstream: Add `passthru.updateScript` to package
Date: Thu, 20 Nov 2025 01:00:39 +0000
Message-ID: <462390.c3555276385@nixpkgs.nixlore.dev>
In-Reply-To: <462390@nixpkgs.nixlore.dev>
References: <462390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462390#issuecomment-3555276385
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-462390-to-release-25.05 origin/release-25.05
cd .worktree/backport-462390-to-release-25.05
git switch --create backport-462390-to-release-25.05
git cherry-pick -x 76d3a326948a6cc7e5a3864298ad07e66d8d9397
```
