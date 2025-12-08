From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcachefs-tools: 1.32.1 -> 1.33.0
Date: Mon, 08 Dec 2025 03:10:31 +0000
Message-ID: <468766.c3624394857@nixpkgs.nixlore.dev>
In-Reply-To: <468766@nixpkgs.nixlore.dev>
References: <468766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468766#issuecomment-3624394857
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-468766-to-release-25.05 origin/release-25.05
cd .worktree/backport-468766-to-release-25.05
git switch --create backport-468766-to-release-25.05
git cherry-pick -x 258198eceb5fe21bbf15182d42a9f5407a98cf3b
```
