From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microsoft-edge: 143.0.3650.66 -> 143.0.3650.80
Date: Sun, 14 Dec 2025 12:40:52 +0000
Message-ID: <470303.c3650899014@nixpkgs.nixlore.dev>
In-Reply-To: <470303@nixpkgs.nixlore.dev>
References: <470303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470303#issuecomment-3650899014
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-470303-to-release-25.11 origin/release-25.11
cd .worktree/backport-470303-to-release-25.11
git switch --create backport-470303-to-release-25.11
git cherry-pick -x e2395cd63edaf78d5d1ad8c1f9c7743449e5cbbe
```
