From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddhx: 0.9.1 -> 0.9.2
Date: Mon, 30 Mar 2026 01:06:06 +0000
Message-ID: <504835.c4151532574@nixpkgs.nixlore.dev>
In-Reply-To: <504835@nixpkgs.nixlore.dev>
References: <504835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504835#issuecomment-4151532574
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-504835-to-release-25.11 origin/release-25.11
cd .worktree/backport-504835-to-release-25.11
git switch --create backport-504835-to-release-25.11
git cherry-pick -x c3e63fed9e41b1a891f0ecce48723166b18f576b
```
