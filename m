From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sub-store: 2.20.75 -> 2.20.83
Date: Tue, 13 Jan 2026 20:58:34 +0000
Message-ID: <479801.c3746547979@nixpkgs.nixlore.dev>
In-Reply-To: <479801@nixpkgs.nixlore.dev>
References: <479801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479801#issuecomment-3746547979
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-479801-to-release-25.11 origin/release-25.11
cd .worktree/backport-479801-to-release-25.11
git switch --create backport-479801-to-release-25.11
git cherry-pick -x 866c1ba30ea96fc70937d9ec8c368e1a7c670005
```
