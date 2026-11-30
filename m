From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trezor-suite: fix desktop entry substitution
Date: Mon, 30 Nov 2026 22:45:57 +0000
Message-ID: <595815.c7294274983@nixpkgs.nixlore.dev>
In-Reply-To: <595815@nixpkgs.nixlore.dev>
References: <595815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595815#issuecomment-7294274983
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-595815-to-release-26.05 origin/release-26.05
cd .worktree/backport-595815-to-release-26.05
git switch --create backport-595815-to-release-26.05
git cherry-pick -x cf87d9f06a6aea26221c1f5b5511d5b416a542b6
```
