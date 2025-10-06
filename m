From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lmstudio: 0.3.27.4 -> 0.3.28.2
Date: Mon, 06 Oct 2025 01:26:56 +0000
Message-ID: <448780.c3369632419@nixpkgs.nixlore.dev>
In-Reply-To: <448780@nixpkgs.nixlore.dev>
References: <448780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448780#issuecomment-3369632419
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-448780-to-release-25.05 origin/release-25.05
cd .worktree/backport-448780-to-release-25.05
git switch --create backport-448780-to-release-25.05
git cherry-pick -x 4386aefe998c0eee8b0f06a321fc7ff7844c5085
```
