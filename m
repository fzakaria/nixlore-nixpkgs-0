From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpExtensions.zstd: 0.15.1 -> 0.15.2
Date: Fri, 12 Sep 2025 16:39:10 +0000
Message-ID: <442318.c3286016115@nixpkgs.nixlore.dev>
In-Reply-To: <442318@nixpkgs.nixlore.dev>
References: <442318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442318#issuecomment-3286016115
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-442318-to-release-25.05 origin/release-25.05
cd .worktree/backport-442318-to-release-25.05
git switch --create backport-442318-to-release-25.05
git cherry-pick -x 7446d71b910349aef702048a37fb6cf5e9389497
```
