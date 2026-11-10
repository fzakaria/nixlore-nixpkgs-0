From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pixelfed: 1.12.9 -> 1.15.2
Date: Tue, 10 Nov 2026 18:57:08 +0000
Message-ID: <534327.c6776398407@nixpkgs.nixlore.dev>
In-Reply-To: <534327@nixpkgs.nixlore.dev>
References: <534327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534327#issuecomment-6776398407
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-534327-to-release-26.05 origin/release-26.05
cd .worktree/backport-534327-to-release-26.05
git switch --create backport-534327-to-release-26.05
git cherry-pick -x f7e1e6afa6888e757d32d933b9839e9ce9589612 9cab3ac92b2db80c480746620fedede66d6b7455
```
