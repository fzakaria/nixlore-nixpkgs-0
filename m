From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rauc: 1.15.1 -> 1.15.2
Date: Wed, 01 Apr 2026 07:09:50 +0000
Message-ID: <505180.c4168017722@nixpkgs.nixlore.dev>
In-Reply-To: <505180@nixpkgs.nixlore.dev>
References: <505180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505180#issuecomment-4168017722
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-505180-to-release-25.11 origin/release-25.11
cd .worktree/backport-505180-to-release-25.11
git switch --create backport-505180-to-release-25.11
git cherry-pick -x fb352e63da110aaa61cb1e381f64c0348172681a
```
