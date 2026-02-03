From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] discordo: 0-unstable-2025-12-06 -> 0-unstable-2026-01-23
Date: Tue, 03 Feb 2026 23:11:15 +0000
Message-ID: <476153.c3844302319@nixpkgs.nixlore.dev>
In-Reply-To: <476153@nixpkgs.nixlore.dev>
References: <476153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476153#issuecomment-3844302319
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-476153-to-release-25.11 origin/release-25.11
cd .worktree/backport-476153-to-release-25.11
git switch --create backport-476153-to-release-25.11
git cherry-pick -x 5032bf8a832c50130e5d3d5908ef378ad5f09418 e5d12e124cd5f35a812f7bf608282c3d12c7ea25
```
