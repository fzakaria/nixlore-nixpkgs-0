From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wordpress_7_0: 7.0.1 -> 7.0.2, wordpress_6_9: 6.9.4 -> 6.9.5, wordpress_6_8: 6.8.5 -> 6.8.6
Date: Sat, 18 Jul 2026 12:22:18 +0000
Message-ID: <543031.c5011230809@nixpkgs.nixlore.dev>
In-Reply-To: <543031@nixpkgs.nixlore.dev>
References: <543031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543031#issuecomment-5011230809
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-543031-to-release-26.05 origin/release-26.05
cd .worktree/backport-543031-to-release-26.05
git switch --create backport-543031-to-release-26.05
git cherry-pick -x 41b3e45366acbe2d5ac9fad8379908625677d3db 9c0d4b89712bb5734925cb377aae3aa6b0df8fad 1228b953c8c9306ba21699cdc41def104551d55b
```
