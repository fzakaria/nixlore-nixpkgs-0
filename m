From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefly-iii: 6.4.22 -> 6.5.9
Date: Sun, 19 Apr 2026 01:50:05 +0000
Message-ID: <496916.c4274958189@nixpkgs.nixlore.dev>
In-Reply-To: <496916@nixpkgs.nixlore.dev>
References: <496916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496916#issuecomment-4274958189
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-496916-to-release-25.11 origin/release-25.11
cd .worktree/backport-496916-to-release-25.11
git switch --create backport-496916-to-release-25.11
git cherry-pick -x 20a971a14bfe7c480652695c1a6a96914114e488
```
