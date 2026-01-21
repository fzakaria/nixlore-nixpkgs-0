From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jabref: fix for gradle 9.3.0
Date: Wed, 21 Jan 2026 17:22:18 +0000
Message-ID: <482234.c3779874937@nixpkgs.nixlore.dev>
In-Reply-To: <482234@nixpkgs.nixlore.dev>
References: <482234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482234#issuecomment-3779874937
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-482234-to-release-25.11 origin/release-25.11
cd .worktree/backport-482234-to-release-25.11
git switch --create backport-482234-to-release-25.11
git cherry-pick -x 412b514a48bb518c9651a79e36ea7518e2258272
```
