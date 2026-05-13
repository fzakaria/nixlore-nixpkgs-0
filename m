From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby_4_0: 4.0.3 -> 4.0.4
Date: Wed, 13 May 2026 00:53:20 +0000
Message-ID: <519212.c4436072055@nixpkgs.nixlore.dev>
In-Reply-To: <519212@nixpkgs.nixlore.dev>
References: <519212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519212#issuecomment-4436072055
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-519212-to-release-25.11 origin/release-25.11
cd .worktree/backport-519212-to-release-25.11
git switch --create backport-519212-to-release-25.11
git cherry-pick -x 1eb8919b259dc94f6232eced2a0dd5b6f5541583
```
