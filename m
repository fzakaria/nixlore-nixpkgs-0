From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exim: 4.100.2 -> 4.100.3
Date: Mon, 07 Dec 2026 23:36:45 +0000
Message-ID: <596743.c7499639689@nixpkgs.nixlore.dev>
In-Reply-To: <596743@nixpkgs.nixlore.dev>
References: <596743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596743#issuecomment-7499639689
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-596743-to-release-26.05 origin/release-26.05
cd .worktree/backport-596743-to-release-26.05
git switch --create backport-596743-to-release-26.05
git cherry-pick -x 2c1128a93bab5700090112ee3eab8838ade4a281
```
