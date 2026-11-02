From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: enable strictDeps
Date: Mon, 02 Nov 2026 07:16:29 +0000
Message-ID: <581314.c6571388124@nixpkgs.nixlore.dev>
In-Reply-To: <581314@nixpkgs.nixlore.dev>
References: <581314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581314#issuecomment-6571388124
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-nixos-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-nixos-26.05
git worktree add -d .worktree/backport-581314-to-staging-nixos-26.05 origin/staging-nixos-26.05
cd .worktree/backport-581314-to-staging-nixos-26.05
git switch --create backport-581314-to-staging-nixos-26.05
git cherry-pick -x 4f64ec742590f755a532f3e14b8e5f678d443521
```
