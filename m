From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/slurm: fix wrapper script
Date: Sun, 21 Dec 2025 02:01:15 +0000
Message-ID: <472284.c3678353794@nixpkgs.nixlore.dev>
In-Reply-To: <472284@nixpkgs.nixlore.dev>
References: <472284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472284#issuecomment-3678353794
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-472284-to-release-25.11 origin/release-25.11
cd .worktree/backport-472284-to-release-25.11
git switch --create backport-472284-to-release-25.11
git cherry-pick -x d16fefe6bc783c84e6fb2765fad942ebbaf7ff15
```
