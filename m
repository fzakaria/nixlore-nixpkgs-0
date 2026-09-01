From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dolphin-emu: 2606 -> 2606a
Date: Tue, 01 Sep 2026 09:52:08 +0000
Message-ID: <558511.c5492164425@nixpkgs.nixlore.dev>
In-Reply-To: <558511@nixpkgs.nixlore.dev>
References: <558511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558511#issuecomment-5492164425
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-558511-to-release-26.05 origin/release-26.05
cd .worktree/backport-558511-to-release-26.05
git switch --create backport-558511-to-release-26.05
git cherry-pick -x 37d455a42de8d1e5ff6f5cd409bfedeff4466f83
```
