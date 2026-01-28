From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpunit: 12.5.6 -> 12.5.8
Date: Wed, 28 Jan 2026 09:35:31 +0000
Message-ID: <484656.c3810101603@nixpkgs.nixlore.dev>
In-Reply-To: <484656@nixpkgs.nixlore.dev>
References: <484656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484656#issuecomment-3810101603
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-484656-to-release-25.11 origin/release-25.11
cd .worktree/backport-484656-to-release-25.11
git switch --create backport-484656-to-release-25.11
git cherry-pick -x ce315a5be792d58c6f45df56430668d2a62be73e
```
