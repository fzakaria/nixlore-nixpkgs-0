From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-nixos] Revert "nix/libgit2: Unpatch irrelevant fix for quick delivery"
Date: Fri, 31 Oct 2025 17:07:15 +0000
Message-ID: <453618.c3474041976@nixpkgs.nixlore.dev>
In-Reply-To: <453618@nixpkgs.nixlore.dev>
References: <453618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453618#issuecomment-3474041976
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.05
git worktree add -d .worktree/backport-453618-to-staging-25.05 origin/staging-25.05
cd .worktree/backport-453618-to-staging-25.05
git switch --create backport-453618-to-staging-25.05
git cherry-pick -x c775bd5d2930a892727bced231be594869aa8f29
```
