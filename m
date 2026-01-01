From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.marshmallow: 4.1.0 -> 4.1.2
Date: Thu, 01 Jan 2026 03:52:56 +0000
Message-ID: <475779.c3703228759@nixpkgs.nixlore.dev>
In-Reply-To: <475779@nixpkgs.nixlore.dev>
References: <475779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475779#issuecomment-3703228759
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-475779-to-release-25.11 origin/release-25.11
cd .worktree/backport-475779-to-release-25.11
git switch --create backport-475779-to-release-25.11
git cherry-pick -x 851e2016fb4e01ed25055143a6e5ef0a2896f404
```
