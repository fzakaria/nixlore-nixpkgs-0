From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alsa-lib: Fetch CVE-2026-90781 Patches
Date: Wed, 25 Nov 2026 10:03:56 +0000
Message-ID: <563607.c7159174375@nixpkgs.nixlore.dev>
In-Reply-To: <563607@nixpkgs.nixlore.dev>
References: <563607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563607#issuecomment-7159174375
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-563607-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-563607-to-staging-26.05
git switch --create backport-563607-to-staging-26.05
git cherry-pick -x 13c3c2c6753b2faa6b3474bf22b694c90b12ee96
```
