From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci: module maintainer review requests; nixos/modules: init meta.teams
Date: Fri, 13 Mar 2026 17:57:13 +0000
Message-ID: <499596.c4056958863@nixpkgs.nixlore.dev>
In-Reply-To: <499596@nixpkgs.nixlore.dev>
References: <499596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499596#issuecomment-4056958863
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-499596-to-release-25.11 origin/release-25.11
cd .worktree/backport-499596-to-release-25.11
git switch --create backport-499596-to-release-25.11
git cherry-pick -x b513ab81920cf251803263a744b8641fa7ab076a ca6ce52e6a2991753c2d63c2e96d3cf0c91fd07f
```
