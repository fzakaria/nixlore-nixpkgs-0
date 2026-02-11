From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go_1_26: 1.26rc3 -> 1.26.0
Date: Wed, 11 Feb 2026 11:50:33 +0000
Message-ID: <489224.c3883943539@nixpkgs.nixlore.dev>
In-Reply-To: <489224@nixpkgs.nixlore.dev>
References: <489224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489224#issuecomment-3883943539
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-489224-to-release-25.11 origin/release-25.11
cd .worktree/backport-489224-to-release-25.11
git switch --create backport-489224-to-release-25.11
git cherry-pick -x 534d3daed55ef93c3d29b2daf1e63f00f468012e 16f4d19fcf5a3f14bc2b9e742b459192eb0df67a
```
