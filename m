From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: 1.104.7 -> 1.106.3
Date: Thu, 03 Dec 2026 17:17:58 +0000
Message-ID: <596873.c7386286179@nixpkgs.nixlore.dev>
In-Reply-To: <596873@nixpkgs.nixlore.dev>
References: <596873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596873#issuecomment-7386286179
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-596873-to-release-26.05 origin/release-26.05
cd .worktree/backport-596873-to-release-26.05
git switch --create backport-596873-to-release-26.05
git cherry-pick -x 39ed3f560f09ea292ebab16e447c5d3b4ff3b8f5
```
