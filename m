From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pypdf: 6.16.2 -> 6.18.0
Date: Wed, 09 Sep 2026 23:15:58 +0000
Message-ID: <560960.c5610036716@nixpkgs.nixlore.dev>
In-Reply-To: <560960@nixpkgs.nixlore.dev>
References: <560960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560960#issuecomment-5610036716
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-560960-to-release-26.05 origin/release-26.05
cd .worktree/backport-560960-to-release-26.05
git switch --create backport-560960-to-release-26.05
git cherry-pick -x 3dd988fb535b545a79defb3681624c327f42ab2d
```
