From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: 7.72.1 -> 7.73.0
Date: Sun, 05 Oct 2025 18:51:13 +0000
Message-ID: <448613.c3369251605@nixpkgs.nixlore.dev>
In-Reply-To: <448613@nixpkgs.nixlore.dev>
References: <448613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448613#issuecomment-3369251605
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-448613-to-release-25.05 origin/release-25.05
cd .worktree/backport-448613-to-release-25.05
git switch --create backport-448613-to-release-25.05
git cherry-pick -x c002c6a3110e8fe8c0fd08b831aa1dae2f6f73c8
```
