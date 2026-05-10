From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osquery: 5.22.1 -> 5.23.0
Date: Sun, 10 May 2026 11:45:28 +0000
Message-ID: <518381.c4415202989@nixpkgs.nixlore.dev>
In-Reply-To: <518381@nixpkgs.nixlore.dev>
References: <518381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518381#issuecomment-4415202989
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-518381-to-release-25.11 origin/release-25.11
cd .worktree/backport-518381-to-release-25.11
git switch --create backport-518381-to-release-25.11
git cherry-pick -x f414aef8225ef2ffb2c7d0147b2c5163126cd59a
```
