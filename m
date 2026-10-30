From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tabularis: 0.28.0 -> 0.29.0
Date: Fri, 30 Oct 2026 15:46:41 +0000
Message-ID: <579012.c6526939207@nixpkgs.nixlore.dev>
In-Reply-To: <579012@nixpkgs.nixlore.dev>
References: <579012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579012#issuecomment-6526939207
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-579012-to-release-26.05 origin/release-26.05
cd .worktree/backport-579012-to-release-26.05
git switch --create backport-579012-to-release-26.05
git cherry-pick -x 3660273ac2abb87759b5a23890d6f7c81257c90c
```
