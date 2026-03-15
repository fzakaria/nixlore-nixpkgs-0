From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: 2.6.13 -> 2.6.19
Date: Sun, 15 Mar 2026 13:12:23 +0000
Message-ID: <498538.c4062962553@nixpkgs.nixlore.dev>
In-Reply-To: <498538@nixpkgs.nixlore.dev>
References: <498538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498538#issuecomment-4062962553
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-498538-to-release-25.11 origin/release-25.11
cd .worktree/backport-498538-to-release-25.11
git switch --create backport-498538-to-release-25.11
git cherry-pick -x 57fdefe99a1caa3fc414e7dda3e6379a9a127b86
```
