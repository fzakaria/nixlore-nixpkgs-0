From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kontainer: 1.5.0 -> 1.5.2
Date: Thu, 30 Jul 2026 07:51:57 +0000
Message-ID: <547230.c5128118556@nixpkgs.nixlore.dev>
In-Reply-To: <547230@nixpkgs.nixlore.dev>
References: <547230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547230#issuecomment-5128118556
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-547230-to-release-26.05 origin/release-26.05
cd .worktree/backport-547230-to-release-26.05
git switch --create backport-547230-to-release-26.05
git cherry-pick -x ffc86d2a938da1dee84b77befad10c388f798f20
```
