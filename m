From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick: 7.1.2-26 -> 7.1.2-27
Date: Mon, 06 Jul 2026 00:37:19 +0000
Message-ID: <538821.c4888187664@nixpkgs.nixlore.dev>
In-Reply-To: <538821@nixpkgs.nixlore.dev>
References: <538821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538821#issuecomment-4888187664
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-538821-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-538821-to-staging-26.05
git switch --create backport-538821-to-staging-26.05
git cherry-pick -x c0dd26dd3de1d8b514b2c116e5a889fdaf9727f0
```
