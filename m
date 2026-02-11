From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lockbook: 26.1.31 -> 26.2.11
Date: Wed, 11 Feb 2026 19:07:22 +0000
Message-ID: <489487.c3886375426@nixpkgs.nixlore.dev>
In-Reply-To: <489487@nixpkgs.nixlore.dev>
References: <489487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489487#issuecomment-3886375426
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-489487-to-release-25.11 origin/release-25.11
cd .worktree/backport-489487-to-release-25.11
git switch --create backport-489487-to-release-25.11
git cherry-pick -x a8f5d4f045a6649657ebaeae6d7400d5f30d7994
```
