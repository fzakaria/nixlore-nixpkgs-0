From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sydbox: 3.36.0 -> 3.37.2
Date: Sat, 02 Aug 2025 11:46:19 +0000
Message-ID: <430160.c3146455629@nixpkgs.nixlore.dev>
In-Reply-To: <430160@nixpkgs.nixlore.dev>
References: <430160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430160#issuecomment-3146455629
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-430160-to-release-25.05 origin/release-25.05
cd .worktree/backport-430160-to-release-25.05
git switch --create backport-430160-to-release-25.05
git cherry-pick -x ee30ff090299a2fd5dd49184213756325b5f7855
```
