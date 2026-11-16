From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] k3s: update all packages
Date: Mon, 16 Nov 2026 11:43:45 +0000
Message-ID: <588963.c6915466405@nixpkgs.nixlore.dev>
In-Reply-To: <588963@nixpkgs.nixlore.dev>
References: <588963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588963#issuecomment-6915466405
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-588963-to-release-26.05 origin/release-26.05
cd .worktree/backport-588963-to-release-26.05
git switch --create backport-588963-to-release-26.05
git cherry-pick -x 8185b06361ec6ef9fbb5baec4591eae858650adf 895e25a240c69687da7f7394e7f1c6004a8ad96a 119ac993de99cbee7be33204e9940331c3074a36 f5c5ede716b25d67c63e447cd0e14810f3892bae
```
