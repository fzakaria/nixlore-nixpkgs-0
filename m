From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk_{4_1,6_0}: 2.54.2 -> 2.54.3
Date: Sat, 21 Nov 2026 05:17:59 +0000
Message-ID: <590126.c7057816248@nixpkgs.nixlore.dev>
In-Reply-To: <590126@nixpkgs.nixlore.dev>
References: <590126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590126#issuecomment-7057816248
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-590126-to-release-26.05 origin/release-26.05
cd .worktree/backport-590126-to-release-26.05
git switch --create backport-590126-to-release-26.05
git cherry-pick -x 1ffd8227d4e449dccad16baf0d0ae1710908d645
```
