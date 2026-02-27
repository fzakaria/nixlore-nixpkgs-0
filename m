From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxKernel.kernels.linux_lqx: 6.18.12 -> 6.18.13
Date: Fri, 27 Feb 2026 09:40:30 +0000
Message-ID: <494577.c3971848602@nixpkgs.nixlore.dev>
In-Reply-To: <494577@nixpkgs.nixlore.dev>
References: <494577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494577#issuecomment-3971848602
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-494577-to-release-25.11 origin/release-25.11
cd .worktree/backport-494577-to-release-25.11
git switch --create backport-494577-to-release-25.11
git cherry-pick -x f2d880371c44f09d4f737e5c7d2c6a9e57ec5335
```
