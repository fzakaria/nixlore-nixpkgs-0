From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hiawatha: drop
Date: Wed, 10 Sep 2025 13:07:40 +0000
Message-ID: <441645.c3274908003@nixpkgs.nixlore.dev>
In-Reply-To: <441645@nixpkgs.nixlore.dev>
References: <441645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441645#issuecomment-3274908003
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-441645-to-release-25.05 origin/release-25.05
cd .worktree/backport-441645-to-release-25.05
git switch --create backport-441645-to-release-25.05
git cherry-pick -x 439da176f439fd863ed6c3b201020926ca07ae4b
```
