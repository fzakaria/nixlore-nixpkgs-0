From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frankenphp: 1.13.4 -> 1.13.5
Date: Fri, 06 Nov 2026 14:24:50 +0000
Message-ID: <583602.c6687105649@nixpkgs.nixlore.dev>
In-Reply-To: <583602@nixpkgs.nixlore.dev>
References: <583602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583602#issuecomment-6687105649
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-583602-to-release-26.05 origin/release-26.05
cd .worktree/backport-583602-to-release-26.05
git switch --create backport-583602-to-release-26.05
git cherry-pick -x 0f9bdcb13c420ddf9edff62924679ec234e9d627
```
