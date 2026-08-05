From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.ena: 2.17.0 -> 2.17.2
Date: Wed, 05 Aug 2026 19:16:58 +0000
Message-ID: <539771.c5196250585@nixpkgs.nixlore.dev>
In-Reply-To: <539771@nixpkgs.nixlore.dev>
References: <539771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539771#issuecomment-5196250585
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-539771-to-release-26.05 origin/release-26.05
cd .worktree/backport-539771-to-release-26.05
git switch --create backport-539771-to-release-26.05
git cherry-pick -x 22897b7049b90fc799139694ec283ba20afb3b0f
```
