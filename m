From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codediff-watcher: 0.37.0 -> 0.38.0
Date: Wed, 02 Dec 2026 10:01:23 +0000
Message-ID: <596517.c7341839801@nixpkgs.nixlore.dev>
In-Reply-To: <596517@nixpkgs.nixlore.dev>
References: <596517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596517#issuecomment-7341839801
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-596517-to-release-26.11 origin/release-26.11
cd .worktree/backport-596517-to-release-26.11
git switch --create backport-596517-to-release-26.11
git cherry-pick -x 98d248ae84b3a97428598309e0cbac3507cefd7a
```
