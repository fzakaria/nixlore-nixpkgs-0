From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] karakeep: v0.27.1 -> v0.29.3
Date: Sun, 04 Jan 2026 05:52:03 +0000
Message-ID: <471957.c3707763304@nixpkgs.nixlore.dev>
In-Reply-To: <471957@nixpkgs.nixlore.dev>
References: <471957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471957#issuecomment-3707763304
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-471957-to-release-25.11 origin/release-25.11
cd .worktree/backport-471957-to-release-25.11
git switch --create backport-471957-to-release-25.11
git cherry-pick -x 9776a531569c8dcb9e754e34c7f5db4c40cca9b9 eb9b64b5f164a6a050b16ff57c966e87f73fbab9 cee0fc6e3609dc30b695816fbee3bd9339d3b93b
```
