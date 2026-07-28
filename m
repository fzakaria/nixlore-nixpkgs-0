From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] umu-launcher-unwrapped: 1.4.1 -> 1.4.4
Date: Tue, 28 Jul 2026 08:24:18 +0000
Message-ID: <545602.c5101734396@nixpkgs.nixlore.dev>
In-Reply-To: <545602@nixpkgs.nixlore.dev>
References: <545602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545602#issuecomment-5101734396
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-545602-to-release-26.05 origin/release-26.05
cd .worktree/backport-545602-to-release-26.05
git switch --create backport-545602-to-release-26.05
git cherry-pick -x e3da68679c567b7292418b103f1a4fffde205539
```
