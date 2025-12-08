From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ladybird: 0-unstable-2025-11-27 -> 0-unstable-2025-12-03
Date: Mon, 08 Dec 2025 14:21:30 +0000
Message-ID: <467757.c3627170373@nixpkgs.nixlore.dev>
In-Reply-To: <467757@nixpkgs.nixlore.dev>
References: <467757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467757#issuecomment-3627170373
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-467757-to-release-25.11 origin/release-25.11
cd .worktree/backport-467757-to-release-25.11
git switch --create backport-467757-to-release-25.11
git cherry-pick -x 1a61a1d14f681964765d0ead121b184d7e6756a0
```
