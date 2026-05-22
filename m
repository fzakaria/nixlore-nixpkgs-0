From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/tests: add simple-container, nixos/release{,-small}: add nixosTests.simple-container
Date: Fri, 22 May 2026 13:32:20 +0000
Message-ID: <522886.c4519138193@nixpkgs.nixlore.dev>
In-Reply-To: <522886@nixpkgs.nixlore.dev>
References: <522886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522886#issuecomment-4519138193
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-522886-to-release-25.11 origin/release-25.11
cd .worktree/backport-522886-to-release-25.11
git switch --create backport-522886-to-release-25.11
git cherry-pick -x 244b70040392ab04d0e570d984e1b654a8f58d77 cdc68a268ce96acf39abf37c360ab1a58d6cdb17 70558450409e91a92d4a50b6fb2676cf0305cd5c c103da6a19c623e6e5c8c791d8012c29855bb802
```
