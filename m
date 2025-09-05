From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: bloxx12 -> faukah; treewide: rename bloxx12 to faukah
Date: Fri, 05 Sep 2025 15:43:43 +0000
Message-ID: <429425.c3258833682@nixpkgs.nixlore.dev>
In-Reply-To: <429425@nixpkgs.nixlore.dev>
References: <429425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429425#issuecomment-3258833682
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-429425-to-release-25.05 origin/release-25.05
cd .worktree/backport-429425-to-release-25.05
git switch --create backport-429425-to-release-25.05
git cherry-pick -x cd6f7a678df89f3344700d721477266f2a82b156
```
