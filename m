From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: 18.8.3 -> 18.8.4
Date: Thu, 12 Feb 2026 07:16:56 +0000
Message-ID: <489223.c3889077126@nixpkgs.nixlore.dev>
In-Reply-To: <489223@nixpkgs.nixlore.dev>
References: <489223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489223#issuecomment-3889077126
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-489223-to-release-25.11 origin/release-25.11
cd .worktree/backport-489223-to-release-25.11
git switch --create backport-489223-to-release-25.11
git cherry-pick -x c4cd6cf804ce67aa6db4a4cf4a63699af9ec8a94
```
