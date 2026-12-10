From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Nextcloud updates
Date: Thu, 10 Dec 2026 20:16:29 +0000
Message-ID: <600394.c7599149456@nixpkgs.nixlore.dev>
In-Reply-To: <600394@nixpkgs.nixlore.dev>
References: <600394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600394#issuecomment-7599149456
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-600394-to-release-26.05 origin/release-26.05
cd .worktree/backport-600394-to-release-26.05
git switch --create backport-600394-to-release-26.05
git cherry-pick -x 2ea72aeb008986f74f5f5100a1a79144fc9e764c a7e79e5420e6800a13844baa4d0d7b37d6f1dda0 3f551f037ccb80ce91a65c09a58fc9b16aad5a5c a31ba36fddbccd220769f1b0d3cb973ccf008fab
```
