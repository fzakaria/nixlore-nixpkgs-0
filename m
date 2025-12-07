From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sdl3: 3.2.26 -> 3.2.28; sdl2-compat: 2.32.58 -> 2.32.60
Date: Sun, 07 Dec 2025 12:01:44 +0000
Message-ID: <467527.c3621954648@nixpkgs.nixlore.dev>
In-Reply-To: <467527@nixpkgs.nixlore.dev>
References: <467527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467527#issuecomment-3621954648
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.05
git worktree add -d .worktree/backport-467527-to-staging-25.05 origin/staging-25.05
cd .worktree/backport-467527-to-staging-25.05
git switch --create backport-467527-to-staging-25.05
git cherry-pick -x 95c583a64d975e9911f73c6b86810f547ee52974 9081cd4c6df9c9b665057801f78442dab011c2c6 3634e63bc2c87a1e155a188eecc4cd7e2bf20ce9
```
