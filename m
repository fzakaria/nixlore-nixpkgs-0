From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] ci/treefmt: remove K3s test exclusion from yamlfmt
Date: Sat, 13 Dec 2025 16:22:45 +0000
Message-ID: <470278.c3649583977@nixpkgs.nixlore.dev>
In-Reply-To: <470278@nixpkgs.nixlore.dev>
References: <470278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470278#issuecomment-3649583977
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-470278-to-release-25.11 origin/release-25.11
cd .worktree/backport-470278-to-release-25.11
git switch --create backport-470278-to-release-25.11
git cherry-pick -x 63f003d89293bf9540f512c6809be2afbed5661a
```
