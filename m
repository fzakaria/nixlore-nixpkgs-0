From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nix: Add support for running an unprivileged daemon
Date: Mon, 23 Feb 2026 17:11:26 +0000
Message-ID: <491809.c3946083952@nixpkgs.nixlore.dev>
In-Reply-To: <491809@nixpkgs.nixlore.dev>
References: <491809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491809#issuecomment-3946083952
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-491809-to-release-25.11 origin/release-25.11
cd .worktree/backport-491809-to-release-25.11
git switch --create backport-491809-to-release-25.11
git cherry-pick -x bd49e43206e92312906bb5a9e7a32157c3d9d3d1 795c26dca5d17874fc0a08899776f48b33e6cf4c
```
