From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubeshark: 53.3.0 -> 53.4.0
Date: Mon, 30 Nov 2026 14:26:25 +0000
Message-ID: <555195.c7281375768@nixpkgs.nixlore.dev>
In-Reply-To: <555195@nixpkgs.nixlore.dev>
References: <555195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555195#issuecomment-7281375768
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-555195-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-555195-to-staging-26.05
git switch --create backport-555195-to-staging-26.05
git cherry-pick -x 0ca3e541aaaec2bd0c43f38fe8cca38740bea499
```
