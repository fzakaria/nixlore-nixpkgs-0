From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fosrl-newt: 1.7.0 -> 1.8.1
Date: Fri, 02 Jan 2026 05:48:03 +0000
Message-ID: <474930.c3704506954@nixpkgs.nixlore.dev>
In-Reply-To: <474930@nixpkgs.nixlore.dev>
References: <474930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474930#issuecomment-3704506954
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-474930-to-release-25.11 origin/release-25.11
cd .worktree/backport-474930-to-release-25.11
git switch --create backport-474930-to-release-25.11
git cherry-pick -x 87395828986fb57a0edab39d23e32a274120b5cc
```
