From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libheif: 1.22.2 -> 1.23.0
Date: Tue, 02 Jun 2026 15:18:44 +0000
Message-ID: <527164.c4603888703@nixpkgs.nixlore.dev>
In-Reply-To: <527164@nixpkgs.nixlore.dev>
References: <527164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527164#issuecomment-4603888703
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.11
git worktree add -d .worktree/backport-527164-to-staging-25.11 origin/staging-25.11
cd .worktree/backport-527164-to-staging-25.11
git switch --create backport-527164-to-staging-25.11
git cherry-pick -x 536f85e8fc0b8bcf2a341b973d2c1eb4c20077cd
```
