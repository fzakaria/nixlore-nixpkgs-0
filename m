From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/knot: add missing settings sections
Date: Wed, 03 Dec 2025 01:03:43 +0000
Message-ID: <462715.c3604585948@nixpkgs.nixlore.dev>
In-Reply-To: <462715@nixpkgs.nixlore.dev>
References: <462715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462715#issuecomment-3604585948
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-462715-to-release-25.11 origin/release-25.11
cd .worktree/backport-462715-to-release-25.11
git switch --create backport-462715-to-release-25.11
git cherry-pick -x 6872bb87de3c557280137c55a91dc94e00a3065d 107177ec1c15065686f170dd2887f3a6b04acba2
```
