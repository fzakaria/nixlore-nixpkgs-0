From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oven-media-engine: 0.17.1-> 0.20.5
Date: Sat, 01 Aug 2026 19:11:18 +0000
Message-ID: <534977.c5152977117@nixpkgs.nixlore.dev>
In-Reply-To: <534977@nixpkgs.nixlore.dev>
References: <534977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534977#issuecomment-5152977117
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-534977-to-release-26.05 origin/release-26.05
cd .worktree/backport-534977-to-release-26.05
git switch --create backport-534977-to-release-26.05
git cherry-pick -x 2e948d71cbf2b02d5471681a11c1d015d2d237a6 63ab58e13ea9a29f242980ee1f3752109ea3e30d
```
