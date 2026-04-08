From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: add extraPackages to extend XDG_DATA_DIRS
Date: Wed, 08 Apr 2026 18:05:42 +0000
Message-ID: <507768.c4208402193@nixpkgs.nixlore.dev>
In-Reply-To: <507768@nixpkgs.nixlore.dev>
References: <507768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507768#issuecomment-4208402193
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-507768-to-release-25.11 origin/release-25.11
cd .worktree/backport-507768-to-release-25.11
git switch --create backport-507768-to-release-25.11
git cherry-pick -x b0ae5a671eb0d14a288fde12137fc70a823397be
```
