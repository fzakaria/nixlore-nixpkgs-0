From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zvm: 0.8.10 -> 0.8.11
Date: Thu, 01 Jan 2026 03:18:49 +0000
Message-ID: <475741.c3703209712@nixpkgs.nixlore.dev>
In-Reply-To: <475741@nixpkgs.nixlore.dev>
References: <475741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475741#issuecomment-3703209712
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-475741-to-release-25.11 origin/release-25.11
cd .worktree/backport-475741-to-release-25.11
git switch --create backport-475741-to-release-25.11
git cherry-pick -x 93d0f90099f5f3b9295aae90ccbce4e2d14e1160
```
