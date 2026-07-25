From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openasar: 0-unstable-2026-07-12 -> 0-unstable-2026-07-24
Date: Sat, 25 Jul 2026 07:40:43 +0000
Message-ID: <545474.c5077545857@nixpkgs.nixlore.dev>
In-Reply-To: <545474@nixpkgs.nixlore.dev>
References: <545474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545474#issuecomment-5077545857
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-545474-to-release-26.05 origin/release-26.05
cd .worktree/backport-545474-to-release-26.05
git switch --create backport-545474-to-release-26.05
git cherry-pick -x b19aa3bf5f6ee12fad3138ab47980f9ecaf7532d
```
