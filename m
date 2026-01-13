From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: fix typo in deprecation warnings
Date: Tue, 13 Jan 2026 11:31:01 +0000
Message-ID: <479641.c3743832922@nixpkgs.nixlore.dev>
In-Reply-To: <479641@nixpkgs.nixlore.dev>
References: <479641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479641#issuecomment-3743832922
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-479641-to-release-25.11 origin/release-25.11
cd .worktree/backport-479641-to-release-25.11
git switch --create backport-479641-to-release-25.11
git cherry-pick -x ae5faf5616187336399070c1835d3a8ea2f8dc9b
```
