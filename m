From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kyverno: 1.19.0 -> 1.19.1
Date: Thu, 10 Sep 2026 18:02:10 +0000
Message-ID: <561839.c5623171483@nixpkgs.nixlore.dev>
In-Reply-To: <561839@nixpkgs.nixlore.dev>
References: <561839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561839#issuecomment-5623171483
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-561839-to-release-26.05 origin/release-26.05
cd .worktree/backport-561839-to-release-26.05
git switch --create backport-561839-to-release-26.05
git cherry-pick -x 93b38d04c01cf46e3e01c11865c777d1763a7c83
```
