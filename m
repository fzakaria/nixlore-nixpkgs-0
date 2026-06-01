From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bodyclose: drop
Date: Mon, 01 Jun 2026 11:41:28 +0000
Message-ID: <526572.c4592231423@nixpkgs.nixlore.dev>
In-Reply-To: <526572@nixpkgs.nixlore.dev>
References: <526572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526572#issuecomment-4592231423
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-526572-to-release-25.11 origin/release-25.11
cd .worktree/backport-526572-to-release-25.11
git switch --create backport-526572-to-release-25.11
git cherry-pick -x 835756a3e32a42f25e06a3ce64f56c9938d41ed3
```
