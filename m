From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] tutanota-desktop: 319.260107.1 -> 325.260127.0
Date: Sat, 31 Jan 2026 16:54:53 +0000
Message-ID: <485555.c3828827084@nixpkgs.nixlore.dev>
In-Reply-To: <485555@nixpkgs.nixlore.dev>
References: <485555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485555#issuecomment-3828827084
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-485555-to-release-25.11 origin/release-25.11
cd .worktree/backport-485555-to-release-25.11
git switch --create backport-485555-to-release-25.11
git cherry-pick -x 6735c7cc0b1687f87091b08cc5aab630a7b4d646
```
