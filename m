From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: 2.8.0 -> 2.8.2
Date: Tue, 09 Jun 2026 16:04:05 +0000
Message-ID: <528526.c4661634967@nixpkgs.nixlore.dev>
In-Reply-To: <528526@nixpkgs.nixlore.dev>
References: <528526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528526#issuecomment-4661634967
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-528526-to-release-26.05 origin/release-26.05
cd .worktree/backport-528526-to-release-26.05
git switch --create backport-528526-to-release-26.05
git cherry-pick -x 387d7f40cc6fd6d89eba4ae56504984fe9a07c92
```
