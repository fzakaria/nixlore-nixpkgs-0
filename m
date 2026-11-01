From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etcd_3_7: 3.7.2 -> 3.7.3
Date: Sun, 01 Nov 2026 14:52:59 +0000
Message-ID: <577613.c6559564960@nixpkgs.nixlore.dev>
In-Reply-To: <577613@nixpkgs.nixlore.dev>
References: <577613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577613#issuecomment-6559564960
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-577613-to-release-26.05 origin/release-26.05
cd .worktree/backport-577613-to-release-26.05
git switch --create backport-577613-to-release-26.05
git cherry-pick -x 2b138d5075649f2928af11fd63d07a765bef8ebc
```
