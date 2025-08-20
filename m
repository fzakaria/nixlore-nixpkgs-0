From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers: `donteatoreo` -> `FlameFlag`, treewide: `donteatoreo` -> `FlameFlag`
Date: Wed, 20 Aug 2025 17:26:26 +0000
Message-ID: <435327.c3207396512@nixpkgs.nixlore.dev>
In-Reply-To: <435327@nixpkgs.nixlore.dev>
References: <435327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435327#issuecomment-3207396512
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-435327-to-release-25.05 origin/release-25.05
cd .worktree/backport-435327-to-release-25.05
git switch --create backport-435327-to-release-25.05
git cherry-pick -x 7a07eec4eb734e1d589d402bfeb367be284a3071 31e7a5516eb031e476eeb6e721675016592e7070
```
