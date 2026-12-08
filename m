From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tusd: 2.10.2 -> 2.10.4
Date: Tue, 08 Dec 2026 20:48:16 +0000
Message-ID: <595816.c7530799398@nixpkgs.nixlore.dev>
In-Reply-To: <595816@nixpkgs.nixlore.dev>
References: <595816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595816#issuecomment-7530799398
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-595816-to-release-26.05 origin/release-26.05
cd .worktree/backport-595816-to-release-26.05
git switch --create backport-595816-to-release-26.05
git cherry-pick -x 7ffb8d0489056903a4f239aff847af76e6745585
```
