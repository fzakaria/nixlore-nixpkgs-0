From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] build(deps): bump cachix/install-nix-action from 31.8.4 to 31.9.0
Date: Wed, 17 Dec 2025 04:37:01 +0000
Message-ID: <471528.c3663601890@nixpkgs.nixlore.dev>
In-Reply-To: <471528@nixpkgs.nixlore.dev>
References: <471528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471528#issuecomment-3663601890
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-471528-to-release-25.11 origin/release-25.11
cd .worktree/backport-471528-to-release-25.11
git switch --create backport-471528-to-release-25.11
git cherry-pick -x 7b3133cddba9f220c3ba1db8135bfffa72fc18d2
```
