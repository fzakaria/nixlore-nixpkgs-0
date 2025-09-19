From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lixPackageSets.git: 2.94.0-pre-20250807_8bbd5e1d0df9 -> 2.94.0-pre-20250815_86303ffb057e
Date: Fri, 19 Sep 2025 15:38:56 +0000
Message-ID: <434186.c3312682478@nixpkgs.nixlore.dev>
In-Reply-To: <434186@nixpkgs.nixlore.dev>
References: <434186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434186#issuecomment-3312682478
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-434186-to-release-25.05 origin/release-25.05
cd .worktree/backport-434186-to-release-25.05
git switch --create backport-434186-to-release-25.05
git cherry-pick -x ce375feadf84cdffebeaa89ff4a8109e4a443121
```
