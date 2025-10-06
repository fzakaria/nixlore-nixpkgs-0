From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf-bin-unwrapped: 143.0-1 -> 143.0.4-1
Date: Mon, 06 Oct 2025 23:44:10 +0000
Message-ID: <449122.c3374658557@nixpkgs.nixlore.dev>
In-Reply-To: <449122@nixpkgs.nixlore.dev>
References: <449122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449122#issuecomment-3374658557
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-449122-to-release-25.05 origin/release-25.05
cd .worktree/backport-449122-to-release-25.05
git switch --create backport-449122-to-release-25.05
git cherry-pick -x 74c6f03e0e83d0f8ce80daa4047c08943cc35b79
```
