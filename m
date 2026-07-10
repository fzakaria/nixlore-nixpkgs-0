From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wivrn: Don't run service for system users
Date: Fri, 10 Jul 2026 10:43:22 +0000
Message-ID: <538341.c4934504341@nixpkgs.nixlore.dev>
In-Reply-To: <538341@nixpkgs.nixlore.dev>
References: <538341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538341#issuecomment-4934504341
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-538341-to-release-26.05 origin/release-26.05
cd .worktree/backport-538341-to-release-26.05
git switch --create backport-538341-to-release-26.05
git cherry-pick -x ad583bb258230e6a9355db8dbaa985fe59ce4b8c
```
