From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpython: remove libxcrypt on 3.13 and newer
Date: Thu, 14 Aug 2025 01:29:58 +0000
Message-ID: <433475.c3186381760@nixpkgs.nixlore.dev>
In-Reply-To: <433475@nixpkgs.nixlore.dev>
References: <433475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433475#issuecomment-3186381760
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.05
git worktree add -d .worktree/backport-433475-to-staging-25.05 origin/staging-25.05
cd .worktree/backport-433475-to-staging-25.05
git switch --create backport-433475-to-staging-25.05
git cherry-pick -x 8dbf0b34233f0c8da3d584c591f57d6ce1a3e5c3
```
