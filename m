From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jasterix: fix tests
Date: Wed, 10 Jun 2026 19:01:24 +0000
Message-ID: <530456.c4673492714@nixpkgs.nixlore.dev>
In-Reply-To: <530456@nixpkgs.nixlore.dev>
References: <530456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530456#issuecomment-4673492714
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-530456-to-release-25.11 origin/release-25.11
cd .worktree/backport-530456-to-release-25.11
git switch --create backport-530456-to-release-25.11
git cherry-pick -x 38248076ac1edbe81c517028be33ecb320467d5a
```
