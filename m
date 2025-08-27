From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keycloak: switch to finalAttrs pattern
Date: Wed, 27 Aug 2025 07:53:04 +0000
Message-ID: <427220.c3227178958@nixpkgs.nixlore.dev>
In-Reply-To: <427220@nixpkgs.nixlore.dev>
References: <427220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427220#issuecomment-3227178958
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-427220-to-release-25.05 origin/release-25.05
cd .worktree/backport-427220-to-release-25.05
git switch --create backport-427220-to-release-25.05
git cherry-pick -x 956c9fd0bf619867ad2f39f1698229ca81890a06 5fd5a18fdefb282fc7dd075226383ab262325154
```
