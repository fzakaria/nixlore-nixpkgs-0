From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] platformioPackages: move packages inside to top-level
Date: Thu, 04 Sep 2025 13:15:10 +0000
Message-ID: <437191.c3253667972@nixpkgs.nixlore.dev>
In-Reply-To: <437191@nixpkgs.nixlore.dev>
References: <437191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437191#issuecomment-3253667972
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-437191-to-release-25.05 origin/release-25.05
cd .worktree/backport-437191-to-release-25.05
git switch --create backport-437191-to-release-25.05
git cherry-pick -x 2e074e65372aa6dce545e62354142a9165fb5801
```
