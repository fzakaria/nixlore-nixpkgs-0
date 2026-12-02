From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jackett: 0.25.39 -> 0.25.72
Date: Wed, 02 Dec 2026 13:09:13 +0000
Message-ID: <596309.c7346430391@nixpkgs.nixlore.dev>
In-Reply-To: <596309@nixpkgs.nixlore.dev>
References: <596309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596309#issuecomment-7346430391
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-596309-to-release-26.05 origin/release-26.05
cd .worktree/backport-596309-to-release-26.05
git switch --create backport-596309-to-release-26.05
git cherry-pick -x ff4f8b9a3b6feb8b2e1cac81a4c9764fc74fb601
```
