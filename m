From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasmtime: 45.0.1 -> 45.0.2
Date: Mon, 22 Jun 2026 03:39:19 +0000
Message-ID: <532237.c4764476786@nixpkgs.nixlore.dev>
In-Reply-To: <532237@nixpkgs.nixlore.dev>
References: <532237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532237#issuecomment-4764476786
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-532237-to-release-26.05 origin/release-26.05
cd .worktree/backport-532237-to-release-26.05
git switch --create backport-532237-to-release-26.05
git cherry-pick -x 6e32a8db8b34e8e00d4ba0be17bc0b8a35e029be
```
