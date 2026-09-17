From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.qasync: fix Python 3.14 running loop incompatibility
Date: Thu, 17 Sep 2026 05:20:49 +0000
Message-ID: <563108.c5709186980@nixpkgs.nixlore.dev>
In-Reply-To: <563108@nixpkgs.nixlore.dev>
References: <563108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563108#issuecomment-5709186980
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-563108-to-release-26.05 origin/release-26.05
cd .worktree/backport-563108-to-release-26.05
git switch --create backport-563108-to-release-26.05
git cherry-pick -x 2f82b38ec80049fe754225497332614afe9bea27
```
