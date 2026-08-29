From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: 19.3.0 -> 19.3.1
Date: Sat, 29 Aug 2026 08:30:43 +0000
Message-ID: <557129.c5461311265@nixpkgs.nixlore.dev>
In-Reply-To: <557129@nixpkgs.nixlore.dev>
References: <557129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557129#issuecomment-5461311265
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-557129-to-release-26.05 origin/release-26.05
cd .worktree/backport-557129-to-release-26.05
git switch --create backport-557129-to-release-26.05
git cherry-pick -x b8bc19eb8dc9bbb906803d7c56baf39088c32a6f
```
