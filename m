From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Kernel updates for 2025-12-01
Date: Mon, 01 Dec 2025 12:09:09 +0000
Message-ID: <466782.c3596188736@nixpkgs.nixlore.dev>
In-Reply-To: <466782@nixpkgs.nixlore.dev>
References: <466782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466782#issuecomment-3596188736
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-466782-to-release-25.05 origin/release-25.05
cd .worktree/backport-466782-to-release-25.05
git switch --create backport-466782-to-release-25.05
git cherry-pick -x 4cdf75d2d0c3b3b7c877ad182a0214f8dda34917 9947990ab5196292333f3d52ef14eee970c9c3ba 3cd8a33e6ab860589bbd3e7a0248508aa6b4252d d282795039f0769ad0ebd8dca64bc0d41d9d2e18
```
