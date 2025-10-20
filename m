From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libarchive: 3.8.1 -> 3.8.2
Date: Mon, 20 Oct 2025 12:07:34 +0000
Message-ID: <452612.c3421795575@nixpkgs.nixlore.dev>
In-Reply-To: <452612@nixpkgs.nixlore.dev>
References: <452612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452612#issuecomment-3421795575
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.05
git worktree add -d .worktree/backport-452612-to-staging-25.05 origin/staging-25.05
cd .worktree/backport-452612-to-staging-25.05
git switch --create backport-452612-to-staging-25.05
git cherry-pick -x 6d08a85d42263e0d0e69ce261de6dea659c7ad9c
```
