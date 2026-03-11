From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drum-machine: 1.5.0 -> 2.2.0
Date: Wed, 11 Mar 2026 22:30:36 +0000
Message-ID: <481715.c4042655167@nixpkgs.nixlore.dev>
In-Reply-To: <481715@nixpkgs.nixlore.dev>
References: <481715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481715#issuecomment-4042655167
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-481715-to-release-25.11 origin/release-25.11
cd .worktree/backport-481715-to-release-25.11
git switch --create backport-481715-to-release-25.11
git cherry-pick -x 91acbda3d22be325b3234a97438153a1981506d0
```
