From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mlflow: 3.12.0 -> 3.14.0
Date: Fri, 26 Jun 2026 21:43:28 +0000
Message-ID: <532943.c4813638626@nixpkgs.nixlore.dev>
In-Reply-To: <532943@nixpkgs.nixlore.dev>
References: <532943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532943#issuecomment-4813638626
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-532943-to-release-26.05 origin/release-26.05
cd .worktree/backport-532943-to-release-26.05
git switch --create backport-532943-to-release-26.05
git cherry-pick -x 5913f299114846016ee2285bc71f2aa83b13a9ec c304ec5834c86609933dfc747a2e3c65971caaf1 75ac5e48935a724fcf24bccdef37ce6d0a35c9e3
```
