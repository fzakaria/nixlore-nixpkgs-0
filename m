From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gamescope: 3.16.15 -> 3.16.17
Date: Wed, 10 Sep 2025 14:17:29 +0000
Message-ID: <441368.c3275196050@nixpkgs.nixlore.dev>
In-Reply-To: <441368@nixpkgs.nixlore.dev>
References: <441368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441368#issuecomment-3275196050
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-441368-to-release-25.05 origin/release-25.05
cd .worktree/backport-441368-to-release-25.05
git switch --create backport-441368-to-release-25.05
git cherry-pick -x 6cf68f7a794a1bbf5a9e3e32ad0f1eb624e2e746
```
