From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microsoft-edge: 142.0.3595.94 -> 143.0.3650.66
Date: Mon, 29 Dec 2025 14:16:16 +0000
Message-ID: <468354.c3696651242@nixpkgs.nixlore.dev>
In-Reply-To: <468354@nixpkgs.nixlore.dev>
References: <468354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468354#issuecomment-3696651242
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-468354-to-release-25.05 origin/release-25.05
cd .worktree/backport-468354-to-release-25.05
git switch --create backport-468354-to-release-25.05
git cherry-pick -x 77bca87567ad141883d0f2570c8761fff946afe5
```
