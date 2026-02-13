From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildcatrust: 0.4.0 -> 0.5.1
Date: Fri, 13 Feb 2026 00:46:54 +0000
Message-ID: <489758.c3894191162@nixpkgs.nixlore.dev>
In-Reply-To: <489758@nixpkgs.nixlore.dev>
References: <489758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489758#issuecomment-3894191162
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.11
git worktree add -d .worktree/backport-489758-to-staging-25.11 origin/staging-25.11
cd .worktree/backport-489758-to-staging-25.11
git switch --create backport-489758-to-staging-25.11
git cherry-pick -x 9523e3806839f993b77f956d995cafda9c94ab9b
```
