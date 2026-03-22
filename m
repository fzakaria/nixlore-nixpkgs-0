From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] melange: 0.40.5 -> 0.41.1
Date: Sun, 22 Mar 2026 17:57:25 +0000
Message-ID: <489584.c4106691727@nixpkgs.nixlore.dev>
In-Reply-To: <489584@nixpkgs.nixlore.dev>
References: <489584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489584#issuecomment-4106691727
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-489584-to-release-25.11 origin/release-25.11
cd .worktree/backport-489584-to-release-25.11
git switch --create backport-489584-to-release-25.11
git cherry-pick -x fc16741b0fa908e009f5ca0c3b8437a9095628ab
```
