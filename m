From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm.fetchDeps: fix overriding pnpm version for backwards compatibility
Date: Sat, 20 Dec 2025 11:14:29 +0000
Message-ID: <472669.c3677739142@nixpkgs.nixlore.dev>
In-Reply-To: <472669@nixpkgs.nixlore.dev>
References: <472669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472669#issuecomment-3677739142
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-472669-to-release-25.11 origin/release-25.11
cd .worktree/backport-472669-to-release-25.11
git switch --create backport-472669-to-release-25.11
git cherry-pick -x 65e7bdea95a0a6dacab7511ce6890a56089a8949
```
