From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ArchiSteamFarm: 6.3.1.4 -> 6.3.1.6
Date: Tue, 03 Feb 2026 16:06:58 +0000
Message-ID: <479211.c3842217730@nixpkgs.nixlore.dev>
In-Reply-To: <479211@nixpkgs.nixlore.dev>
References: <479211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479211#issuecomment-3842217730
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-479211-to-release-25.11 origin/release-25.11
cd .worktree/backport-479211-to-release-25.11
git switch --create backport-479211-to-release-25.11
git cherry-pick -x 846b7fa7d18a53790de297229b6ec4c4fafc2b10
```
