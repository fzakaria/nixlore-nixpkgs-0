From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tutanota-desktop: 299.250725.1 -> 301.250806.1, adopt
Date: Thu, 21 Aug 2025 12:40:13 +0000
Message-ID: <435402.c3210438011@nixpkgs.nixlore.dev>
In-Reply-To: <435402@nixpkgs.nixlore.dev>
References: <435402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435402#issuecomment-3210438011
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-435402-to-release-25.05 origin/release-25.05
cd .worktree/backport-435402-to-release-25.05
git switch --create backport-435402-to-release-25.05
git cherry-pick -x 61accd1d09b6269bed42aaf792466152d60e4859 feb7fb167804cb9378a1ac67d674c806e3636437 f1bd6cc5832761dc9cf93ff5ffb1aaf5331b9324
```
