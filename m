From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql-backup: add pgdumpAllOptions
Date: Sat, 30 Aug 2025 12:23:32 +0000
Message-ID: <438371.c3239231273@nixpkgs.nixlore.dev>
In-Reply-To: <438371@nixpkgs.nixlore.dev>
References: <438371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438371#issuecomment-3239231273
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-438371-to-release-25.05 origin/release-25.05
cd .worktree/backport-438371-to-release-25.05
git switch --create backport-438371-to-release-25.05
git cherry-pick -x 82d2631e1c03e7bc8507e786bdb0e34b61c0d968
```
