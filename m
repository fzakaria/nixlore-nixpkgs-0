From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] victoriametrics: 1.124.0 -> 1.125.0
Date: Tue, 02 Sep 2025 11:36:48 +0000
Message-ID: <439215.c3244952165@nixpkgs.nixlore.dev>
In-Reply-To: <439215@nixpkgs.nixlore.dev>
References: <439215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439215#issuecomment-3244952165
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-439215-to-release-25.05 origin/release-25.05
cd .worktree/backport-439215-to-release-25.05
git switch --create backport-439215-to-release-25.05
git cherry-pick -x 07500b883b4f829e617dbffeb590e41906b32a69
```
