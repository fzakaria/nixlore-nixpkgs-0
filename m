From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshd: fix sshd.conf check referencing package's extra outputs
Date: Sun, 01 Feb 2026 20:20:39 +0000
Message-ID: <479779.c3831912600@nixpkgs.nixlore.dev>
In-Reply-To: <479779@nixpkgs.nixlore.dev>
References: <479779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479779#issuecomment-3831912600
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-479779-to-release-25.11 origin/release-25.11
cd .worktree/backport-479779-to-release-25.11
git switch --create backport-479779-to-release-25.11
git cherry-pick -x 9e3cf59268fba12a67839dc5a28184f7ca072df0
```
