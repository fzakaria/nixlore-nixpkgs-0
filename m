From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxKernel.kernels.linux_zen: 7.0.8-zen1 -> 7.0.9-zen1
Date: Mon, 18 May 2026 05:50:51 +0000
Message-ID: <521425.c4474771839@nixpkgs.nixlore.dev>
In-Reply-To: <521425@nixpkgs.nixlore.dev>
References: <521425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521425#issuecomment-4474771839
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-521425-to-release-25.11 origin/release-25.11
cd .worktree/backport-521425-to-release-25.11
git switch --create backport-521425-to-release-25.11
git cherry-pick -x ec5cecb1737d4949bf40a6e684c2643998608aa1
```
