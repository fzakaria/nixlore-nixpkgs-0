From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libinput: 1.31.2 -> 1.31.3
Date: Thu, 04 Jun 2026 15:00:17 +0000
Message-ID: <527861.c4623358962@nixpkgs.nixlore.dev>
In-Reply-To: <527861@nixpkgs.nixlore.dev>
References: <527861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527861#issuecomment-4623358962
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-527861-to-release-26.05 origin/release-26.05
cd .worktree/backport-527861-to-release-26.05
git switch --create backport-527861-to-release-26.05
git cherry-pick -x 4064388abf4433a7365eb20c4da3b727b763b551
```
