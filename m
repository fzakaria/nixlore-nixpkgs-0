From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {maintainers/team-list,nixos/all-tests}: keep-sorted
Date: Sat, 13 Sep 2025 12:38:50 +0000
Message-ID: <442606.c3288299456@nixpkgs.nixlore.dev>
In-Reply-To: <442606@nixpkgs.nixlore.dev>
References: <442606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442606#issuecomment-3288299456
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-442606-to-release-25.05 origin/release-25.05
cd .worktree/backport-442606-to-release-25.05
git switch --create backport-442606-to-release-25.05
git cherry-pick -x 005a118ceba6e1a1acc1b6262680b6bbc0d3bcab 4d055c69f7248602fff1075f9d15c69d9fddaa80
```
