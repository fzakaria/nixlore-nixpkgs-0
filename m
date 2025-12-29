From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microsoft-edge: 143.0.3650.80 -> 143.0.3650.96
Date: Mon, 29 Dec 2025 19:42:47 +0000
Message-ID: <472320.c3697351301@nixpkgs.nixlore.dev>
In-Reply-To: <472320@nixpkgs.nixlore.dev>
References: <472320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472320#issuecomment-3697351301
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-472320-to-release-25.11 origin/release-25.11
cd .worktree/backport-472320-to-release-25.11
git switch --create backport-472320-to-release-25.11
git cherry-pick -x 9070355de5efa18d85db0ac0258d0c9c690b4c02
```
