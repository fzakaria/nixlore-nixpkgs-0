From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetch: 2.1.0 -> 2.3.0
Date: Sun, 30 Aug 2026 20:45:53 +0000
Message-ID: <555176.c5471158399@nixpkgs.nixlore.dev>
In-Reply-To: <555176@nixpkgs.nixlore.dev>
References: <555176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555176#issuecomment-5471158399
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-555176-to-release-26.05 origin/release-26.05
cd .worktree/backport-555176-to-release-26.05
git switch --create backport-555176-to-release-26.05
git cherry-pick -x 710ef152a558b2caf7a6a58c47cb8ac998bd3eb6 bca2c18737eba9613fdbe3c3203fffea119c5cd1 3462b914bed3ffe71e18ff35424f46c868449be1
```
