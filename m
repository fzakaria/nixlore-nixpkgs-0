From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] etcd_3_{4,5,6}: update
Date: Sun, 22 Mar 2026 21:29:29 +0000
Message-ID: <502215.c4107022216@nixpkgs.nixlore.dev>
In-Reply-To: <502215@nixpkgs.nixlore.dev>
References: <502215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502215#issuecomment-4107022216
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-502215-to-release-25.11 origin/release-25.11
cd .worktree/backport-502215-to-release-25.11
git switch --create backport-502215-to-release-25.11
git cherry-pick -x 77ea61a3a5f6fc35f97fa9872cbda562462e6433 324374f8c06e377c7790fbedd15c09e6a0ea7350 64ed23a321329433db8517efdb61fe4af22be0ad
```
