From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.fetchCargoVendor: set a custom User-Agent
Date: Sun, 26 Apr 2026 01:37:28 +0000
Message-ID: <512735.c4321007986@nixpkgs.nixlore.dev>
In-Reply-To: <512735@nixpkgs.nixlore.dev>
References: <512735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512735#issuecomment-4321007986
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-512735-to-release-25.11 origin/release-25.11
cd .worktree/backport-512735-to-release-25.11
git switch --create backport-512735-to-release-25.11
git cherry-pick -x 6b5d6889f5f69947afb01d0184ff9fdd53ae614b 8209ba2bc62783d05f197e66958853fd9ecab027 46c59525781806719331927087f10e7efc433123
```
