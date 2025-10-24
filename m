From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dprint-plugins.dprint-plugin-biome: 0.10.5 -> 0.10.6
Date: Fri, 24 Oct 2025 02:58:22 +0000
Message-ID: <455028.c3440643439@nixpkgs.nixlore.dev>
In-Reply-To: <455028@nixpkgs.nixlore.dev>
References: <455028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455028#issuecomment-3440643439
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-455028-to-release-25.05 origin/release-25.05
cd .worktree/backport-455028-to-release-25.05
git switch --create backport-455028-to-release-25.05
git cherry-pick -x f43d3a5fd10760ab66466af5e590503f6a1f5587
```
