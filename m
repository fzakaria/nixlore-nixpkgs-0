From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vaultwarden: 1.35.7 -> 1.35.8
Date: Mon, 27 Apr 2026 17:56:50 +0000
Message-ID: <513527.c4329307360@nixpkgs.nixlore.dev>
In-Reply-To: <513527@nixpkgs.nixlore.dev>
References: <513527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513527#issuecomment-4329307360
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-513527-to-release-25.11 origin/release-25.11
cd .worktree/backport-513527-to-release-25.11
git switch --create backport-513527-to-release-25.11
git cherry-pick -x cfec45c39f7ce84f73a6520ebc639e4fd9081270 2be731f138c1ca149ca6b7b8105c044ea231c3ca
```
