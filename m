From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick: 7.1.2-12 -> 7.1.2-13
Date: Mon, 26 Jan 2026 16:56:01 +0000
Message-ID: <482404.c3800630718@nixpkgs.nixlore.dev>
In-Reply-To: <482404@nixpkgs.nixlore.dev>
References: <482404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482404#issuecomment-3800630718
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.11
git worktree add -d .worktree/backport-482404-to-staging-25.11 origin/staging-25.11
cd .worktree/backport-482404-to-staging-25.11
git switch --create backport-482404-to-staging-25.11
git cherry-pick -x cfb11ceaa4d07f3b7ce3c8798bd2a8603a424c4d
```
