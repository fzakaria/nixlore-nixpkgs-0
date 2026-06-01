From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.plover: reference to `python3Packages.plover_5` instead of `python3Packages.plover_4`
Date: Mon, 01 Jun 2026 17:46:05 +0000
Message-ID: <517601.c4595074893@nixpkgs.nixlore.dev>
In-Reply-To: <517601@nixpkgs.nixlore.dev>
References: <517601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517601#issuecomment-4595074893
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-517601-to-release-26.05 origin/release-26.05
cd .worktree/backport-517601-to-release-26.05
git switch --create backport-517601-to-release-26.05
git cherry-pick -x 3df6649da63e864847973056b4415ec8ea40a37c 5821773664687e3573c24b73dbc1bca8a24c6ca9 6b416655a3d2f19dc9cfac8ceeaa4d8265829ef1
```
