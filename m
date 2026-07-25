From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openclaw: 2026.6.11 -> 2026.6.33
Date: Sat, 25 Jul 2026 16:18:29 +0000
Message-ID: <544629.c5079227818@nixpkgs.nixlore.dev>
In-Reply-To: <544629@nixpkgs.nixlore.dev>
References: <544629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544629#issuecomment-5079227818
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-544629-to-release-26.05 origin/release-26.05
cd .worktree/backport-544629-to-release-26.05
git switch --create backport-544629-to-release-26.05
git cherry-pick -x f3d131212a0547492a4f34226e0b80e538fdddec
```
