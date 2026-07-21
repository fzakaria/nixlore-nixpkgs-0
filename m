From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocqPackages.mathcomp: 2.5.0 -> 2.6.0
Date: Tue, 21 Jul 2026 14:01:15 +0000
Message-ID: <542936.c5034979814@nixpkgs.nixlore.dev>
In-Reply-To: <542936@nixpkgs.nixlore.dev>
References: <542936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542936#issuecomment-5034979814
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-542936-to-release-26.05 origin/release-26.05
cd .worktree/backport-542936-to-release-26.05
git switch --create backport-542936-to-release-26.05
git cherry-pick -x 0de62215064e6cff1a67422c3fa24723380cf467
```
