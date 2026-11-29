From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pypdf: 7.1.1 -> 7.2.0
Date: Sun, 29 Nov 2026 23:51:41 +0000
Message-ID: <593968.c7264781224@nixpkgs.nixlore.dev>
In-Reply-To: <593968@nixpkgs.nixlore.dev>
References: <593968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593968#issuecomment-7264781224
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-593968-to-release-26.05 origin/release-26.05
cd .worktree/backport-593968-to-release-26.05
git switch --create backport-593968-to-release-26.05
git cherry-pick -x 5e5a924262882814615b0b97f8dddfa281215ffe
```
