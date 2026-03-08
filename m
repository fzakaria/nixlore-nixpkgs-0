From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages_latest.nvidia_x11_open: fix build
Date: Sun, 08 Mar 2026 03:49:35 +0000
Message-ID: <495704.c4018182274@nixpkgs.nixlore.dev>
In-Reply-To: <495704@nixpkgs.nixlore.dev>
References: <495704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495704#issuecomment-4018182274
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-495704-to-release-25.11 origin/release-25.11
cd .worktree/backport-495704-to-release-25.11
git switch --create backport-495704-to-release-25.11
git cherry-pick -x 03c9f3e591449329c1fe49e4b91cdcc0e0c83bec
```
