From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lixPackageSets.lix_2_94: init at 2.94.0, lixPackageSets.git: 2.94.0-pre-20251018_6e2edbff930d -> 2.95.0-pre-20251121_b707403a3080
Date: Sun, 23 Nov 2025 12:19:50 +0000
Message-ID: <455756.c3567895468@nixpkgs.nixlore.dev>
In-Reply-To: <455756@nixpkgs.nixlore.dev>
References: <455756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455756#issuecomment-3567895468
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-455756-to-release-25.05 origin/release-25.05
cd .worktree/backport-455756-to-release-25.05
git switch --create backport-455756-to-release-25.05
git cherry-pick -x 26032cda0e92d31b45a97014fa2c00990922f55a 0518f011db04993b1aba84f5861a0a8ca1a8c3d1
```
