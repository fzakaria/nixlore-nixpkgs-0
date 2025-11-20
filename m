From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ed-odyssey-materials-helper: 3.1.2 -> 3.1.3
Date: Thu, 20 Nov 2025 01:20:10 +0000
Message-ID: <463177.c3555321882@nixpkgs.nixlore.dev>
In-Reply-To: <463177@nixpkgs.nixlore.dev>
References: <463177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463177#issuecomment-3555321882
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-463177-to-release-25.05 origin/release-25.05
cd .worktree/backport-463177-to-release-25.05
git switch --create backport-463177-to-release-25.05
git cherry-pick -x fafe883c58d0bc74a1ef069b48ff462ea0bf5e1a
```
