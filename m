From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pypdf: 7.0.0 -> 7.0.1
Date: Wed, 11 Nov 2026 18:17:35 +0000
Message-ID: <586305.c6803767391@nixpkgs.nixlore.dev>
In-Reply-To: <586305@nixpkgs.nixlore.dev>
References: <586305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586305#issuecomment-6803767391
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-586305-to-release-26.05 origin/release-26.05
cd .worktree/backport-586305-to-release-26.05
git switch --create backport-586305-to-release-26.05
git cherry-pick -x 920bdec4a1631fef705e8d8e5b1904a0484184d8
```
