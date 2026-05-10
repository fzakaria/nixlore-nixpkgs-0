From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mobilizon: 5.2.2 -> 5.2.3
Date: Sun, 10 May 2026 13:53:29 +0000
Message-ID: <502679.c4415454916@nixpkgs.nixlore.dev>
In-Reply-To: <502679@nixpkgs.nixlore.dev>
References: <502679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502679#issuecomment-4415454916
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-502679-to-release-25.11 origin/release-25.11
cd .worktree/backport-502679-to-release-25.11
git switch --create backport-502679-to-release-25.11
git cherry-pick -x b72a2629687d1f4558133422f212a87aa959e04f
```
