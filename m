From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] radicle-node: 1.8.0 -> 1.9.0; radicle-node-unstable: 1.9.0-rc.3 -> 1.9.0
Date: Wed, 20 May 2026 08:32:47 +0000
Message-ID: <521635.c4496268227@nixpkgs.nixlore.dev>
In-Reply-To: <521635@nixpkgs.nixlore.dev>
References: <521635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521635#issuecomment-4496268227
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-521635-to-release-25.11 origin/release-25.11
cd .worktree/backport-521635-to-release-25.11
git switch --create backport-521635-to-release-25.11
git cherry-pick -x 252b796ce121538d888b0e1f10a4903bed4a51b6 5459a80df36b135456c295f56cad4c547fb6cbf6
```
