From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaookctl: 0-unstable-2026-06-18 -> 0-unstable-2026-06-23
Date: Tue, 07 Jul 2026 11:45:26 +0000
Message-ID: <536010.c4903410648@nixpkgs.nixlore.dev>
In-Reply-To: <536010@nixpkgs.nixlore.dev>
References: <536010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536010#issuecomment-4903410648
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-536010-to-release-26.05 origin/release-26.05
cd .worktree/backport-536010-to-release-26.05
git switch --create backport-536010-to-release-26.05
git cherry-pick -x d4bbdf71a8151afca9db5ab53e84e9d2d0d30b59
```
