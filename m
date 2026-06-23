From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.marimo: 0.23.6 -> 0.23.10
Date: Tue, 23 Jun 2026 19:39:10 +0000
Message-ID: <534101.c4782810238@nixpkgs.nixlore.dev>
In-Reply-To: <534101@nixpkgs.nixlore.dev>
References: <534101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534101#issuecomment-4782810238
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-534101-to-release-25.11 origin/release-25.11
cd .worktree/backport-534101-to-release-25.11
git switch --create backport-534101-to-release-25.11
git cherry-pick -x 5400fcaa10750b0e97dded6561ee926542fca6de
```
