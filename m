From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jupyterlab: 4.5.8 -> 4.5.10
Date: Fri, 14 Aug 2026 16:22:17 +0000
Message-ID: <549820.c5295640967@nixpkgs.nixlore.dev>
In-Reply-To: <549820@nixpkgs.nixlore.dev>
References: <549820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549820#issuecomment-5295640967
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-549820-to-release-26.05 origin/release-26.05
cd .worktree/backport-549820-to-release-26.05
git switch --create backport-549820-to-release-26.05
git cherry-pick -x 9bdc1c94550f102a67dbfe9959e0f60db062a16f
```
