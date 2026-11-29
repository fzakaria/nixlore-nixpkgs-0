From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptsetup: 2.8.8 -> 2.8.9
Date: Sun, 29 Nov 2026 22:19:16 +0000
Message-ID: <592306.c7263580277@nixpkgs.nixlore.dev>
In-Reply-To: <592306@nixpkgs.nixlore.dev>
References: <592306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592306#issuecomment-7263580277
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-592306-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-592306-to-staging-26.05
git switch --create backport-592306-to-staging-26.05
git cherry-pick -x 382faccde66e42b8ccbf0ed21281699e43c929eb
```
