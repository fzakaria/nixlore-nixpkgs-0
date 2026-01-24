From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfp: fix cuda stdenv
Date: Sat, 24 Jan 2026 05:09:16 +0000
Message-ID: <482987.c3793832824@nixpkgs.nixlore.dev>
In-Reply-To: <482987@nixpkgs.nixlore.dev>
References: <482987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482987#issuecomment-3793832824
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-482987-to-release-25.11 origin/release-25.11
cd .worktree/backport-482987-to-release-25.11
git switch --create backport-482987-to-release-25.11
git cherry-pick -x 8db766584001094d74bb1ea603a286ae984d0fbf
```
