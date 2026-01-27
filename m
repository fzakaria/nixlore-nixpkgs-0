From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: Fix modules meta.maintainers issues
Date: Tue, 27 Jan 2026 06:14:01 +0000
Message-ID: <484155.c3803309146@nixpkgs.nixlore.dev>
In-Reply-To: <484155@nixpkgs.nixlore.dev>
References: <484155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484155#issuecomment-3803309146
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-484155-to-release-25.11 origin/release-25.11
cd .worktree/backport-484155-to-release-25.11
git switch --create backport-484155-to-release-25.11
git cherry-pick -x 5bb6317349abfe7569cc5a3831e63a5f6c054787 43eca5c08d72437a4caf90fdc89dc509f6621981
```
