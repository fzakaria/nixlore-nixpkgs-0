From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-shear: 1.12.4 -> 1.13.1
Date: Sun, 28 Jun 2026 18:53:47 +0000
Message-ID: <536385.c4827068071@nixpkgs.nixlore.dev>
In-Reply-To: <536385@nixpkgs.nixlore.dev>
References: <536385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536385#issuecomment-4827068071
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-536385-to-release-25.11 origin/release-25.11
cd .worktree/backport-536385-to-release-25.11
git switch --create backport-536385-to-release-25.11
git cherry-pick -x f212032b09cf2d2d6be511ceb3e949bc2bf00eb3
```
