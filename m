From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eslint: add mdaniels5757 as comaintainer
Date: Fri, 28 Nov 2025 20:39:32 +0000
Message-ID: <465970.c3590391409@nixpkgs.nixlore.dev>
In-Reply-To: <465970@nixpkgs.nixlore.dev>
References: <465970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465970#issuecomment-3590391409
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-465970-to-release-25.05 origin/release-25.05
cd .worktree/backport-465970-to-release-25.05
git switch --create backport-465970-to-release-25.05
git cherry-pick -x 08eeb6c1fb8e8cb025a82c6c815d939cbc22f062
```
