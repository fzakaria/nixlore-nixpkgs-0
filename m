From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pysmart: 1.4.2 -> 1.4.3
Date: Sun, 14 Jun 2026 01:59:46 +0000
Message-ID: <529829.c4700401199@nixpkgs.nixlore.dev>
In-Reply-To: <529829@nixpkgs.nixlore.dev>
References: <529829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529829#issuecomment-4700401199
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-529829-to-release-25.11 origin/release-25.11
cd .worktree/backport-529829-to-release-25.11
git switch --create backport-529829-to-release-25.11
git cherry-pick -x da065749a3e4074e0c9ec32eb3c4675feffed935
```
