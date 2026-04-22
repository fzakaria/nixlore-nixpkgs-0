From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddnet: 19.8 -> 19.8.2
Date: Wed, 22 Apr 2026 20:08:47 +0000
Message-ID: <512329.c4299572375@nixpkgs.nixlore.dev>
In-Reply-To: <512329@nixpkgs.nixlore.dev>
References: <512329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512329#issuecomment-4299572375
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-512329-to-release-25.11 origin/release-25.11
cd .worktree/backport-512329-to-release-25.11
git switch --create backport-512329-to-release-25.11
git cherry-pick -x 5866fa21330828079d0278a7bafc55451b979586
```
