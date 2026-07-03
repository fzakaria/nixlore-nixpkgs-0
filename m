From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sigima: 1.1.4 -> 1.1.5
Date: Fri, 03 Jul 2026 11:44:07 +0000
Message-ID: <536545.c4875778525@nixpkgs.nixlore.dev>
In-Reply-To: <536545@nixpkgs.nixlore.dev>
References: <536545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536545#issuecomment-4875778525
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-536545-to-release-26.05 origin/release-26.05
cd .worktree/backport-536545-to-release-26.05
git switch --create backport-536545-to-release-26.05
git cherry-pick -x b5f2b69b07a6a4b99e268ce674e4c35cb3c59912
```
