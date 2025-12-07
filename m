From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxKernel.kernels.linux_zen: 6.17.9 -> 6.18
Date: Sun, 07 Dec 2025 13:09:49 +0000
Message-ID: <467357.c3622022846@nixpkgs.nixlore.dev>
In-Reply-To: <467357@nixpkgs.nixlore.dev>
References: <467357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467357#issuecomment-3622022846
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-467357-to-release-25.11 origin/release-25.11
cd .worktree/backport-467357-to-release-25.11
git switch --create backport-467357-to-release-25.11
git cherry-pick -x fbfb013c278171f1e3213356316e07e1988fcb02
```
