From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hmcl: add libxkbcommon and jdk 25, don't use system glfw by default
Date: Sun, 26 Apr 2026 02:56:09 +0000
Message-ID: <508813.c4321125444@nixpkgs.nixlore.dev>
In-Reply-To: <508813@nixpkgs.nixlore.dev>
References: <508813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508813#issuecomment-4321125444
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-508813-to-release-25.11 origin/release-25.11
cd .worktree/backport-508813-to-release-25.11
git switch --create backport-508813-to-release-25.11
git cherry-pick -x 38704fd7ae43a26a42045efef42a210585bb503d
```
