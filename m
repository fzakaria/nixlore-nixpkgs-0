From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fleet: 4.81.0 -> 4.82.2
Date: Sun, 29 Mar 2026 09:00:19 +0000
Message-ID: <504484.c4149740148@nixpkgs.nixlore.dev>
In-Reply-To: <504484@nixpkgs.nixlore.dev>
References: <504484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504484#issuecomment-4149740148
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-504484-to-release-25.11 origin/release-25.11
cd .worktree/backport-504484-to-release-25.11
git switch --create backport-504484-to-release-25.11
git cherry-pick -x 9558d0908463fdc277d1301172b6602e50d3d2af
```
