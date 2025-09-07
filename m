From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uutils-coreutils: 0.1.0 -> 0.2.0
Date: Sun, 07 Sep 2025 22:11:10 +0000
Message-ID: <440679.c3264103538@nixpkgs.nixlore.dev>
In-Reply-To: <440679@nixpkgs.nixlore.dev>
References: <440679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440679#issuecomment-3264103538
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-440679-to-release-25.05 origin/release-25.05
cd .worktree/backport-440679-to-release-25.05
git switch --create backport-440679-to-release-25.05
git cherry-pick -x 6fda2706ff416aca9ec03411daf0a281dbb84dc4
```
