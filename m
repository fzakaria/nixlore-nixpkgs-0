From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phpPackages.php-cs-fixer: 3.95.30 -> 3.95.32; fix update script
Date: Wed, 25 Nov 2026 10:17:17 +0000
Message-ID: <592636.c7159488852@nixpkgs.nixlore.dev>
In-Reply-To: <592636@nixpkgs.nixlore.dev>
References: <592636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592636#issuecomment-7159488852
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-592636-to-release-26.05 origin/release-26.05
cd .worktree/backport-592636-to-release-26.05
git switch --create backport-592636-to-release-26.05
git cherry-pick -x b84061d8e1c96ed62d435c06ea5f90c55fff1daf 7fe2b648e35c8c09f5c457c3f779459864b81249
```
