From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code-router: use `nodejs` instead of `nodejs_20`
Date: Wed, 14 Jan 2026 08:56:24 +0000
Message-ID: <479833.c3748485432@nixpkgs.nixlore.dev>
In-Reply-To: <479833@nixpkgs.nixlore.dev>
References: <479833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479833#issuecomment-3748485432
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-479833-to-release-25.11 origin/release-25.11
cd .worktree/backport-479833-to-release-25.11
git switch --create backport-479833-to-release-25.11
git cherry-pick -x 5d59c5705d1f00fef5a9bea05711c13d6dff0820
```
