From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librechat: 0.8.4 -> 0.8.5
Date: Wed, 03 Jun 2026 06:16:05 +0000
Message-ID: <512677.c4609623024@nixpkgs.nixlore.dev>
In-Reply-To: <512677@nixpkgs.nixlore.dev>
References: <512677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512677#issuecomment-4609623024
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-512677-to-release-26.05 origin/release-26.05
cd .worktree/backport-512677-to-release-26.05
git switch --create backport-512677-to-release-26.05
git cherry-pick -x 2bbb90237da950cc81a656fa39b8aa14f3577fa4
```
