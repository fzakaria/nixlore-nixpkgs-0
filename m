From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] etcd*: bump
Date: Mon, 08 Jun 2026 12:00:09 +0000
Message-ID: <526883.c4648748725@nixpkgs.nixlore.dev>
In-Reply-To: <526883@nixpkgs.nixlore.dev>
References: <526883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526883#issuecomment-4648748725
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-526883-to-release-25.11 origin/release-25.11
cd .worktree/backport-526883-to-release-25.11
git switch --create backport-526883-to-release-25.11
git cherry-pick -x 8487e31f4c1a79da15f61eeb141e6698b30e516f 891682df55356e05e0ffbd9222ee8f8355a141fd f25166ddca8fed8b65d3b549c831f62b4cd96845
```
