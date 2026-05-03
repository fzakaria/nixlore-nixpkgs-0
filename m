From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nextcloud32: 32.0.8 -> 32.0.9, nextcloud33: 33.0.2 -> 33.0.3
Date: Sun, 03 May 2026 11:03:20 +0000
Message-ID: <515733.c4366010104@nixpkgs.nixlore.dev>
In-Reply-To: <515733@nixpkgs.nixlore.dev>
References: <515733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515733#issuecomment-4366010104
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-515733-to-release-25.11 origin/release-25.11
cd .worktree/backport-515733-to-release-25.11
git switch --create backport-515733-to-release-25.11
git cherry-pick -x 7223dd494e416b2927c369976e896794d7181ffd a7277b1bc9eed225029c752fe30dd8eddd44ae49 f2c13acf38a40cc4a65059fded28e4e43c8df925 4e798b9e350a6ae60d052cbe60b41647b971ef1a
```
