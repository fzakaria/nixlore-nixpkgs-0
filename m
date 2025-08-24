From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tutanota-desktop: add electron ozone flags, adopt
Date: Sun, 24 Aug 2025 18:38:46 +0000
Message-ID: <431285.c3218294529@nixpkgs.nixlore.dev>
In-Reply-To: <431285@nixpkgs.nixlore.dev>
References: <431285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431285#issuecomment-3218294529
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-431285-to-release-25.05 origin/release-25.05
cd .worktree/backport-431285-to-release-25.05
git switch --create backport-431285-to-release-25.05
git cherry-pick -x 181ba5f166189864b3a53a82a60b3c2d2d4dc899 a7cc6431ebbe249b32d123b3a827c01c602c5743
```
