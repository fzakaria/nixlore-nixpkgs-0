From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chickenPackages_5.chickenEggs: fix some broken eggs
Date: Mon, 20 Jul 2026 18:55:31 +0000
Message-ID: <543186.c5026011347@nixpkgs.nixlore.dev>
In-Reply-To: <543186@nixpkgs.nixlore.dev>
References: <543186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543186#issuecomment-5026011347
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-543186-to-release-26.05 origin/release-26.05
cd .worktree/backport-543186-to-release-26.05
git switch --create backport-543186-to-release-26.05
git cherry-pick -x 235aa70d92c2dffe60ee67455a84c1cf15015b5c
```
