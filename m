From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/litestream: fix test by changing grafana host
Date: Fri, 10 Oct 2025 19:21:43 +0000
Message-ID: <450623.c3391984361@nixpkgs.nixlore.dev>
In-Reply-To: <450623@nixpkgs.nixlore.dev>
References: <450623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450623#issuecomment-3391984361
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-450623-to-release-25.05 origin/release-25.05
cd .worktree/backport-450623-to-release-25.05
git switch --create backport-450623-to-release-25.05
git cherry-pick -x 7a9291fdb611017b78a22e88d524ca5c48af291a
```
