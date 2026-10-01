From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prismlauncher: add libxkbcommon to libraries
Date: Thu, 01 Oct 2026 21:08:10 +0000
Message-ID: <568508.c5940596416@nixpkgs.nixlore.dev>
In-Reply-To: <568508@nixpkgs.nixlore.dev>
References: <568508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568508#issuecomment-5940596416
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-568508-to-release-26.05 origin/release-26.05
cd .worktree/backport-568508-to-release-26.05
git switch --create backport-568508-to-release-26.05
git cherry-pick -x 83839bbf26407522540d6e682dbffc6cb6a424c8
```
