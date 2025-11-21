From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-graphics-compiler: 2.20.3 -> 2.22.2
Date: Fri, 21 Nov 2025 19:59:31 +0000
Message-ID: <463606.c3564414933@nixpkgs.nixlore.dev>
In-Reply-To: <463606@nixpkgs.nixlore.dev>
References: <463606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463606#issuecomment-3564414933
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-463606-to-release-25.05 origin/release-25.05
cd .worktree/backport-463606-to-release-25.05
git switch --create backport-463606-to-release-25.05
git cherry-pick -x 7565f28607235b578a12fb22e21800a90cd18abe
```
