From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.stanza: 1.12.0 -> 1.12.1
Date: Wed, 03 Jun 2026 09:00:36 +0000
Message-ID: <527089.c4610697904@nixpkgs.nixlore.dev>
In-Reply-To: <527089@nixpkgs.nixlore.dev>
References: <527089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527089#issuecomment-4610697904
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-527089-to-release-25.11 origin/release-25.11
cd .worktree/backport-527089-to-release-25.11
git switch --create backport-527089-to-release-25.11
git cherry-pick -x 9b0958c0cb800e8d96604fb3211188465aa6197d
```
