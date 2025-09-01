From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/lomiri: Exclude Morph Browser by default
Date: Mon, 01 Sep 2025 06:19:07 +0000
Message-ID: <436723.c3240997078@nixpkgs.nixlore.dev>
In-Reply-To: <436723@nixpkgs.nixlore.dev>
References: <436723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436723#issuecomment-3240997078
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-436723-to-release-25.05 origin/release-25.05
cd .worktree/backport-436723-to-release-25.05
git switch --create backport-436723-to-release-25.05
git cherry-pick -x 5063462bf3a895993cb9a19eae172bb4cdee840e 8ae6f582ef7b2326f99e096fd56f551d1a66d00d f03a8caee567853df1713958eb33aa0ee8697ad4
```
