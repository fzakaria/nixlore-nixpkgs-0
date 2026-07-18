From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openasar: 0-unstable-2026-06-04 -> 0-unstable-2026-07-12
Date: Sat, 18 Jul 2026 08:43:21 +0000
Message-ID: <542418.c5010627047@nixpkgs.nixlore.dev>
In-Reply-To: <542418@nixpkgs.nixlore.dev>
References: <542418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542418#issuecomment-5010627047
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-542418-to-release-26.05 origin/release-26.05
cd .worktree/backport-542418-to-release-26.05
git switch --create backport-542418-to-release-26.05
git cherry-pick -x 1b489c0d6f537cb18340279fcd2c8972148164ee
```
