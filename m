From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixVersions.git: 2.36pre20261109_16fa212a -> 2.36pre20261112_eb1c3481
Date: Fri, 13 Nov 2026 16:57:25 +0000
Message-ID: <587569.c6859454625@nixpkgs.nixlore.dev>
In-Reply-To: <587569@nixpkgs.nixlore.dev>
References: <587569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587569#issuecomment-6859454625
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-587569-to-release-26.05 origin/release-26.05
cd .worktree/backport-587569-to-release-26.05
git switch --create backport-587569-to-release-26.05
git cherry-pick -x ac725aa454c96decebd0f3c6d7dd6e3334fc9d26
```
