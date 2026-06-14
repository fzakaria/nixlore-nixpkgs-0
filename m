From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains-toolbox: add fabiob as maintainer
Date: Sun, 14 Jun 2026 03:27:27 +0000
Message-ID: <523794.c4700575625@nixpkgs.nixlore.dev>
In-Reply-To: <523794@nixpkgs.nixlore.dev>
References: <523794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523794#issuecomment-4700575625
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-523794-to-release-25.11 origin/release-25.11
cd .worktree/backport-523794-to-release-25.11
git switch --create backport-523794-to-release-25.11
git cherry-pick -x 314caac6bd378c84a1ff3d37161b616616f5369c e15c9e3344c53c3b6a4b9d132f6d8e200f5c3321
```
