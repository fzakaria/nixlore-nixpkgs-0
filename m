From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick: 7.1.2-11 -> 7.1.2-12
Date: Wed, 31 Dec 2025 10:26:04 +0000
Message-ID: <475430.c3701926722@nixpkgs.nixlore.dev>
In-Reply-To: <475430@nixpkgs.nixlore.dev>
References: <475430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475430#issuecomment-3701926722
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.05
git worktree add -d .worktree/backport-475430-to-staging-25.05 origin/staging-25.05
cd .worktree/backport-475430-to-staging-25.05
git switch --create backport-475430-to-staging-25.05
git cherry-pick -x 95f5d8c6a7831fae5522f75055f09c613dde561b
```
