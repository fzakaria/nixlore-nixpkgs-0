From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rocqPackages.mathcomp: rename fingroup -> finite-group and character -> group-representation
Date: Tue, 05 May 2026 13:29:48 +0000
Message-ID: <511996.c4379715325@nixpkgs.nixlore.dev>
In-Reply-To: <511996@nixpkgs.nixlore.dev>
References: <511996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511996#issuecomment-4379715325
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-511996-to-release-25.11 origin/release-25.11
cd .worktree/backport-511996-to-release-25.11
git switch --create backport-511996-to-release-25.11
git cherry-pick -x ea3d37aec1813397cdf419fa57a9260d23a3f613 cad142c61a54c5e7e91a5f7d6355315d80b7530e c76cd167986e864a9c6cc0e9b8101a71dc35067c 96af9f8acf9c0efede30e85a4706db1082f4e9ba
```
