From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.XMLSAX: fix building on non-default perl
Date: Mon, 03 Nov 2025 03:18:14 +0000
Message-ID: <455809.c3478766688@nixpkgs.nixlore.dev>
In-Reply-To: <455809@nixpkgs.nixlore.dev>
References: <455809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455809#issuecomment-3478766688
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-455809-to-release-25.05 origin/release-25.05
cd .worktree/backport-455809-to-release-25.05
git switch --create backport-455809-to-release-25.05
git cherry-pick -x 81cced04726132189d7b5d2ba549aad978cdcf83
```
