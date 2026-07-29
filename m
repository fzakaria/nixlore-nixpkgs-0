From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3packages.emmiai-noether: fix build
Date: Wed, 29 Jul 2026 12:23:45 +0000
Message-ID: <546644.c5117693761@nixpkgs.nixlore.dev>
In-Reply-To: <546644@nixpkgs.nixlore.dev>
References: <546644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546644#issuecomment-5117693761
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-546644-to-release-26.05 origin/release-26.05
cd .worktree/backport-546644-to-release-26.05
git switch --create backport-546644-to-release-26.05
git cherry-pick -x 31b5b6cabe09ca131c7f643e5c84f85c2836149d
```
