From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_24: 24.12.0 -> 24.13.0
Date: Wed, 14 Jan 2026 08:41:43 +0000
Message-ID: <479699.c3748436661@nixpkgs.nixlore.dev>
In-Reply-To: <479699@nixpkgs.nixlore.dev>
References: <479699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479699#issuecomment-3748436661
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-479699-to-release-25.11 origin/release-25.11
cd .worktree/backport-479699-to-release-25.11
git switch --create backport-479699-to-release-25.11
git cherry-pick -x 50a648d88844b1e3a302d2b5d70cf54a25b47253
```
