From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Nix 2.24 removal
Date: Wed, 27 Aug 2025 20:29:38 +0000
Message-ID: <437039.c3229652948@nixpkgs.nixlore.dev>
In-Reply-To: <437039@nixpkgs.nixlore.dev>
References: <437039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437039#issuecomment-3229652948
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-437039-to-release-25.05 origin/release-25.05
cd .worktree/backport-437039-to-release-25.05
git switch --create backport-437039-to-release-25.05
git cherry-pick -x 1b7637ff0806095b09bfd4380d435050acffd006
```
