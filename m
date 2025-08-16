From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freecad: apply patch fixing crash on wayland
Date: Sat, 16 Aug 2025 21:28:37 +0000
Message-ID: <434105.c3193916631@nixpkgs.nixlore.dev>
In-Reply-To: <434105@nixpkgs.nixlore.dev>
References: <434105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434105#issuecomment-3193916631
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-434105-to-release-25.05 origin/release-25.05
cd .worktree/backport-434105-to-release-25.05
git switch --create backport-434105-to-release-25.05
git cherry-pick -x 3d0c9bbafc65260634b71a50bf8897d2ceab0090
```
