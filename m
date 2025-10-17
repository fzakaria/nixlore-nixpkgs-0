From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs.formats.plist: init
Date: Fri, 17 Oct 2025 01:38:51 +0000
Message-ID: <448839.c3413463482@nixpkgs.nixlore.dev>
In-Reply-To: <448839@nixpkgs.nixlore.dev>
References: <448839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448839#issuecomment-3413463482
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-448839-to-release-25.05 origin/release-25.05
cd .worktree/backport-448839-to-release-25.05
git switch --create backport-448839-to-release-25.05
git cherry-pick -x 948a89c96bdf8ad5bb0eda91c64c5b88e822fb89 93ab9d0a42e79de9e9c5a83008307ab176e18125
```
