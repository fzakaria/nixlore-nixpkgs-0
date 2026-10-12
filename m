From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quickshell: 0.3.1 -> 0.3.2
Date: Mon, 12 Oct 2026 11:05:20 +0000
Message-ID: <571936.c6123005043@nixpkgs.nixlore.dev>
In-Reply-To: <571936@nixpkgs.nixlore.dev>
References: <571936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571936#issuecomment-6123005043
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-571936-to-release-26.05 origin/release-26.05
cd .worktree/backport-571936-to-release-26.05
git switch --create backport-571936-to-release-26.05
git cherry-pick -x 424dfb050b71f251e1b5fdbd3be6cc33f4bb0a92
```
