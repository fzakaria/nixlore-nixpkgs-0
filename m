From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hyprlandPlugins.*: fix builds and update scripts
Date: Fri, 07 Aug 2026 13:29:39 +0000
Message-ID: <542385.c5217676092@nixpkgs.nixlore.dev>
In-Reply-To: <542385@nixpkgs.nixlore.dev>
References: <542385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542385#issuecomment-5217676092
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-542385-to-release-26.05 origin/release-26.05
cd .worktree/backport-542385-to-release-26.05
git switch --create backport-542385-to-release-26.05
git cherry-pick -x 78ae46a39de9db847d91b1f712ed37b2b7ba70a8 13fce961007acb49aaadc70fb8255b6dcc3532ac b8d7e28d7aab2d5a71a9879c556f9fdf52d21abf 7a9c1e3ccc135a3a8570a65dc6f1fcff2ed5becb
```
