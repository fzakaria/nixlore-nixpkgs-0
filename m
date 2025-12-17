From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] v4l2loopback: Add update script and update to latest version (0.15.3). Fixes Linux 6.18 build.
Date: Wed, 17 Dec 2025 12:52:48 +0000
Message-ID: <467572.c3665213941@nixpkgs.nixlore.dev>
In-Reply-To: <467572@nixpkgs.nixlore.dev>
References: <467572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467572#issuecomment-3665213941
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-467572-to-release-25.11 origin/release-25.11
cd .worktree/backport-467572-to-release-25.11
git switch --create backport-467572-to-release-25.11
git cherry-pick -x 69bc5f54332563ebe9122343aa99891a642499c8 2320bd96f0d96524a5271216b7bbff0817f02df8
```
