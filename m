From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rke2_1_33: init at 1.33.5+rke2r1
Date: Thu, 13 Nov 2025 18:15:44 +0000
Message-ID: <431186.c3529096219@nixpkgs.nixlore.dev>
In-Reply-To: <431186@nixpkgs.nixlore.dev>
References: <431186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431186#issuecomment-3529096219
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-431186-to-release-25.05 origin/release-25.05
cd .worktree/backport-431186-to-release-25.05
git switch --create backport-431186-to-release-25.05
git cherry-pick -x 59640de30b81e2c9a37d36d25a663fffac9ef0e6
```
