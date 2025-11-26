From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] licensed: regenerate lockfiles
Date: Wed, 26 Nov 2025 02:58:12 +0000
Message-ID: <464033.c3578728587@nixpkgs.nixlore.dev>
In-Reply-To: <464033@nixpkgs.nixlore.dev>
References: <464033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464033#issuecomment-3578728587
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-464033-to-release-25.05 origin/release-25.05
cd .worktree/backport-464033-to-release-25.05
git switch --create backport-464033-to-release-25.05
git cherry-pick -x c2367e068cbc8704cffc240d7435e4d2f5bb9a6d
```
