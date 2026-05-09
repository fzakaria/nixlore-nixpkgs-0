From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam-devices-udev-rules: 1.0.0.61-unstable-2026-04-14 -> 1.0.0.61-unstable-2026-04-16
Date: Sat, 09 May 2026 11:40:27 +0000
Message-ID: <512787.c4412433939@nixpkgs.nixlore.dev>
In-Reply-To: <512787@nixpkgs.nixlore.dev>
References: <512787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512787#issuecomment-4412433939
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-512787-to-release-25.11 origin/release-25.11
cd .worktree/backport-512787-to-release-25.11
git switch --create backport-512787-to-release-25.11
git cherry-pick -x 04ac3a4d827c2c707f5eda9cff5ebd9e1ea115d1
```
