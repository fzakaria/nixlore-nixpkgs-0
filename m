From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] copyparty: 1.20.26 -> 1.20.28
Date: Tue, 01 Dec 2026 11:08:59 +0000
Message-ID: <595832.c7309237778@nixpkgs.nixlore.dev>
In-Reply-To: <595832@nixpkgs.nixlore.dev>
References: <595832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595832#issuecomment-7309237778
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-595832-to-release-26.05 origin/release-26.05
cd .worktree/backport-595832-to-release-26.05
git switch --create backport-595832-to-release-26.05
git cherry-pick -x 3732d40f5756a1b5024cafcaf2a6c30c4d136860
```
