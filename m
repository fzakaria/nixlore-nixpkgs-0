From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper, gcc, gnat, gnat-bootstrap: fix GCC 13 and GNAT 13/14/15 builds on darwin
Date: Thu, 28 May 2026 03:48:40 +0000
Message-ID: <522847.c4560686475@nixpkgs.nixlore.dev>
In-Reply-To: <522847@nixpkgs.nixlore.dev>
References: <522847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522847#issuecomment-4560686475
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-522847-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-522847-to-staging-26.05
git switch --create backport-522847-to-staging-26.05
git cherry-pick -x 481208bdff2dc2f61d4f4fde51e6bd2a939f7d68
```
