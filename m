From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pocket-id: 2.19.1 -> 2.19.2
Date: Tue, 24 Nov 2026 15:05:05 +0000
Message-ID: <586274.c7135431660@nixpkgs.nixlore.dev>
In-Reply-To: <586274@nixpkgs.nixlore.dev>
References: <586274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586274#issuecomment-7135431660
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-586274-to-release-26.05 origin/release-26.05
cd .worktree/backport-586274-to-release-26.05
git switch --create backport-586274-to-release-26.05
git cherry-pick -x 3a1f2dea8857f9ba0e34cfab89c623bd6be2aa4a
```
