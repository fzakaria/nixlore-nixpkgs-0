From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.wagtail: 7.4.2 -> 7.4.3
Date: Mon, 24 Aug 2026 18:39:29 +0000
Message-ID: <555629.c5399704202@nixpkgs.nixlore.dev>
In-Reply-To: <555629@nixpkgs.nixlore.dev>
References: <555629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555629#issuecomment-5399704202
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-555629-to-release-26.05 origin/release-26.05
cd .worktree/backport-555629-to-release-26.05
git switch --create backport-555629-to-release-26.05
git cherry-pick -x 5965cf4f621080197dbbb3a4f4bb1835f94940e0
```
