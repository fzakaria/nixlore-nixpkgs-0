From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svxlink: 26.05 -> 26.05.1
Date: Mon, 27 Jul 2026 21:13:12 +0000
Message-ID: <545994.c5096879997@nixpkgs.nixlore.dev>
In-Reply-To: <545994@nixpkgs.nixlore.dev>
References: <545994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545994#issuecomment-5096879997
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-545994-to-release-26.05 origin/release-26.05
cd .worktree/backport-545994-to-release-26.05
git switch --create backport-545994-to-release-26.05
git cherry-pick -x 4b951970a1a75fb5c750f4e3533b921dfb6c4fa4
```
