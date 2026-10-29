From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pgmq: 1.13.0 -> 1.13.1
Date: Thu, 29 Oct 2026 07:42:49 +0000
Message-ID: <579316.c6490948829@nixpkgs.nixlore.dev>
In-Reply-To: <579316@nixpkgs.nixlore.dev>
References: <579316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579316#issuecomment-6490948829
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-579316-to-release-26.05 origin/release-26.05
cd .worktree/backport-579316-to-release-26.05
git switch --create backport-579316-to-release-26.05
git cherry-pick -x d392be6663e58f3d3d87d0c2658a5654177a2082
```
