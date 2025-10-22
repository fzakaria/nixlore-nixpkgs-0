From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] servo: 0-unstable-2025-07-30 -> 0.0.1-unstable-2025-10-20
Date: Wed, 22 Oct 2025 23:22:23 +0000
Message-ID: <453957.c3434515722@nixpkgs.nixlore.dev>
In-Reply-To: <453957@nixpkgs.nixlore.dev>
References: <453957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453957#issuecomment-3434515722
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-453957-to-release-25.05 origin/release-25.05
cd .worktree/backport-453957-to-release-25.05
git switch --create backport-453957-to-release-25.05
git cherry-pick -x 9fc34132c4393ca387816d8a38e747219063be0e bd66b2590a62c05c3429ce6705d65fd5beed6c9c
```
