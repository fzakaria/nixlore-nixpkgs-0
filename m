From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpPackages.composer: 2.9.7 -> 2.9.8
Date: Thu, 14 May 2026 11:50:09 +0000
Message-ID: <519875.c4450407821@nixpkgs.nixlore.dev>
In-Reply-To: <519875@nixpkgs.nixlore.dev>
References: <519875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519875#issuecomment-4450407821
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-519875-to-release-25.11 origin/release-25.11
cd .worktree/backport-519875-to-release-25.11
git switch --create backport-519875-to-release-25.11
git cherry-pick -x 5402ad11deddeebc0d1721dfd135b3da36c00d44
```
